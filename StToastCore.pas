unit StToastCore;

{ StToastCore.pas
  Internal borderless, self-drawn toast window used by TStToast.

  Design goals (compatible with Delphi 7 through Delphi 13):
    - No DFM, no child controls, no third-party units.
    - Win32 SetTimer + WndProc (no VCL TTimer), WS_EX_NOACTIVATE / TOOLWINDOW.
    - Optional mouse passthrough when no mouse interaction is configured.
    - TFont is copied on Configure so the window never depends on the manager.
    - Completion uses TForm.Release to avoid freeing Self inside WndProc. }

interface

{$IF RTLVersion >= 23.0}
uses
  Winapi.Windows, Winapi.Messages,
  System.SysUtils, System.Classes, System.Types,
  Vcl.Controls, Vcl.Forms, Vcl.Graphics,
  StToastTypes;
{$ELSE}
uses
  Windows, Messages,
  SysUtils, Classes, Types,
  Controls, Forms, Graphics,
  StToastTypes;
{$IFEND}

type
  TStToastForm = class(TForm)
  private
    FId: Integer;
    FData: TStToastData;
    FStyle: TStToastStyle;
    FFont: TFont;
    FOnAction: TStToastActionEvent;
    FPhase: TStToastPhase;
    FPhaseStart: Cardinal;
    FHoldElapsed: Integer;
    FTargetX: Integer;
    FTargetY: Integer;
    FFixedPos: Boolean;
    FIconSpace: Integer;
    FTitleHeight: Integer;
    FTextHeight: Integer;
    FHintHeight: Integer;
    FLeftPad: Integer;
    FRightPad: Integer;
    FProgressHeight: Integer;
    FDisplayText: string;            { message with '|' expanded }
    FDisplayTitle: string;           { title with '|' replaced by spaces }
    FShowHint: Boolean;
    FCloseRect: TRect;               { hit area of the close button }
    FBtnCenterX: Integer;
    FBtnCenterY: Integer;
    {$IF RTLVersion >= 23.0}
    FTimerID: UINT_PTR;
    {$ELSE}
    FTimerID: UINT;
    {$IFEND}
    function IsCursorOver: Boolean;
    procedure DoTick;
    procedure ApplyVisual(AEntering: Boolean; AElapsed: Cardinal);
    procedure Finish;
    procedure HandleClick(Button: TMouseButton);
    procedure CloseByUser(Button: TMouseButton);
    function ProgressRatio: Double;
    procedure InvalidateProgress;
    procedure DrawToastIcon(ACanvas: TCanvas; AX, AY, ASize: Integer);
    procedure DrawCloseButton(ACanvas: TCanvas; Bg: TColor);
    procedure DrawProgress(ACanvas: TCanvas; Bg: TColor);
    procedure WMPaint(var Msg: TWMPaint); message WM_PAINT;
  protected
    procedure CreateParams(var Params: TCreateParams); override;
    procedure WndProc(var Msg: TMessage); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Configure(const AData: TStToastData; const AStyle: TStToastStyle;
      AAllowMouse: Boolean; AOnAction: TStToastActionEvent);
    procedure ShowAtPos(AX, AY: Integer);
    procedure SetFixedPos(AX, AY: Integer);
    procedure SetTargetPos(AX, AY: Integer);
    procedure BeginClosing;
    procedure ResetHold;
    procedure SetPaused(AValue: Boolean);
    procedure Detach;
    property ToastId: Integer read FId;
    property ToastText: string read FDisplayText;
    property ToastTitle: string read FDisplayTitle;
    property ToastKind: TStToastKind read FData.Kind;
    property Phase: TStToastPhase read FPhase;
    property FixedPos: Boolean read FFixedPos;
    property TargetX: Integer read FTargetX;
    property TargetY: Integer read FTargetY;
  end;

implementation

function ClampByte(AValue: Integer): Byte;
begin
  if AValue < 0 then Result := 0
  else if AValue > 255 then Result := 255
  else Result := Byte(AValue);
end;

function Darken(AColor: TColor; AAmount: Integer): TColor;
var
  C: LongInt;
  R, G, B: Integer;
begin
  C := ColorToRGB(AColor);
  R := GetRValue(C) - AAmount;
  G := GetGValue(C) - AAmount;
  B := GetBValue(C) - AAmount;
  if R < 0 then R := 0;
  if G < 0 then G := 0;
  if B < 0 then B := 0;
  Result := RGB(R, G, B);
end;

function EaseOutCubic(AProgress: Double): Double;
var
  Inv: Double;
begin
  Inv := 1 - AProgress;
  Result := 1 - Inv * Inv * Inv;
end;

{ Single-line ideal width, ignoring wrap. Used to size the card to its text. }
function MeasureLineWidth(ADC: HDC; const ALine: string): Integer;
var
  R: TRect;
begin
  Result := 0;
  if ALine = '' then Exit;
  R := Rect(0, 0, 8192, 4096);
  DrawText(ADC, PChar(ALine), -1, R,
    DT_CALCRECT or DT_SINGLELINE or DT_NOPREFIX);
  Result := R.Right - R.Left;
end;

{ Widest line of a multi-line message (CR/LF separated). }
function MeasureLinesMaxWidth(ADC: HDC; const AText: string): Integer;
var
  I, LineStart, W: Integer;
begin
  Result := 0;
  LineStart := 1;
  for I := 1 to Length(AText) + 1 do
  begin
    if (I > Length(AText)) or (AText[I] = #13) or (AText[I] = #10) then
    begin
      if I > LineStart then
      begin
        W := MeasureLineWidth(ADC, Copy(AText, LineStart, I - LineStart));
        if W > Result then Result := W;
      end;
      LineStart := I + 1;
    end;
  end;
end;

constructor TStToastForm.Create(AOwner: TComponent);
begin
  { No DFM resource: CreateNew avoids EResNotFound ("Resource TStToastForm
    not found") while inherited Create would call InitInheritedComponent. }
  inherited CreateNew(AOwner);
  FTimerID := 0;
  FFont := nil;
  FOnAction := nil;
  FPhase := tspDone;
  FProgressHeight := 0;
  FShowHint := False;
  FCloseRect := Rect(0, 0, 0, 0);
  FillChar(FStyle, SizeOf(FStyle), 0);
  BorderStyle := bsNone;
  BorderIcons := [];
  Position := poDesigned;
  FormStyle := fsNormal;
  Caption := '';
  Color := clWhite;
  AlphaBlend := True;
  AlphaBlendValue := 0;
  Enabled := False;
end;

destructor TStToastForm.Destroy;
begin
  if (FTimerID <> 0) and HandleAllocated then
  begin
    KillTimer(Handle, FTimerID);
    FTimerID := 0;
  end;
  if Assigned(FFont) then
    FreeAndNil(FFont);
  inherited Destroy;
end;

procedure TStToastForm.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.Style := Params.Style and not (WS_BORDER or WS_DLGFRAME or
    WS_THICKFRAME or WS_SYSMENU or WS_CAPTION);
  Params.ExStyle := Params.ExStyle or WS_EX_NOACTIVATE or WS_EX_TOOLWINDOW;
end;

procedure TStToastForm.Configure(const AData: TStToastData;
  const AStyle: TStToastStyle; AAllowMouse: Boolean;
  AOnAction: TStToastActionEvent);
const
  THEME_PAD = 18;
var
  S, TitleText, HintText: string;
  TextR: TRect;
  LeftPad, RightPad, MeasureWidth, ContentH: Integer;
  MinW, MaxW, IdealW, HintW, W, Radius: Integer;
  TempDC: HDC;
  HintGap, MainH: Integer;
begin
  FData := AData;
  FId := AData.Id;
  FStyle := AStyle;
  FOnAction := AOnAction;

  { Copy font so the window owns everything it paints with. }
  if not Assigned(FFont) then
    FFont := TFont.Create;
  if Assigned(FStyle.Font) then
    FFont.Assign(FStyle.Font);
  FStyle.Font := FFont;

  { Persistent toasts always close when clicked. }
  if FData.IsPersistent then
    FStyle.ClickToClose := True;

  FFixedPos := False;
  Enabled := AAllowMouse;

  S := StringReplace(FData.Text, '|', STTOAST_LINEBREAK, [rfReplaceAll]);
  FData.Text := S;
  TitleText := StringReplace(FData.Title, '|', ' ', [rfReplaceAll]);
  FDisplayText := S;
  FDisplayTitle := TitleText;
  HintText := '';
  if FStyle.ShowCloseHint and FStyle.ClickToClose then
    HintText := FStyle.CloseHintText;
  FShowHint := HintText <> '';

  LeftPad := THEME_PAD;
  RightPad := THEME_PAD;
  if FStyle.ShowCloseButton then
    RightPad := THEME_PAD + 18;
  FLeftPad := LeftPad;
  FRightPad := RightPad;

  FIconSpace := 0;
  if FStyle.ShowIcon and (FData.Kind <> tkNone) then
    FIconSpace := 42;  { 26px icon + 16px gap }

  { HandleNeeded creates the window handle; measure on a private memory DC. }
  HandleNeeded;
  TempDC := CreateCompatibleDC(0);
  Canvas.Handle := TempDC;
  try
    Canvas.Font.Assign(FFont);

    { Step 1: derive card width from the widest unwrapped line of content,
      clamped to [MinWidth, Width] where Width is the wrap/upper limit. }
    IdealW := MeasureLinesMaxWidth(Canvas.Handle, S);
    if TitleText <> '' then
    begin
      Canvas.Font.Style := Canvas.Font.Style + [fsBold];
      W := MeasureLineWidth(Canvas.Handle, TitleText);
      if W > IdealW then IdealW := W;
      Canvas.Font.Assign(FFont);
    end;
    HintW := 0;
    if HintText <> '' then
    begin
      if FFont.Size > 9 then Canvas.Font.Size := FFont.Size - 2;
      HintW := MeasureLineWidth(Canvas.Handle, HintText);
      Canvas.Font.Assign(FFont);
    end;

    MinW := FStyle.MinWidth;
    if MinW < 120 then MinW := 120;
    MaxW := FStyle.Width;
    if MaxW < MinW then MaxW := MinW;

    Width := LeftPad + RightPad + FIconSpace + IdealW + 6;
    if HintW > 0 then
    begin
      W := LeftPad + RightPad + HintW + 6;
      if W > Width then Width := W;
    end;
    if Width < MinW then Width := MinW;
    if Width > MaxW then Width := MaxW;

    { Step 2: measure wrapped height against the final card width. }
    MeasureWidth := Width - LeftPad - RightPad - FIconSpace;
    if MeasureWidth < 40 then MeasureWidth := 40;

    FTextHeight := 0;
    if S <> '' then
    begin
      TextR := Rect(0, 0, MeasureWidth, 4096);
      DrawText(Canvas.Handle, PChar(S), -1, TextR,
        DT_CALCRECT or DT_WORDBREAK or DT_NOPREFIX);
      FTextHeight := TextR.Bottom - TextR.Top;
    end;

    FTitleHeight := 0;
    if TitleText <> '' then
    begin
      Canvas.Font.Style := Canvas.Font.Style + [fsBold];
      TextR := Rect(0, 0, MeasureWidth, 4096);
      DrawText(Canvas.Handle, PChar(TitleText), -1, TextR,
        DT_CALCRECT or DT_SINGLELINE or DT_END_ELLIPSIS or DT_NOPREFIX);
      FTitleHeight := TextR.Bottom - TextR.Top;
      Canvas.Font.Assign(FFont);
    end;

    FHintHeight := 0;
    if HintText <> '' then
      FHintHeight := 22;
  finally
    Canvas.Handle := 0;
    DeleteDC(TempDC);
  end;

  { Height adapts to content: 10px padding + content (+ 4px gap + hint row).
    Icon forces at least 26px of content height so it never overlaps text. }
  ContentH := FTitleHeight + FTextHeight;
  if (FTitleHeight > 0) and (FTextHeight > 0) then
    Inc(ContentH, 4);
  if (FIconSpace > 0) and (ContentH < 26) then
    ContentH := 26;
  Height := 10 + ContentH + 10;
  if FHintHeight > 0 then
    Height := Height + 4 + FHintHeight;
  if Height < FStyle.MinHeight then
    Height := FStyle.MinHeight;

  { Optional progress bar reserves a small strip at the bottom edge. }
  FProgressHeight := 0;
  if FStyle.ShowProgress and (FData.Duration > 0) and (not FData.IsPersistent) then
  begin
    FProgressHeight := STTOAST_PROGRESS_HEIGHT;
    Height := Height + FProgressHeight;
  end;

  Radius := FStyle.BorderRadius;
  if Radius < 0 then Radius := 0;
  if Radius * 2 > Height then Radius := Height div 2;
  if Radius * 2 > Width then Radius := Width div 2;
  SetWindowRgn(Handle,
    CreateRoundRectRgn(0, 0, Width + 1, Height + 1, Radius * 2, Radius * 2),
    True);

  { Close button geometry: 26x26 circle centered vertically in the main area. }
  HintGap := 0;
  if FHintHeight > 0 then HintGap := 4;
  MainH := Height - FHintHeight - HintGap - FProgressHeight;
  FBtnCenterX := Width - 20;
  FBtnCenterY := MainH div 2;
  FCloseRect := Rect(FBtnCenterX - 13, FBtnCenterY - 13,
    FBtnCenterX + 13, FBtnCenterY + 13);

  AlphaBlend := True;
  AlphaBlendValue := 0;
  FPhase := tspEnter;
  FPhaseStart := GetTickCount;
  FHoldElapsed := 0;

  if FStyle.SoundEnabled then
  begin
    case FData.Kind of
      tkSuccess: MessageBeep(MB_ICONASTERISK);
      tkWarning: MessageBeep(MB_ICONEXCLAMATION);
      tkError:   MessageBeep(MB_ICONHAND);
    else
      MessageBeep(MB_ICONINFORMATION);
    end;
  end;
end;

procedure TStToastForm.ShowAtPos(AX, AY: Integer);
const
  { SWP_NOSIZE is mandatory: cx/cy are 0 here, without it the window
    collapses to 0x0 and SetWindowRgn leaves nothing visible. }
  SHOW_FLAGS = SWP_NOSIZE or SWP_NOACTIVATE or SWP_SHOWWINDOW;
var
  Z: HWND;
begin
  FTargetX := AX;
  FTargetY := AY;
  { HWND_TOP keeps the toast above the host form without activating it;
    HWND_NOTOPMOST would place it behind the host form's z-order. }
  if FStyle.StayOnTop then
    Z := HWND_TOPMOST
  else
    Z := HWND_TOP;
  SetWindowPos(Handle, Z, AX, AY, 0, 0, SHOW_FLAGS);
  if FTimerID = 0 then
    FTimerID := SetTimer(Handle, STTOAST_TIMER_ID,
      STTOAST_TIMER_INTERVAL, nil);
end;

procedure TStToastForm.SetFixedPos(AX, AY: Integer);
begin
  FFixedPos := True;
  FTargetX := AX;
  FTargetY := AY;
end;

procedure TStToastForm.SetTargetPos(AX, AY: Integer);
begin
  if FFixedPos then Exit;
  FTargetX := AX;
  FTargetY := AY;
  if FPhase = tpHold then
    SetWindowPos(Handle, 0, AX, AY, 0, 0,
      SWP_NOSIZE or SWP_NOACTIVATE or SWP_NOZORDER);
end;

procedure TStToastForm.BeginClosing;
begin
  if FPhase in [tspEnter, tpHold] then
  begin
    FPhase := tspLeave;
    FPhaseStart := GetTickCount;
    if FProgressHeight > 0 then
      Invalidate;
  end;
end;

procedure TStToastForm.ResetHold;
begin
  FPhase := tpHold;
  FPhaseStart := GetTickCount;
  FHoldElapsed := 0;
  AlphaBlendValue := FStyle.Opacity;
  if HandleAllocated then
    SetWindowPos(Handle, 0, FTargetX, FTargetY, 0, 0,
      SWP_NOSIZE or SWP_NOACTIVATE or SWP_NOZORDER);
  if FProgressHeight > 0 then
    Invalidate;
end;

procedure TStToastForm.SetPaused(AValue: Boolean);
begin
  FStyle.Paused := AValue;
end;

procedure TStToastForm.Detach;
begin
  FOnAction := nil;
end;

function TStToastForm.IsCursorOver: Boolean;
var
  P: TPoint;
begin
  Result := False;
  if not GetCursorPos(P) then Exit;
  Result := WindowFromPoint(P) = Handle;
end;

procedure TStToastForm.ApplyVisual(AEntering: Boolean; AElapsed: Cardinal);
var
  P, Ease: Double;
  Alpha: Integer;
  DX, DY: Integer;
begin
  if FStyle.FadeDuration <= 0 then
  begin
    P := 1;
    Ease := 1;
  end
  else
  begin
    P := AElapsed / FStyle.FadeDuration;
    if P > 1 then P := 1;
    if P < 0 then P := 0;
    Ease := EaseOutCubic(P);
  end;

  if AEntering then
    Alpha := Round(FStyle.Opacity * Ease)
  else
    Alpha := Round(FStyle.Opacity * (1 - P));
  AlphaBlendValue := ClampByte(Alpha);

  DX := 0;
  DY := 0;
  if (FStyle.Animation <> taNone) and (FStyle.Animation <> taFade) then
  begin
    if AEntering then
    begin
      case FStyle.Animation of
        taSlideUp:   DY := Round((1 - Ease) * Height);
        taSlideDown: DY := -Round((1 - Ease) * Height);
        taSlideLeft: DX := Round((1 - Ease) * Width);
        taSlideRight:DX := -Round((1 - Ease) * Width);
      end;
    end
    else
    begin
      case FStyle.Animation of
        taSlideUp:   DY := Round(P * Height);
        taSlideDown: DY := -Round(P * Height);
        taSlideLeft: DX := Round(P * Width);
        taSlideRight:DX := -Round(P * Width);
      end;
    end;
  end;

  SetWindowPos(Handle, 0, FTargetX + DX, FTargetY + DY, 0, 0,
    SWP_NOSIZE or SWP_NOACTIVATE or SWP_NOZORDER);
end;

procedure TStToastForm.Finish;
begin
  if FTimerID <> 0 then
  begin
    KillTimer(Handle, FTimerID);
    FTimerID := 0;
  end;
  FPhase := tspDone;
  AlphaBlendValue := 0;
  if Assigned(FOnAction) then
    FOnAction(Self, FId, tsaFinished, mbLeft);
  Release;
end;

procedure TStToastForm.InvalidateProgress;
var
  R: TRect;
begin
  if (FProgressHeight <= 0) or (not HandleAllocated) then Exit;
  R := Rect(0, Height - FProgressHeight - 1, Width, Height);
  InvalidateRect(Handle, @R, False);
end;

function TStToastForm.ProgressRatio: Double;
begin
  if FProgressHeight <= 0 then
  begin
    Result := 0;
    Exit;
  end;
  case FPhase of
    tspEnter: Result := 1;
    tpHold:
      if FData.Duration > 0 then
        Result := 1 - FHoldElapsed / FData.Duration
      else
        Result := 1;
  else
    Result := 0;
  end;
  if Result < 0 then Result := 0;
  if Result > 1 then Result := 1;
end;

procedure TStToastForm.DoTick;
var
  Elapsed: Cardinal;
begin
  Elapsed := Cardinal(GetTickCount - FPhaseStart);
  case FPhase of
    tspEnter:
      begin
        if (FStyle.FadeDuration <= 0) or
           (Elapsed >= Cardinal(FStyle.FadeDuration)) then
        begin
          FPhase := tpHold;
          FPhaseStart := GetTickCount;
          FHoldElapsed := 0;
          AlphaBlendValue := FStyle.Opacity;
          SetWindowPos(Handle, 0, FTargetX, FTargetY, 0, 0,
            SWP_NOSIZE or SWP_NOACTIVATE or SWP_NOZORDER);
        end
        else
          ApplyVisual(True, Elapsed);
      end;
    tpHold:
      begin
        if (FData.Duration > 0) and (not FData.IsPersistent) then
        begin
          if (not FStyle.Paused) and
             (not (FStyle.PauseOnHover and IsCursorOver)) then
          begin
            Inc(FHoldElapsed, STTOAST_TIMER_INTERVAL);
            if FProgressHeight > 0 then InvalidateProgress;
          end;
          if FHoldElapsed >= FData.Duration then
          begin
            FPhase := tspLeave;
            FPhaseStart := GetTickCount;
            if FProgressHeight > 0 then Invalidate;
            if Assigned(FOnAction) then
              FOnAction(Self, FId, tsaTimeout, mbLeft);
          end;
        end;
      end;
    tspLeave:
      begin
        if (FStyle.FadeDuration <= 0) or
           (Elapsed >= Cardinal(FStyle.FadeDuration)) then
          Finish
        else
          ApplyVisual(False, Elapsed);
      end;
  end;
end;

procedure TStToastForm.HandleClick(Button: TMouseButton);
begin
  if FStyle.ClickToClose then
    CloseByUser(Button)
  else if Assigned(FOnAction) then
    FOnAction(Self, FId, tsaClick, Button);
end;

procedure TStToastForm.CloseByUser(Button: TMouseButton);
begin
  if Assigned(FOnAction) then
    FOnAction(Self, FId, tsaUserClose, Button);
  BeginClosing;
end;

procedure TStToastForm.WndProc(var Msg: TMessage);
var
  X, Y: Integer;
  P: TPoint;
begin
  if (Msg.Msg = WM_TIMER) and (Msg.wParam = STTOAST_TIMER_ID) then
  begin
    DoTick;
    Msg.Result := 0;
    Exit;
  end;
  if (Msg.Msg = WM_LBUTTONDOWN) or (Msg.Msg = WM_RBUTTONDOWN) then
  begin
    X := SmallInt(Msg.LParam and $FFFF);
    Y := SmallInt((Msg.LParam shr 16) and $FFFF);
    if FStyle.ShowCloseButton then
    begin
      P := Point(X, Y);
      if PtInRect(FCloseRect, P) then
      begin
        if Msg.Msg = WM_LBUTTONDOWN then
          CloseByUser(mbLeft)
        else
          CloseByUser(mbRight);
        Msg.Result := 0;
        Exit;
      end;
    end;
    if Msg.Msg = WM_LBUTTONDOWN then
      HandleClick(mbLeft)
    else
      HandleClick(mbRight);
    Msg.Result := 0;
    Exit;
  end;
  if Msg.Msg = WM_ERASEBKGND then
  begin
    Msg.Result := 1;
    Exit;
  end;
  inherited WndProc(Msg);
end;

procedure TStToastForm.DrawToastIcon(ACanvas: TCanvas; AX, AY, ASize: Integer);
var
  R: TRect;
  SymbolColor: TColor;
  SavedDC: Integer;
begin
  { SaveDC/RestoreDC isolates all GDI state (font, pen, brush, TextColor,
    BkMode) so icon drawing can never change the text color of the message. }
  SymbolColor := StToastKindColor(FData.Kind, FStyle);
  R := Rect(AX, AY, AX + ASize, AY + ASize);
  SavedDC := SaveDC(ACanvas.Handle);
  try
    ACanvas.Brush.Color := clWhite;
    ACanvas.Pen.Color := clWhite;
    ACanvas.Ellipse(R.Left, R.Top, R.Right, R.Bottom);

    ACanvas.Font.Name := 'Arial';
    ACanvas.Font.Size := 11;
    ACanvas.Font.Style := [fsBold];
    ACanvas.Font.Color := SymbolColor;
    SetBkMode(ACanvas.Handle, TRANSPARENT);
    case FData.Kind of
      tkInfo:
        DrawText(ACanvas.Handle, 'i', 1, R,
          DT_CENTER or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);
      tkWarning:
        DrawText(ACanvas.Handle, '!', 1, R,
          DT_CENTER or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);
      tkError:
        DrawText(ACanvas.Handle, 'x', 1, R,
          DT_CENTER or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);
      tkSuccess:
        begin
          ACanvas.Pen.Color := SymbolColor;
          ACanvas.Pen.Width := 2;
          ACanvas.MoveTo(R.Left + 5, R.Top + ASize div 2 + 1);
          ACanvas.LineTo(R.Left + ASize div 2 - 1, R.Bottom - 6);
          ACanvas.LineTo(R.Right - 5, R.Top + 5);
          ACanvas.Pen.Width := 1;
        end;
    end;
  finally
    RestoreDC(ACanvas.Handle, SavedDC);
  end;
end;

procedure TStToastForm.DrawCloseButton(ACanvas: TCanvas; Bg: TColor);
var
  CX, CY: Integer;
begin
  if not FStyle.ShowCloseButton then Exit;
  CX := FBtnCenterX;
  CY := FBtnCenterY;
  ACanvas.Brush.Style := bsSolid;
  ACanvas.Brush.Color := Darken(Bg, 28);
  ACanvas.Pen.Color := Darken(Bg, 44);
  ACanvas.Pen.Width := 1;
  ACanvas.Ellipse(CX - 10, CY - 10, CX + 11, CY + 11);
  ACanvas.Pen.Color := FStyle.TextColor;
  ACanvas.Pen.Width := 1;
  ACanvas.MoveTo(CX - 4, CY - 4);
  ACanvas.LineTo(CX + 4, CY + 4);
  ACanvas.MoveTo(CX + 4, CY - 4);
  ACanvas.LineTo(CX - 4, CY + 4);
end;

procedure TStToastForm.DrawProgress(ACanvas: TCanvas; Bg: TColor);
var
  R: TRect;
  W: Integer;
begin
  if FProgressHeight <= 0 then Exit;
  W := Round(ClientWidth * ProgressRatio);
  if W < 0 then W := 0;
  if W > ClientWidth then W := ClientWidth;
  ACanvas.Brush.Style := bsSolid;
  ACanvas.Brush.Color := Darken(Bg, 22);
  ACanvas.FillRect(Rect(0, ClientHeight - FProgressHeight, ClientWidth, ClientHeight));
  if W > 0 then
  begin
    ACanvas.Brush.Color := FStyle.ProgressColor;
    R := Rect(0, ClientHeight - FProgressHeight, W, ClientHeight);
    ACanvas.FillRect(R);
  end;
end;

procedure TStToastForm.WMPaint(var Msg: TWMPaint);
var
  PS: TPaintStruct;
  DC: HDC;
  Bg: TColor;
  HintText: string;
  R: TRect;
  LeftPad, RightPad, MainBottom, ContentTop, ContentBottom: Integer;
  TextTop, IconY, HintGap: Integer;
  Flags: UINT;
begin
  DC := BeginPaint(Handle, PS);
  if DC = 0 then Exit;
  Canvas.Handle := DC;
  try
    Canvas.Font.Assign(FFont);
    Bg := StToastKindColor(FData.Kind, FStyle);
    Canvas.Brush.Style := bsSolid;
    Canvas.Brush.Color := Bg;
    Canvas.Pen.Color := Darken(Bg, 18);
    Canvas.FillRect(ClientRect);
    Canvas.FrameRect(ClientRect);
    SetBkMode(DC, TRANSPARENT);
    SetTextColor(DC, ColorToRGB(FStyle.TextColor));

    LeftPad := FLeftPad;
    RightPad := FRightPad;
    HintGap := 0;
    if FHintHeight > 0 then HintGap := 4;

    { Main area excludes the optional hint row and progress strip. }
    MainBottom := ClientHeight - FHintHeight - HintGap - FProgressHeight;

    if FIconSpace > 0 then
    begin
      IconY := 10 + (MainBottom - 20 - 26) div 2;
      if IconY < 4 then IconY := 4;
      DrawToastIcon(Canvas, LeftPad, IconY, 26);
      { Explicitly restore text color after any GDI/font state changes. }
      SetTextColor(DC, ColorToRGB(FStyle.TextColor));
      SetBkMode(DC, TRANSPARENT);
    end;

    HintText := '';
    if FShowHint then
      HintText := FStyle.CloseHintText;

    ContentTop := 10;
    ContentBottom := MainBottom - 10;

    if FDisplayTitle <> '' then
    begin
      Canvas.Font.Style := Canvas.Font.Style + [fsBold];
      { TCanvas.CreateFont resets DC TextColor to Canvas.Font.Color. }
      SetTextColor(DC, ColorToRGB(FStyle.TextColor));
      R := Rect(LeftPad + FIconSpace, ContentTop,
        ClientWidth - RightPad, ContentTop + FTitleHeight + 2);
      DrawText(DC, PChar(FDisplayTitle), -1, R,
        DT_LEFT or DT_SINGLELINE or DT_END_ELLIPSIS or DT_NOPREFIX);
      Canvas.Font.Assign(FFont);
      SetTextColor(DC, ColorToRGB(FStyle.TextColor));
      Inc(ContentTop, FTitleHeight + 4);
    end;

    if FDisplayText <> '' then
    begin
      { DT_VCENTER is ignored when DT_WORDBREAK is set, so center the
        measured text block vertically by hand for message-only toasts. }
      TextTop := ContentTop;
      if (FTitleHeight = 0) and (FTextHeight < ContentBottom - ContentTop) then
        TextTop := ContentTop + ((ContentBottom - ContentTop) - FTextHeight) div 2;
      R := Rect(LeftPad + FIconSpace, TextTop,
        ClientWidth - RightPad, TextTop + FTextHeight + 2);
      if FTitleHeight > 0 then
        Flags := DT_LEFT or DT_WORDBREAK or DT_NOPREFIX
      else
        Flags := DT_CENTER or DT_WORDBREAK or DT_NOPREFIX;
      DrawText(DC, PChar(FDisplayText), -1, R, Flags);
    end;

    if FShowHint and (HintText <> '') then
    begin
      if FFont.Size > 9 then
        Canvas.Font.Size := FFont.Size - 2;
      SetTextColor(DC, ColorToRGB(Darken(FStyle.TextColor, 45)));
      R := Rect(LeftPad, MainBottom + HintGap,
        ClientWidth - RightPad, MainBottom + HintGap + FHintHeight);
      DrawText(DC, PChar(HintText), -1, R,
        DT_CENTER or DT_SINGLELINE or DT_VCENTER or DT_END_ELLIPSIS or DT_NOPREFIX);
      Canvas.Font.Assign(FFont);
      SetTextColor(DC, ColorToRGB(FStyle.TextColor));
    end;

    DrawCloseButton(Canvas, Bg);
    DrawProgress(Canvas, Bg);
  finally
    Canvas.Handle := 0;
    EndPaint(Handle, PS);
  end;
end;

end.
