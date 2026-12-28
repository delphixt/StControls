unit StTimeEdit;

{ TStTimeEdit - masked time input control (hh:mm:ss,mmm).
  Drawn entirely by VCL (no third-party dependencies); it shares its look,
  keyboard handling and right-click segment menus with TStDateEdit. }

interface

{$IF RTLVersion >= 23.0}
uses
  Winapi.Windows, Winapi.Messages,
  System.Classes, System.SysUtils, System.Types,
  Vcl.Controls, Vcl.Forms, Vcl.Menus, Vcl.Graphics, Vcl.ExtCtrls, Vcl.Clipbrd,
  StConsts, StMenuItems;
{$ELSE}
uses
  Windows, Messages,
  Classes, SysUtils, Types,
  Controls, Forms, Menus, Graphics, ExtCtrls, Clipbrd,
  StConsts, StMenuItems;
{$IFEND}

type
  TStTimeContextPopupEvent = procedure(Sender: TObject; Menu: TPopupMenu;
    X, Y: Integer; var Handled: Boolean) of object;

  TStTimeEdit = class(TCustomControl)
  private
    FDigits: string;                 // 9 digits: HHMMSSmmm
    FActive: Integer;                // active digit slot 0..8
    FSelAll, FEditing, FCaretVisible: Boolean;
    FReadOnly: Boolean;              // ReadOnly: user input cannot change the value
    FSavedDigits: string;
    FPopup: TPopupMenu;
    FOnSegmentMenuPopup: TStTimeContextPopupEvent;
    FHourItems, FMinuteItems, FSecondItems, FMsItems: TStIntMenuItems;
    FShowClear, FShowClearAll: Boolean;
    FCaretTimer: TTimer;
    FHotSeg: Char;                   // 'h','m','s','x' or #0
    FBound: array[0..12] of Integer; // 13 character boundaries
    FTextTop, FCharH, FLabelTop: Integer;
    FOnChange: TNotifyEvent;         // fired whenever the value really changes
    FLastValue: string;              // last value reported to OnChange
    function  GetDisplayText: string;
    function  GetValue: string;
    function  GetSelStart: Integer;
    function  GetSelLength: Integer;
    function  GetHour: Integer;
    function  GetMinute: Integer;
    function  GetSecond: Integer;
    function  GetMillisecond: Integer;
    function  GetAsMilliseconds: Int64;
    procedure SetAsMilliseconds(AValue: Int64);
    function  GetAsTime: TDateTime;
    procedure SetAsTime(AValue: TDateTime);
    procedure Render;
    procedure FocusIfPossible;
    procedure Layout(ACanvas: TCanvas; const S: string);
    procedure DrawTo(ACanvas: TCanvas);
    function  IsValid: Boolean;
    function  SlotOfBoundary(B: Integer): Integer;
    function  BoundaryAtX(X: Integer): Integer;
    function  CharIndexAtX(X: Integer): Integer;
    function  SegmentOfChar(C: Integer): Char;
    function  SegmentOfSlot(Slot: Integer): Char;
    function  HintOfSegment(Seg: Char): string;
    procedure SetCaret(B: Integer);
    procedure SetReadOnly(Value: Boolean);
    procedure SetHourItems(Value: TStIntMenuItems);
    procedure SetMinuteItems(Value: TStIntMenuItems);
    procedure SetSecondItems(Value: TStIntMenuItems);
    procedure SetMsItems(Value: TStIntMenuItems);
    function  IsHourItemsStored: Boolean;
    function  IsMinuteItemsStored: Boolean;
    function  IsSecondItemsStored: Boolean;
    function  IsMsItemsStored: Boolean;
    procedure TypeDigit(Ch: Char);
    procedure DeleteAll;
    procedure ApplyPreset(Seg: Char; Value: Integer);
    procedure ActivateEdit;
    procedure LeaveEdit;
    procedure RevertEdit;
    procedure CaretTick(Sender: TObject);
    procedure PresetClick(Sender: TObject);
    procedure ShowSegmentMenu(X, Y: Integer);
    procedure WMGetDlgCode(var M: TWMGetDlgCode); message WM_GETDLGCODE;
    procedure WMContextMenu(var M: TMessage); message WM_CONTEXTMENU;
  protected
    procedure Paint; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure DoEnter; override;
    procedure DoExit; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor  Destroy; override;
    procedure   SetValue(const S: string);
    procedure   Clear;
    procedure   SetTime(AHour, AMinute, ASecond, AMillisecond: Integer);
    procedure   SetNow;
    procedure   StepSegment(Delta: Integer);

    property DisplayText: string read GetDisplayText;
    property Hour: Integer read GetHour;
    property Minute: Integer read GetMinute;
    property Second: Integer read GetSecond;
    property Millisecond: Integer read GetMillisecond;
    property AsMilliseconds: Int64 read GetAsMilliseconds write SetAsMilliseconds;
    property AsTime: TDateTime read GetAsTime write SetAsTime;
    property CaretSlot: Integer read FActive;
    property Editing: Boolean read FEditing;
    property SelStart: Integer read GetSelStart;
    property SelLength: Integer read GetSelLength;

  published
    { Design-time time value, format 'hh:mm:ss,mmm' or 9 digits }
    property Value: string read GetValue write SetValue;
    property ReadOnly: Boolean read FReadOnly write SetReadOnly default False;
    { Context menu options: show "clear" / "clear all" entries }
    property ShowClear: Boolean read FShowClear write FShowClear default True;
    property ShowClearAll: Boolean read FShowClearAll write FShowClearAll default True;
    { Custom integer presets per segment. Leave a list empty to use the
      built-in dynamic list; a non-empty list replaces it. }
    property HourMenuItems: TStIntMenuItems read FHourItems write SetHourItems
      stored IsHourItemsStored;
    property MinuteMenuItems: TStIntMenuItems read FMinuteItems write SetMinuteItems
      stored IsMinuteItemsStored;
    property SecondMenuItems: TStIntMenuItems read FSecondItems write SetSecondItems
      stored IsSecondItemsStored;
    property MillisecondMenuItems: TStIntMenuItems read FMsItems write SetMsItems
      stored IsMsItemsStored;
    property Font;
    property Align;
    property Anchors;
    property AutoSize;
    property Cursor;
    property Enabled;
    property ParentColor;
    property ParentFont;
    property PopupMenu;
    property Visible;
    property TabOrder;
    property TabStop;
    property OnClick;
    property OnDblClick;
    property OnEnter;
    property OnExit;
{$IF RTLVersion >= 18.0}
    property OnMouseEnter;
    property OnMouseLeave;
{$IFEND}

    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnSegmentMenuPopup: TStTimeContextPopupEvent
      read FOnSegmentMenuPopup write FOnSegmentMenuPopup;

    procedure   TestActivate;
    procedure   TestSetCaret(B: Integer);
    procedure   TestSelectChar(C: Integer);
    procedure   TestKey(Ch: Char);
    procedure   TestVirtualKey(VK: Word);
    procedure   TestPreset(Seg: Char; Value: Integer);
    procedure   TestLeave;
    procedure   TestRevert;
    function    TestHintAt(C: Integer): string;
    function    TestSegmentAt(C: Integer): Char;
    function    TestCharFromPoint(X, Y: Integer): Integer;
    function    TestCharIndexFromPoint(X: Integer): Integer;
    procedure   TestRealKey(VK: Word; Shift: TShiftState);
    procedure   TestMouseClick(X, Y: Integer; Button: TMouseButton);
    procedure   TestPaintTo(ACanvas: TCanvas);
  end;

const
  DigitPos: array[0..8] of Integer = (0, 1, 3, 4, 6, 7, 9, 10, 11);
  MaskTpl = '00:00:00,000';

implementation

const
  CL_BG        : TColor = $00FFFFFF;
  CL_BG_HOT    : TColor = $00FFF6E9;
  CL_SEL_BG    : TColor = $00ED6F2F;
  CL_SEL_FG    : TColor = $00FFFFFF;
  CL_ACT_BG    : TColor = $00FFE8D7;
  CL_ACT_FG    : TColor = $00B33A12;
  CL_TEXT      : TColor = $0037291F;
  CL_SEP       : TColor = $00A6948A;
  CL_LABEL     : TColor = $0094877B;
  CL_BORDER    : TColor = $00ED6F2F;
  CL_IDLE_BDR  : TColor = $00E9DED8;
  CL_BADGE_BG  : TColor = $00FFF0E8;

  MENU_TAG_BASE = 1000;
  MS_PER_DAY   = 86400000;

function PadInt(V, W: Integer): string;
begin
  Result := IntToStr(V);
  while Length(Result) < W do Result := '0' + Result;
end;

constructor TStTimeEdit.Create(AOwner: TComponent);
var
  Bmp: TBitmap;
begin
  inherited Create(AOwner);
  FDigits := '223000000';
  FLastValue := '22:30:00,000';
  FActive := 0;
  FReadOnly := False;
  FShowClear := True;
  FShowClearAll := True;
  FHotSeg := #0;
  FCaretVisible := True;
  ControlStyle := ControlStyle + [csOpaque, csCaptureMouse, csClickEvents,
                                  csDoubleClicks];
  TabStop := True;
  Width := 300;
  Height := 78;
  Font.Name := 'Consolas';
  Font.Size := 22;
  Font.Style := [];
  FPopup := TPopupMenu.Create(Self);
  FHourItems := TStIntMenuItems.Create(Self, 0, 23, 0);
  FMinuteItems := TStIntMenuItems.Create(Self, 0, 59, 0);
  FSecondItems := TStIntMenuItems.Create(Self, 0, 59, 0);
  FMsItems := TStIntMenuItems.Create(Self, 0, 999, 0);
  FCaretTimer := TTimer.Create(Self);
  FCaretTimer.Interval := 530;
  FCaretTimer.Enabled := False;
  FCaretTimer.OnTimer := CaretTick;

  Bmp := TBitmap.Create;
  try
    Layout(Bmp.Canvas, GetDisplayText);
  finally
    Bmp.Free;
  end;
end;

destructor TStTimeEdit.Destroy;
begin
  FCaretTimer.Enabled := False;
  FHourItems.Free;
  FMinuteItems.Free;
  FSecondItems.Free;
  FMsItems.Free;
  FPopup.Free;
  inherited Destroy;
end;

procedure TStTimeEdit.SetHourItems(Value: TStIntMenuItems);
begin
  FHourItems.Assign(Value);
end;

procedure TStTimeEdit.SetMinuteItems(Value: TStIntMenuItems);
begin
  FMinuteItems.Assign(Value);
end;

procedure TStTimeEdit.SetSecondItems(Value: TStIntMenuItems);
begin
  FSecondItems.Assign(Value);
end;

procedure TStTimeEdit.SetMsItems(Value: TStIntMenuItems);
begin
  FMsItems.Assign(Value);
end;

function TStTimeEdit.IsHourItemsStored: Boolean;
begin
  Result := FHourItems.Count > 0;
end;

function TStTimeEdit.IsMinuteItemsStored: Boolean;
begin
  Result := FMinuteItems.Count > 0;
end;

function TStTimeEdit.IsSecondItemsStored: Boolean;
begin
  Result := FSecondItems.Count > 0;
end;

function TStTimeEdit.IsMsItemsStored: Boolean;
begin
  Result := FMsItems.Count > 0;
end;

procedure TStTimeEdit.CaretTick(Sender: TObject);
begin
  if not (FEditing and Focused) then Exit;
  FCaretVisible := not FCaretVisible;
  Invalidate;
end;

function TStTimeEdit.GetDisplayText: string;
var
  i: Integer;
begin
  Result := MaskTpl;
  for i := 0 to 8 do
    Result[DigitPos[i] + 1] := FDigits[i + 1];
end;

function TStTimeEdit.GetValue: string;
begin
  Result := GetDisplayText;
end;

function TStTimeEdit.GetSelStart: Integer;
begin
  if FSelAll then Result := 0 else Result := DigitPos[FActive];
end;

function TStTimeEdit.GetSelLength: Integer;
begin
  if FSelAll then Result := 12 else Result := 0;
end;

procedure TStTimeEdit.Render;
var
  V: string;
begin
  Invalidate;
  V := GetValue;
  if V <> FLastValue then
  begin
    FLastValue := V;
    if Assigned(FOnChange) then FOnChange(Self);
  end;
end;

procedure TStTimeEdit.FocusIfPossible;
begin
  if (not Focused) and Showing and CanFocus then SetFocus;
end;

procedure TStTimeEdit.SetValue(const S: string);
var
  i: Integer;
  raw: string;
begin
  if (Length(S) = 12) and (S[3] = ':') and (S[6] = ':') and (S[9] = ',') then
    raw := Copy(S, 1, 2) + Copy(S, 4, 2) + Copy(S, 7, 2) + Copy(S, 10, 3)
  else if Length(S) = 9 then
    raw := S
  else
    Exit;
  for i := 1 to 9 do
    if not ((raw[i] >= '0') and (raw[i] <= '9')) then Exit;
  FDigits := raw;
  if not IsValid then FDigits := '000000000';
  Render;
end;

procedure TStTimeEdit.SetReadOnly(Value: Boolean);
begin
  if FReadOnly <> Value then
  begin
    FReadOnly := Value;
    if FReadOnly and FEditing then LeaveEdit;
    Render;
  end;
end;

function TStTimeEdit.IsValid: Boolean;
  function V(A, B: Integer): Integer;
  begin
    Result := StrToIntDef(Copy(FDigits, A, B - A + 1), 999);
  end;
begin
  Result := (V(1, 2) <= 23) and (V(3, 4) <= 59) and (V(5, 6) <= 59);
end;

function TStTimeEdit.SlotOfBoundary(B: Integer): Integer;
var
  L, i, best: Integer;
begin
  if B = 0 then begin Result := 1; Exit; end;
  if B > 12 then B := 12;
  L := B - 1;
  for i := 0 to 8 do
    if DigitPos[i] = L then begin Result := i; Exit; end;
  best := 0;
  for i := 0 to 8 do
    if DigitPos[i] < B then best := i;
  Result := best;
end;

procedure TStTimeEdit.Layout(ACanvas: TCanvas; const S: string);
var
  i: Integer;
begin
  ACanvas.Font := Font;
  FCharH := ACanvas.TextHeight('0Ag');
  FTextTop := 8;
  FLabelTop := Height - 20;
  for i := 0 to 12 do
    FBound[i] := 16 + ACanvas.TextWidth(Copy(S, 1, i));
end;

function TStTimeEdit.BoundaryAtX(X: Integer): Integer;
var
  i, d, best, bestD: Integer;
begin
  best := 0;
  bestD := MaxInt;
  for i := 0 to 12 do
  begin
    d := Abs(FBound[i] - X);
    if d < bestD then
    begin
      bestD := d;
      best := i;
    end;
  end;
  Result := best;
end;

function TStTimeEdit.CharIndexAtX(X: Integer): Integer;
var
  i: Integer;
begin
  Result := 0;
  for i := 0 to 11 do
    if (X >= FBound[i]) and (X < FBound[i + 1]) then
    begin
      Result := i;
      Exit;
    end;
  if X >= FBound[12] then Result := 11;
end;

function TStTimeEdit.SegmentOfChar(C: Integer): Char;
begin
  case C of
    0, 1:     Result := 'h';
    3, 4:     Result := 'm';
    6, 7:     Result := 's';
    9, 10, 11: Result := 'x';
  else
    Result := #0;
  end;
end;

function TStTimeEdit.SegmentOfSlot(Slot: Integer): Char;
begin
  case Slot of
    0, 1:    Result := 'h';
    2, 3:    Result := 'm';
    4, 5:    Result := 's';
    6, 7, 8: Result := 'x';
  else
    Result := #0;
  end;
end;

function TStTimeEdit.HintOfSegment(Seg: Char): string;
begin
  case Seg of
    'h': Result := StHour;
    'm': Result := StMinute;
    's': Result := StSecond;
    'x': Result := StMillisecond;
  else
    Result := '';
  end;
end;

procedure TStTimeEdit.SetCaret(B: Integer);
begin
  FSelAll := False;
  FActive := SlotOfBoundary(B);
  FCaretVisible := True;
  Render;
end;

procedure TStTimeEdit.TypeDigit(Ch: Char);
var
  old: string;
  p: Integer;
begin
  if FSelAll then
  begin
    FDigits := '000000000';
    FActive := 0;
    FSelAll := False;
  end;
  old := FDigits;
  p := FActive + 1;
  FDigits[p] := Ch;
  if not IsValid then
  begin
    FDigits := old;
    Exit;
  end;
  if FActive < 8 then Inc(FActive);
  FCaretVisible := True;
  Render;
end;

procedure TStTimeEdit.DeleteAll;
begin
  FDigits := '000000000';
  FSelAll := False;
  FActive := 0;
  Render;
end;

procedure TStTimeEdit.ApplyPreset(Seg: Char; Value: Integer);
var
  a, w, maxv, i: Integer;
  s, old: string;
begin
  case Seg of
    'h': begin a := 1; w := 2; maxv := 23; end;
    'm': begin a := 3; w := 2; maxv := 59; end;
    's': begin a := 5; w := 2; maxv := 59; end;
    'x': begin a := 7; w := 3; maxv := 999; end;
  else
    Exit;
  end;
  if (Value < 0) or (Value > maxv) then Exit;
  s := IntToStr(Value);
  while Length(s) < w do s := '0' + s;
  old := FDigits;
  for i := 0 to w - 1 do FDigits[a + i] := s[i + 1];
  if not IsValid then
  begin
    FDigits := old;
    Exit;
  end;
  FSelAll := False;
  Render;
end;

procedure TStTimeEdit.ActivateEdit;
begin
  if FReadOnly then Exit;
  FEditing := True;
  FSelAll := True;
  FActive := 0;
  FCaretVisible := True;
  FSavedDigits := FDigits;
  FocusIfPossible;
  Render;
end;

procedure TStTimeEdit.LeaveEdit;
begin
  FEditing := False;
  FSelAll := False;
  FSavedDigits := FDigits;
  Render;
end;

procedure TStTimeEdit.RevertEdit;
begin
  FDigits := FSavedDigits;
  LeaveEdit;
end;

procedure TStTimeEdit.Paint;
begin
  DrawTo(Canvas);
end;

procedure TStTimeEdit.DrawTo(ACanvas: TCanvas);
var
  S, Lbl, Badge: string;
  i, X, Cx, Seg0, Seg1: Integer;
  Seg: Char;
  R: TRect;
  OldFontName: string;
  OldFontSize: Integer;
begin
  S := GetDisplayText;
  Layout(ACanvas, S);

  // background
  ACanvas.Brush.Style := bsSolid;
  ACanvas.Brush.Color := CL_BG;
  ACanvas.FillRect(Rect(0, 0, Width, Height));

  // hovered segment highlight
  if (FHotSeg <> #0) and not FSelAll then
  begin
    case FHotSeg of
      'h': begin Seg0 := 0; Seg1 := 2; end;
      'm': begin Seg0 := 3; Seg1 := 5; end;
      's': begin Seg0 := 6; Seg1 := 8; end;
    else
      begin Seg0 := 9; Seg1 := 12; end;
    end;
    ACanvas.Brush.Color := CL_BG_HOT;
    ACanvas.FillRect(Rect(FBound[Seg0] - 2, 4, FBound[Seg1] + 2,
                          FTextTop + FCharH + 4));
  end;

  // border
  ACanvas.Brush.Style := bsClear;
  if FEditing then
  begin
    ACanvas.Pen.Color := CL_BORDER;
    ACanvas.Pen.Width := 2;
    ACanvas.RoundRect(1, 1, Width - 2, Height - 2, 9, 9);
  end
  else
  begin
    ACanvas.Pen.Color := CL_IDLE_BDR;
    ACanvas.Pen.Width := 1;
    ACanvas.RoundRect(0, 0, Width - 1, Height - 1, 8, 8);
  end;

  // character by character
  ACanvas.Font := Font;
  for i := 0 to 11 do
  begin
    Seg := SegmentOfChar(i);
    X := FBound[i];
    R := Rect(X, FTextTop, FBound[i + 1], FTextTop + FCharH);
    ACanvas.Brush.Style := bsSolid;
    if FSelAll and (FEditing or Focused) then
      ACanvas.Brush.Color := CL_SEL_BG
    else if FEditing and (not FSelAll) and (DigitPos[FActive] = i) then
      ACanvas.Brush.Color := CL_ACT_BG
    else
    begin
      ACanvas.Brush.Style := bsClear;
      ACanvas.Brush.Color := CL_BG;
    end;
    if ACanvas.Brush.Style = bsSolid then ACanvas.FillRect(R);

    ACanvas.Brush.Style := bsClear;
    if FSelAll and (FEditing or Focused) then
      ACanvas.Font.Color := CL_SEL_FG
    else if FEditing and (not FSelAll) and (DigitPos[FActive] = i) then
      ACanvas.Font.Color := CL_ACT_FG
    else if Seg = #0 then
      ACanvas.Font.Color := CL_SEP
    else
      ACanvas.Font.Color := CL_TEXT;
    ACanvas.TextOut(X, FTextTop, Copy(S, i + 1, 1));
    ACanvas.Font := Font;
  end;

  // caret
  if FEditing and Focused and (not FSelAll) and FCaretVisible then
  begin
    ACanvas.Pen.Color := CL_ACT_FG;
    ACanvas.Pen.Width := 2;
    X := FBound[DigitPos[FActive]];
    ACanvas.MoveTo(X, FTextTop + 1);
    ACanvas.LineTo(X, FTextTop + FCharH - 1);
  end;

  // bottom labels: hour / minute / second / millisecond
  OldFontName := Font.Name;
  OldFontSize := Font.Size;
  ACanvas.Font.Name := 'Microsoft YaHei UI';
  ACanvas.Font.Size := 8;
  ACanvas.Font.Style := [];
  ACanvas.Brush.Style := bsClear;
  ACanvas.Font.Color := CL_LABEL;
  Lbl := StHour; Cx := (FBound[0] + FBound[2]) div 2;
  ACanvas.TextOut(Cx - ACanvas.TextWidth(Lbl) div 2, FLabelTop, Lbl);
  Lbl := StMinute; Cx := (FBound[3] + FBound[5]) div 2;
  ACanvas.TextOut(Cx - ACanvas.TextWidth(Lbl) div 2, FLabelTop, Lbl);
  Lbl := StSecond; Cx := (FBound[6] + FBound[8]) div 2;
  ACanvas.TextOut(Cx - ACanvas.TextWidth(Lbl) div 2, FLabelTop, Lbl);
  Lbl := StMillisecond; Cx := (FBound[9] + FBound[12]) div 2;
  ACanvas.TextOut(Cx - ACanvas.TextWidth(Lbl) div 2, FLabelTop, Lbl);

  // hovered segment badge at top-right
  Badge := HintOfSegment(FHotSeg);
  if Badge <> '' then
  begin
    ACanvas.Font.Color := CL_ACT_FG;
    ACanvas.Brush.Color := CL_BADGE_BG;
    ACanvas.Brush.Style := bsSolid;
    ACanvas.Pen.Color := CL_BORDER;
    ACanvas.Pen.Width := 1;
    R := Rect(Width - ACanvas.TextWidth(Badge) - 20, 3, Width - 6, 21);
    ACanvas.RoundRect(R.Left, R.Top, R.Right, R.Bottom, 5, 5);
    ACanvas.Brush.Style := bsClear;
    ACanvas.TextOut(R.Left + 7, R.Top + 2, Badge);
  end;

  ACanvas.Font.Name := OldFontName;
  ACanvas.Font.Size := OldFontSize;
  ACanvas.Font := Font;
end;

procedure TStTimeEdit.WMGetDlgCode(var M: TWMGetDlgCode);
begin
  M.Result := DLGC_WANTARROWS or DLGC_WANTCHARS;
end;

procedure TStTimeEdit.KeyPress(var Key: Char);
begin
  Key := #0;
end;

procedure TStTimeEdit.KeyDown(var Key: Word; Shift: TShiftState);
var
  Ctrl: Boolean;
  K: Word;
begin
  if Key = VK_TAB then
  begin
    inherited KeyDown(Key, Shift);
    Exit;
  end;

  K := Key;
  Ctrl := ssCtrl in Shift;

  if FReadOnly then
  begin
    // read-only: allow copying the text only, ignore every editing key
    if Ctrl and (K = Ord('C')) then
      Clipboard.AsText := GetDisplayText;
    Key := 0;
    Exit;
  end;

  // main keyboard digits
  if (K >= Ord('0')) and (K <= Ord('9')) and (not Ctrl) then
  begin
    TypeDigit(Chr(K));
    Key := 0;
    Exit;
  end;

  // numeric keypad digits
  if (K >= $60) and (K <= $69) and (not Ctrl) then
  begin
    TypeDigit(Chr(Ord('0') + K - $60));
    Key := 0;
    Exit;
  end;

  case K of
    VK_DELETE:
      if FSelAll then DeleteAll
      else
      begin
        FDigits[FActive + 1] := '0';
        Render;
      end;
    VK_BACK:
      if FSelAll then DeleteAll
      else
      begin
        if FActive > 0 then Dec(FActive);
        FDigits[FActive + 1] := '0';
        FCaretVisible := True;
        Render;
      end;
    VK_HOME:   SetCaret(0);
    VK_END:    SetCaret(12);
    VK_LEFT:
      begin
        if FActive > 0 then Dec(FActive);
        FCaretVisible := True;
        Render;
      end;
    VK_RIGHT:
      begin
        if FActive < 8 then Inc(FActive);
        FCaretVisible := True;
        Render;
      end;
    VK_UP: StepSegment(1);
    VK_DOWN: StepSegment(-1);
    VK_RETURN: LeaveEdit;
    VK_ESCAPE: RevertEdit;
  end;

  if Ctrl then
    case K of
      Ord('A'):
        begin
          FSelAll := True;
          Render;
        end;
      Ord('C'): Clipboard.AsText := GetDisplayText;
      Ord('X'):
        begin
          Clipboard.AsText := GetDisplayText;
          DeleteAll;
        end;
      Ord('V'):
        begin
          FSelAll := False;
          SetValue(Clipboard.AsText);
        end;
    end;

  Key := 0;
end;

procedure TStTimeEdit.DoEnter;
begin
  inherited DoEnter;
  FCaretVisible := True;
  FCaretTimer.Enabled := not FReadOnly;
  Invalidate;
end;

procedure TStTimeEdit.DoExit;
begin
  FCaretTimer.Enabled := False;
  LeaveEdit;
  inherited DoExit;
end;

procedure TStTimeEdit.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  if Button = mbLeft then
  begin
    FocusIfPossible;
    if FReadOnly then Exit;
    if not FEditing then ActivateEdit
    else SetCaret(BoundaryAtX(X));
    Exit;
  end;
  if Button = mbRight then
  begin
    if not FReadOnly then ShowSegmentMenu(X, Y);
    Exit;
  end;
  inherited MouseDown(Button, Shift, X, Y);
end;

procedure TStTimeEdit.MouseUp(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited MouseUp(Button, Shift, X, Y);
end;

procedure TStTimeEdit.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  Seg: Char;
begin
  Seg := SegmentOfChar(CharIndexAtX(X));
  if Seg <> FHotSeg then
  begin
    FHotSeg := Seg;
    Hint := HintOfSegment(Seg);
    Invalidate;
  end;
  inherited MouseMove(Shift, X, Y);
end;

procedure TStTimeEdit.WMContextMenu(var M: TMessage);
begin
  M.Result := 1;
end;

procedure TStTimeEdit.ShowSegmentMenu(X, Y: Integer);
var
  Seg: Char;
  i, V, CurVal: Integer;
  It: TMenuItem;
  P: TPoint;
  Handled: Boolean;
  Values: array of Integer;
  List: TStIntMenuItems;
begin
  Seg := SegmentOfChar(CharIndexAtX(X));
  FPopup.Items.Clear;

  // current value of the clicked segment (used to bold the matching preset)
  case Seg of
    'h': CurVal := StrToIntDef(Copy(FDigits, 1, 2), 0);
    'm': CurVal := StrToIntDef(Copy(FDigits, 3, 2), 0);
    's': CurVal := StrToIntDef(Copy(FDigits, 5, 2), 0);
    'x': CurVal := StrToIntDef(Copy(FDigits, 7, 3), 0);
  else
    CurVal := -1;
  end;

  List := nil;
  case Seg of
    'h': List := FHourItems;
    'm': List := FMinuteItems;
    's': List := FSecondItems;
    'x': List := FMsItems;
  end;

  if (List <> nil) and (List.Count > 0) then
  begin
    // custom preset list replaces the built-in list for this segment
    for i := 0 to List.Count - 1 do
    begin
      V := List.Items[i].Value;
      It := TMenuItem.Create(FPopup);
      It.Caption := IntToStr(V);
      It.Tag := Ord(Seg) * MENU_TAG_BASE + V;
      It.OnClick := PresetClick;
      It.Default := (CurVal >= 0) and (V = CurVal);
      FPopup.Items.Add(It);
    end;
  end
  else
  begin
    // Presets per segment. SetLength + assignments instead of a dynamic
    // array literal so the same code compiles in Delphi 7 and in modern
    // Delphies.
    case Seg of
      'h':
        begin
          SetLength(Values, 5);
          Values[0] := 1; Values[1] := 2; Values[2] := 3; Values[3] := 4;
          Values[4] := 5;
        end;
      'm', 's':
        begin
          SetLength(Values, 19);
          Values[0]  := 1;  Values[1]  := 2;  Values[2]  := 3;  Values[3]  := 4;
          Values[4]  := 5;  Values[5]  := 6;  Values[6]  := 7;  Values[7]  := 8;
          Values[8]  := 9;  Values[9]  := 10; Values[10] := 15; Values[11] := 20;
          Values[12] := 25; Values[13] := 30; Values[14] := 35; Values[15] := 40;
          Values[16] := 45; Values[17] := 50; Values[18] := 55;
        end;
      'x':
        begin
          SetLength(Values, 9);
          Values[0] := 100; Values[1] := 200; Values[2] := 300;
          Values[3] := 400; Values[4] := 500; Values[5] := 600;
          Values[6] := 700; Values[7] := 800; Values[8] := 900;
        end;
    else
      SetLength(Values, 0);
    end;

    for i := 0 to High(Values) do
    begin
      It := TMenuItem.Create(FPopup);
      It.Caption := IntToStr(Values[i]);
      It.Tag := Ord(Seg) * MENU_TAG_BASE + Values[i];
      It.OnClick := PresetClick;
      FPopup.Items.Add(It);
    end;
  end;

  if FShowClear or FShowClearAll then
  begin
    It := TMenuItem.Create(FPopup);
    It.Caption := '-';
    FPopup.Items.Add(It);

    if FShowClear then
    begin
      It := TMenuItem.Create(FPopup);
      It.Caption := StMenuClear;
      It.Tag := Ord(Seg) * MENU_TAG_BASE;
      It.OnClick := PresetClick;
      FPopup.Items.Add(It);
    end;

    if FShowClearAll then
    begin
      It := TMenuItem.Create(FPopup);
      It.Caption := StMenuClearAll;
      It.Tag := -2;
      It.OnClick := PresetClick;
      FPopup.Items.Add(It);
    end;
  end;

  Handled := False;
  if Assigned(FOnSegmentMenuPopup) then
    FOnSegmentMenuPopup(Self, FPopup, X, Y, Handled);
  if Handled then Exit;

  P := ClientToScreen(Point(X, Y));
  FPopup.Popup(P.X, P.Y);
end;

procedure TStTimeEdit.PresetClick(Sender: TObject);
var
  T: Integer;
begin
  T := (Sender as TMenuItem).Tag;
  if T = -2 then DeleteAll
  else ApplyPreset(Char(T div MENU_TAG_BASE), T mod MENU_TAG_BASE);
end;

function TStTimeEdit.GetHour: Integer;
begin
  Result := StrToIntDef(Copy(FDigits, 1, 2), 0);
end;

function TStTimeEdit.GetMinute: Integer;
begin
  Result := StrToIntDef(Copy(FDigits, 3, 2), 0);
end;

function TStTimeEdit.GetSecond: Integer;
begin
  Result := StrToIntDef(Copy(FDigits, 5, 2), 0);
end;

function TStTimeEdit.GetMillisecond: Integer;
begin
  Result := StrToIntDef(Copy(FDigits, 7, 3), 0);
end;

function TStTimeEdit.GetAsMilliseconds: Int64;
begin
  Result := Int64(GetHour) * 3600000 + Int64(GetMinute) * 60000
          + Int64(GetSecond) * 1000 + GetMillisecond;
end;

procedure TStTimeEdit.SetAsMilliseconds(AValue: Int64);
var
  H, M, S, MS: Integer;
begin
  if AValue < 0 then AValue := 0;
  AValue := AValue mod MS_PER_DAY;
  H := Integer(AValue div 3600000);
  M := Integer((AValue div 60000) mod 60);
  S := Integer((AValue div 1000) mod 60);
  MS := Integer(AValue mod 1000);
  SetTime(H, M, S, MS);
end;

function TStTimeEdit.GetAsTime: TDateTime;
begin
  Result := GetAsMilliseconds / MS_PER_DAY;
end;

procedure TStTimeEdit.SetAsTime(AValue: TDateTime);
var
  MS: Int64;
begin
  if AValue < 0 then AValue := 0;
  MS := Round(Frac(AValue) * MS_PER_DAY);
  SetAsMilliseconds(MS);
end;

procedure TStTimeEdit.SetTime(AHour, AMinute, ASecond, AMillisecond: Integer);
begin
  if AHour < 0 then AHour := 0 else if AHour > 23 then AHour := 23;
  if AMinute < 0 then AMinute := 0 else if AMinute > 59 then AMinute := 59;
  if ASecond < 0 then ASecond := 0 else if ASecond > 59 then ASecond := 59;
  if AMillisecond < 0 then AMillisecond := 0
  else if AMillisecond > 999 then AMillisecond := 999;
  FDigits := PadInt(AHour, 2) + PadInt(AMinute, 2) +
    PadInt(ASecond, 2) + PadInt(AMillisecond, 3);
  FSelAll := False;
  Render;
end;

procedure TStTimeEdit.SetNow;
var
  H, M, S, MS: Word;
begin
  DecodeTime(Now, H, M, S, MS);
  SetTime(H, M, S, MS);
end;

procedure TStTimeEdit.Clear;
begin
  DeleteAll;
end;

procedure TStTimeEdit.StepSegment(Delta: Integer);
var
  H, M, S, MS: Integer;
begin
  if FSelAll then
  begin
    FSelAll := False;
    FActive := 0;
  end;
  H := GetHour;
  M := GetMinute;
  S := GetSecond;
  MS := GetMillisecond;
  case SegmentOfSlot(FActive) of
    'h': H := (H + Delta + 24) mod 24;
    'm': M := (M + Delta + 60) mod 60;
    's': S := (S + Delta + 60) mod 60;
    'x': MS := (MS + Delta + 1000) mod 1000;
  end;
  FDigits := PadInt(H, 2) + PadInt(M, 2) + PadInt(S, 2) + PadInt(MS, 3);
  FSelAll := False;
  FCaretVisible := True;
  Render;
end;

procedure TStTimeEdit.TestActivate;
begin
  ActivateEdit;
end;

procedure TStTimeEdit.TestSetCaret(B: Integer);
begin
  SetCaret(B);
end;

procedure TStTimeEdit.TestSelectChar(C: Integer);
begin
  FSelAll := False;
  FActive := SlotOfBoundary(C + 1);
  Render;
end;

procedure TStTimeEdit.TestKey(Ch: Char);
begin
  if (Ch >= '0') and (Ch <= '9') then TypeDigit(Ch);
end;

procedure TStTimeEdit.TestVirtualKey(VK: Word);
var
  K: Word;
begin
  K := VK;
  KeyDown(K, []);
end;

procedure TStTimeEdit.TestPreset(Seg: Char; Value: Integer);
begin
  ApplyPreset(Seg, Value);
end;

procedure TStTimeEdit.TestLeave;
begin
  LeaveEdit;
end;

procedure TStTimeEdit.TestRevert;
begin
  RevertEdit;
end;

function TStTimeEdit.TestHintAt(C: Integer): string;
begin
  Result := HintOfSegment(SegmentOfChar(C));
end;

function TStTimeEdit.TestSegmentAt(C: Integer): Char;
begin
  Result := SegmentOfChar(C);
end;

function TStTimeEdit.TestCharFromPoint(X, Y: Integer): Integer;
begin
  Result := BoundaryAtX(X);
end;

function TStTimeEdit.TestCharIndexFromPoint(X: Integer): Integer;
begin
  Result := CharIndexAtX(X);
end;

procedure TStTimeEdit.TestRealKey(VK: Word; Shift: TShiftState);
var
  K: Word;
begin
  K := VK;
  KeyDown(K, Shift);
end;

procedure TStTimeEdit.TestMouseClick(X, Y: Integer; Button: TMouseButton);
begin
  MouseDown(Button, [], X, Y);
  MouseUp(Button, [], X, Y);
end;

procedure TStTimeEdit.TestPaintTo(ACanvas: TCanvas);
begin
  DrawTo(ACanvas);
end;

end.
