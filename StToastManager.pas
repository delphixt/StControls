unit StToastManager;

{ StToastManager.pas
  TStToast: non-visual VCL component that manages toast notifications.
  Part of the StControls package.

  Quick start (zero configuration, global singleton):
    uses StToastManager;
    ToastInfo('Saved');
    ToastSuccess('Done|Details here', 3000);
    ToastShowTitle('Upload', '3 files uploaded');
    ToastPersistent('Click to dismiss');

  Component usage (drop TStToast on a form, set properties at design time):
    StToast1.Position := tpBottomRight;
    StToast1.ShowIcon := True;
    StToast1.ShowCloseButton := True;
    StToast1.Success('Operation completed');

  Compatible with Delphi 7 / 2007 / 10.3 / 13 (ASCII source). }

interface

{$IF RTLVersion >= 23.0}
uses
  Winapi.Windows,
  System.SysUtils, System.Classes, System.Types,
  Vcl.Controls, Vcl.Forms, Vcl.Graphics,
  StConsts, StToastTypes;
{$ELSE}
uses
  Windows,
  SysUtils, Classes, Types,
  Controls, Forms, Graphics,
  StConsts, StToastTypes;
{$IFEND}

{ Re-export public types and enum constants here: Delphi's uses clause is not
  transitive, so callers only need "uses StToastManager;" to write tkSuccess,
  tpBottomRight, taSlideUp, TStToastKind, etc. }
const
  STTOAST_DEFAULT_DURATION = StToastTypes.STTOAST_DEFAULT_DURATION;
  STTOAST_DEFAULT_FADE     = StToastTypes.STTOAST_DEFAULT_FADE;
  STTOAST_DEFAULT_ALPHA    = StToastTypes.STTOAST_DEFAULT_ALPHA;
  STTOAST_DEFAULT_WIDTH    = StToastTypes.STTOAST_DEFAULT_WIDTH;
  STTOAST_DEFAULT_MINWIDTH = StToastTypes.STTOAST_DEFAULT_MINWIDTH;
  STTOAST_DEFAULT_HEIGHT   = StToastTypes.STTOAST_DEFAULT_HEIGHT;
  STTOAST_DEFAULT_MARGIN   = StToastTypes.STTOAST_DEFAULT_MARGIN;
  STTOAST_DEFAULT_SPACING  = StToastTypes.STTOAST_DEFAULT_SPACING;
  STTOAST_DEFAULT_MAXCOUNT = StToastTypes.STTOAST_DEFAULT_MAXCOUNT;
  STTOAST_DEFAULT_RADIUS   = StToastTypes.STTOAST_DEFAULT_RADIUS;

  tkNone    = StToastTypes.tkNone;
  tkInfo    = StToastTypes.tkInfo;
  tkSuccess = StToastTypes.tkSuccess;
  tkWarning = StToastTypes.tkWarning;
  tkError   = StToastTypes.tkError;

  tpActiveCenterBottom = StToastTypes.tpActiveCenterBottom;
  tpTopLeft            = StToastTypes.tpTopLeft;
  tpTopCenter          = StToastTypes.tpTopCenter;
  tpTopRight           = StToastTypes.tpTopRight;
  tpBottomLeft         = StToastTypes.tpBottomLeft;
  tpBottomCenter       = StToastTypes.tpBottomCenter;
  tpBottomRight        = StToastTypes.tpBottomRight;
  tpScreenCenter       = StToastTypes.tpScreenCenter;
  tpCustom             = StToastTypes.tpCustom;

  taNone       = StToastTypes.taNone;
  taFade       = StToastTypes.taFade;
  taSlideUp    = StToastTypes.taSlideUp;
  taSlideDown  = StToastTypes.taSlideDown;
  taSlideLeft  = StToastTypes.taSlideLeft;
  taSlideRight = StToastTypes.taSlideRight;

type
  TStToastKind = StToastTypes.TStToastKind;
  TStToastPosition = StToastTypes.TStToastPosition;
  TStToastAnimation = StToastTypes.TStToastAnimation;
  TStToastClickEvent = StToastTypes.TStToastClickEvent;
  TStToastIdEvent = StToastTypes.TStToastIdEvent;

  TStToast = class(TComponent)
  private
    FItems: TList;  { active toasts, used for layout }
    FAll: TList;    { active + fading out, used for safe shutdown }
    FNextId: Integer;
    FKind: TStToastKind;
    FDuration: Integer;
    FFadeDuration: Integer;
    FAnimation: TStToastAnimation;
    FPosition: TStToastPosition;
    FCustomX: Integer;
    FCustomY: Integer;
    FMargin: Integer;
    FSpacing: Integer;
    FMaxCount: Integer;
    FOpacity: Byte;
    FBorderRadius: Integer;
    FWidth: Integer;
    FMinWidth: Integer;
    FMinHeight: Integer;
    FShowIcon: Boolean;
    FShowCloseHint: Boolean;
    FClickToClose: Boolean;
    FPauseOnHover: Boolean;
    FStayOnTop: Boolean;
    FAllowDuplicate: Boolean;
    FSoundEnabled: Boolean;
    FPaused: Boolean;
    FShowProgress: Boolean;
    FShowCloseButton: Boolean;
    FUseCustomBackground: Boolean;
    FTextColor: TColor;
    FInfoColor: TColor;
    FSuccessColor: TColor;
    FWarningColor: TColor;
    FErrorColor: TColor;
    FBackgroundColor: TColor;
    FProgressColor: TColor;
    FCloseHintText: string;
    FFont: TFont;
    FOnToastClick: TStToastClickEvent;
    FOnToastClose: TStToastIdEvent;
    FOnToastShow: TStToastIdEvent;
    function GetCount: Integer;
    function MakeStyle: TStToastStyle;
    function MakeData(const ATitle, AMsg: string; AKind: TStToastKind;
      ADuration: Integer): TStToastData;
    function IndexOfId(AId: Integer): Integer;
    procedure SetFont(const Value: TFont);
    procedure SetPaused(Value: Boolean);
    procedure ToastAction(Sender: TObject; AToastId: Integer;
      AAction: TStToastAction; AButton: TMouseButton);
    procedure DoLayout;
    function AddToast(const AData: TStToastData; AFixedPos: Boolean = False;
      AFixedX: Integer = 0; AFixedY: Integer = 0): Integer;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    { Basic show: uses Kind and Duration properties }
    function Show(const AMsg: string): Integer;
    { Show with explicit kind and optional duration (-1 = property, 0 = persistent) }
    function ShowEx(const AMsg: string; AKind: TStToastKind;
      ADuration: Integer = -1): Integer;
    { Two-line toast: title in bold, message below }
    function ShowWithTitle(const ATitle, AMsg: string;
      AKind: TStToastKind = tkInfo; ADuration: Integer = -1): Integer;
    { Show at an absolute screen position (does not move other toasts) }
    function ShowAt(const AMsg: string; const APos: TPoint;
      AKind: TStToastKind = tkInfo; ADuration: Integer = -1): Integer; overload;
    function ShowAt(const ATitle, AMsg: string; const APos: TPoint;
      AKind: TStToastKind = tkInfo; ADuration: Integer = -1): Integer; overload;

    { Shortcuts for each severity }
    function Info(const AMsg: string; ADuration: Integer = -1): Integer; overload;
    function Success(const AMsg: string; ADuration: Integer = -1): Integer; overload;
    function Warning(const AMsg: string; ADuration: Integer = -1): Integer; overload;
    function Error(const AMsg: string; ADuration: Integer = -1): Integer; overload;
    { Shortcuts with a bold title line }
    function Info(const ATitle, AMsg: string; ADuration: Integer = -1): Integer; overload;
    function Success(const ATitle, AMsg: string; ADuration: Integer = -1): Integer; overload;
    function Warning(const ATitle, AMsg: string; ADuration: Integer = -1): Integer; overload;
    function Error(const ATitle, AMsg: string; ADuration: Integer = -1): Integer; overload;
    { Persistent toast: never fades out automatically, click to close }
    function Persistent(const AMsg: string;
      AKind: TStToastKind = tkInfo): Integer; overload;
    function Persistent(const ATitle, AMsg: string;
      AKind: TStToastKind = tkInfo): Integer; overload;

    { Close one toast (fades out) or all active toasts }
    procedure Close(AToastId: Integer);
    procedure CloseAll;
    function IsActive(AToastId: Integer): Boolean;
    { Target screen rectangle of an active toast (0,0,0,0 when not found) }
    function ToastBounds(AToastId: Integer): TRect;

    property Count: Integer read GetCount;
  published
    property Kind: TStToastKind read FKind write FKind default tkInfo;
    property Duration: Integer read FDuration write FDuration
      default STTOAST_DEFAULT_DURATION;
    property FadeDuration: Integer read FFadeDuration write FFadeDuration
      default STTOAST_DEFAULT_FADE;
    property Animation: TStToastAnimation read FAnimation write FAnimation
      default taFade;
    property Position: TStToastPosition read FPosition write FPosition
      default tpActiveCenterBottom;
    property CustomX: Integer read FCustomX write FCustomX default 100;
    property CustomY: Integer read FCustomY write FCustomY default 100;
    property Margin: Integer read FMargin write FMargin
      default STTOAST_DEFAULT_MARGIN;
    property Spacing: Integer read FSpacing write FSpacing
      default STTOAST_DEFAULT_SPACING;
    property MaxCount: Integer read FMaxCount write FMaxCount
      default STTOAST_DEFAULT_MAXCOUNT;
    property Opacity: Byte read FOpacity write FOpacity
      default STTOAST_DEFAULT_ALPHA;
    property BorderRadius: Integer read FBorderRadius write FBorderRadius
      default STTOAST_DEFAULT_RADIUS;
    { Maximum card width / wrap limit; actual width fits content down to MinWidth. }
    property Width: Integer read FWidth write FWidth
      default STTOAST_DEFAULT_WIDTH;
    property MinWidth: Integer read FMinWidth write FMinWidth
      default STTOAST_DEFAULT_MINWIDTH;
    property MinHeight: Integer read FMinHeight write FMinHeight
      default STTOAST_DEFAULT_HEIGHT;
    property ShowIcon: Boolean read FShowIcon write FShowIcon default False;
    property ShowCloseHint: Boolean read FShowCloseHint write FShowCloseHint
      default False;
    property CloseHintText: string read FCloseHintText write FCloseHintText;
    property ClickToClose: Boolean read FClickToClose write FClickToClose
      default False;
    property PauseOnHover: Boolean read FPauseOnHover write FPauseOnHover
      default False;
    property StayOnTop: Boolean read FStayOnTop write FStayOnTop default False;
    property AllowDuplicate: Boolean read FAllowDuplicate write FAllowDuplicate
      default True;
    property SoundEnabled: Boolean read FSoundEnabled write FSoundEnabled
      default False;
    { Freezes the countdown of every live toast while True. }
    property Paused: Boolean read FPaused write SetPaused default False;
    { Draws a remaining-time bar along the bottom edge (timed toasts only). }
    property ShowProgress: Boolean read FShowProgress write FShowProgress
      default False;
    property ProgressColor: TColor read FProgressColor write FProgressColor
      default clWhite;
    { Draws an explicit close button on the right edge of every card. }
    property ShowCloseButton: Boolean read FShowCloseButton write FShowCloseButton
      default False;
    property UseCustomBackground: Boolean read FUseCustomBackground
      write FUseCustomBackground default False;
    property Font: TFont read FFont write SetFont;
    property TextColor: TColor read FTextColor write FTextColor default clWhite;
    property InfoColor: TColor read FInfoColor write FInfoColor;
    property SuccessColor: TColor read FSuccessColor write FSuccessColor;
    property WarningColor: TColor read FWarningColor write FWarningColor;
    property ErrorColor: TColor read FErrorColor write FErrorColor;
    property BackgroundColor: TColor read FBackgroundColor
      write FBackgroundColor;
    property OnToastClick: TStToastClickEvent read FOnToastClick
      write FOnToastClick;
    property OnToastClose: TStToastIdEvent read FOnToastClose
      write FOnToastClose;
    property OnToastShow: TStToastIdEvent read FOnToastShow write FOnToastShow;
  end;

{ Global ready-to-use singleton. Customize its properties directly if needed:
    StToast.Position := tpBottomRight;
    StToast.ShowIcon := True;
    StToast.Success('Done'); }
var
  StToast: TStToast = nil;

function ToastManager: TStToast;

{ Drop-in helpers operating on the global singleton }
procedure ToastShow(const AMsg: string; AKind: TStToastKind = tkInfo;
  ADurationMS: Integer = STTOAST_DEFAULT_DURATION);
function ToastShowTitle(const ATitle, AMsg: string;
  AKind: TStToastKind = tkInfo;
  ADurationMS: Integer = STTOAST_DEFAULT_DURATION): Integer;
procedure ToastInfo(const AMsg: string;
  ADurationMS: Integer = STTOAST_DEFAULT_DURATION);
procedure ToastSuccess(const AMsg: string;
  ADurationMS: Integer = STTOAST_DEFAULT_DURATION);
procedure ToastWarning(const AMsg: string;
  ADurationMS: Integer = STTOAST_DEFAULT_DURATION);
procedure ToastError(const AMsg: string;
  ADurationMS: Integer = STTOAST_DEFAULT_DURATION);
function ToastInfoTitle(const ATitle, AMsg: string;
  ADurationMS: Integer = STTOAST_DEFAULT_DURATION): Integer;
function ToastSuccessTitle(const ATitle, AMsg: string;
  ADurationMS: Integer = STTOAST_DEFAULT_DURATION): Integer;
function ToastWarningTitle(const ATitle, AMsg: string;
  ADurationMS: Integer = STTOAST_DEFAULT_DURATION): Integer;
function ToastErrorTitle(const ATitle, AMsg: string;
  ADurationMS: Integer = STTOAST_DEFAULT_DURATION): Integer;
procedure ToastPersistent(const AMsg: string; AKind: TStToastKind = tkInfo);
procedure ToastClose(AToastId: Integer);
procedure ToastClear;

implementation

uses
  StToastCore;

constructor TStToast.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FItems := TList.Create;
  FAll := TList.Create;
  FNextId := 1;
  FKind := tkInfo;
  FDuration := STTOAST_DEFAULT_DURATION;
  FFadeDuration := STTOAST_DEFAULT_FADE;
  FAnimation := taFade;
  FPosition := tpActiveCenterBottom;
  FCustomX := 100;
  FCustomY := 100;
  FMargin := STTOAST_DEFAULT_MARGIN;
  FSpacing := STTOAST_DEFAULT_SPACING;
  FMaxCount := STTOAST_DEFAULT_MAXCOUNT;
  FOpacity := STTOAST_DEFAULT_ALPHA;
  FBorderRadius := STTOAST_DEFAULT_RADIUS;
  FWidth := STTOAST_DEFAULT_WIDTH;
  FMinWidth := STTOAST_DEFAULT_MINWIDTH;
  FMinHeight := STTOAST_DEFAULT_HEIGHT;
  FShowIcon := False;
  FShowCloseHint := False;
  FClickToClose := False;
  FPauseOnHover := False;
  FStayOnTop := False;
  FAllowDuplicate := True;
  FSoundEnabled := False;
  FPaused := False;
  FShowProgress := False;
  FShowCloseButton := False;
  FUseCustomBackground := False;
  FTextColor := clWhite;
  FInfoColor := RGB(45, 118, 210);
  FSuccessColor := RGB(34, 158, 96);
  FWarningColor := RGB(224, 146, 24);
  FErrorColor := RGB(214, 62, 62);
  FBackgroundColor := clBlue;
  FProgressColor := clWhite;
  FCloseHintText := StToastCloseHint;
  FFont := TFont.Create;
  FFont.Name := 'Tahoma';
  FFont.Size := 11;
  FFont.Style := [fsBold];
  FFont.Color := clWhite;   { keep Canvas.Font.Color in sync with TextColor }
end;

destructor TStToast.Destroy;
var
  I: Integer;
  Form: TStToastForm;
begin
  if Assigned(FAll) then
  begin
    for I := FAll.Count - 1 downto 0 do
    begin
      Form := TStToastForm(FAll[I]);
      Form.Detach;
      Form.Free;
    end;
    FreeAndNil(FAll);
  end;
  FreeAndNil(FItems);
  FreeAndNil(FFont);
  inherited Destroy;
end;

procedure TStToast.SetFont(const Value: TFont);
begin
  if Value <> nil then
    FFont.Assign(Value);
end;

procedure TStToast.SetPaused(Value: Boolean);
var
  I: Integer;
begin
  if FPaused <> Value then
  begin
    FPaused := Value;
    if Assigned(FItems) then
      for I := 0 to FItems.Count - 1 do
        TStToastForm(FItems[I]).SetPaused(Value);
  end;
end;

function TStToast.GetCount: Integer;
begin
  if Assigned(FItems) then
    Result := FItems.Count
  else
    Result := 0;
end;

function TStToast.MakeStyle: TStToastStyle;
begin
  Result.Duration := FDuration;
  Result.FadeDuration := FFadeDuration;
  Result.Animation := FAnimation;
  Result.Position := FPosition;
  Result.Margin := FMargin;
  Result.Spacing := FSpacing;
  Result.MaxCount := FMaxCount;
  Result.Opacity := FOpacity;
  Result.BorderRadius := FBorderRadius;
  Result.Width := FWidth;
  Result.MinWidth := FMinWidth;
  Result.MinHeight := FMinHeight;
  Result.ShowIcon := FShowIcon;
  Result.ShowCloseHint := FShowCloseHint;
  Result.ClickToClose := FClickToClose;
  Result.PauseOnHover := FPauseOnHover;
  Result.StayOnTop := FStayOnTop;
  Result.AllowDuplicate := FAllowDuplicate;
  Result.SoundEnabled := FSoundEnabled;
  Result.Paused := FPaused;
  Result.ShowProgress := FShowProgress;
  Result.ShowCloseButton := FShowCloseButton;
  Result.UseCustomBackground := FUseCustomBackground;
  Result.CustomX := FCustomX;
  Result.CustomY := FCustomY;
  Result.Font := FFont;
  Result.TextColor := FTextColor;
  Result.InfoColor := FInfoColor;
  Result.SuccessColor := FSuccessColor;
  Result.WarningColor := FWarningColor;
  Result.ErrorColor := FErrorColor;
  Result.BackgroundColor := FBackgroundColor;
  Result.ProgressColor := FProgressColor;
  Result.CloseHintText := FCloseHintText;
end;

function TStToast.MakeData(const ATitle, AMsg: string; AKind: TStToastKind;
  ADuration: Integer): TStToastData;
begin
  Result.Id := FNextId;
  Inc(FNextId);
  Result.Title := ATitle;
  Result.Text := AMsg;
  Result.Kind := AKind;
  if ADuration < 0 then ADuration := FDuration;
  Result.Duration := ADuration;
  Result.IsPersistent := (ADuration = 0);
end;

function TStToast.IndexOfId(AId: Integer): Integer;
var
  I: Integer;
begin
  Result := -1;
  if not Assigned(FItems) then Exit;
  for I := 0 to FItems.Count - 1 do
    if TStToastForm(FItems[I]).ToastId = AId then
    begin
      Result := I;
      Exit;
    end;
end;

function TStToast.IsActive(AToastId: Integer): Boolean;
begin
  Result := IndexOfId(AToastId) >= 0;
end;

function TStToast.ToastBounds(AToastId: Integer): TRect;
var
  Idx: Integer;
  Form: TStToastForm;
begin
  Result := Rect(0, 0, 0, 0);
  Idx := IndexOfId(AToastId);
  if Idx < 0 then Exit;
  Form := TStToastForm(FItems[Idx]);
  Result := Rect(Form.TargetX, Form.TargetY,
    Form.TargetX + Form.Width, Form.TargetY + Form.Height);
end;

procedure TStToast.ToastAction(Sender: TObject; AToastId: Integer;
  AAction: TStToastAction; AButton: TMouseButton);
var
  Idx: Integer;
begin
  Idx := IndexOfId(AToastId);
  case AAction of
    tsaClick:
      if Assigned(FOnToastClick) then
        FOnToastClick(Self, AToastId, AButton);
    tsaUserClose, tsaTimeout:
      ; { Fade-out is in progress; notification fires on tsaFinished }
    tsaFinished:
      begin
        if Idx >= 0 then
        begin
          FItems.Delete(Idx);
          if Assigned(FOnToastClose) then
            FOnToastClose(Self, AToastId);
          DoLayout;
        end;
        if Sender is TStToastForm then
        begin
          Idx := FAll.IndexOf(Sender);
          if Idx >= 0 then FAll.Delete(Idx);
        end;
      end;
  end;
end;

procedure TStToast.DoLayout;
var
  WorkArea, RefRect: TRect;
  RefForm: TCustomForm;
  I, N, Cursor, StepY, TotalH, BaseY: Integer;
  Form: TStToastForm;
  DirUp: Boolean;

  { Horizontal position for a card of the given actual width. Cards adapt
    their width to their content, so each card is aligned individually. }
  function AreaX(AFormWidth: Integer): Integer;
  begin
    case FPosition of
      tpActiveCenterBottom:
        Result := RefRect.Left +
          ((RefRect.Right - RefRect.Left) - AFormWidth) div 2;
      tpTopLeft, tpBottomLeft:
        Result := WorkArea.Left + FMargin;
      tpTopCenter, tpBottomCenter, tpScreenCenter:
        Result := WorkArea.Left +
          ((WorkArea.Right - WorkArea.Left) - AFormWidth) div 2;
      tpTopRight, tpBottomRight:
        Result := WorkArea.Right - FMargin - AFormWidth;
      tpCustom:
        Result := FCustomX;
    else
      Result := WorkArea.Left + FMargin;
    end;
  end;

begin
  N := FItems.Count;
  if N = 0 then Exit;
  WorkArea := Screen.WorkAreaRect;

  RefForm := Screen.ActiveCustomForm;
  if (RefForm = nil) or (RefForm.ClassType = TStToastForm) then
    RefForm := Application.MainForm;
  if RefForm <> nil then
    RefRect := RefForm.BoundsRect
  else
    RefRect := WorkArea;

  DirUp := FPosition in [tpBottomLeft, tpBottomCenter, tpBottomRight];
  StepY := FSpacing;
  if StepY < 0 then StepY := 0;

  case FPosition of
    tpTopLeft, tpTopCenter, tpTopRight:
      BaseY := WorkArea.Top + FMargin;
    tpBottomLeft, tpBottomCenter, tpBottomRight:
      BaseY := WorkArea.Bottom - FMargin;
    tpActiveCenterBottom:
      BaseY := RefRect.Top + ((RefRect.Bottom - RefRect.Top) * 2 div 3) -
        (FMinHeight div 2);
    tpCustom:
      BaseY := FCustomY;
  else
    BaseY := 0;
  end;

  if FPosition = tpScreenCenter then
  begin
    { center the stack using the real card heights }
    TotalH := 0;
    for I := 0 to N - 1 do
    begin
      Form := TStToastForm(FItems[I]);
      if not Form.FixedPos then
      begin
        if TotalH > 0 then Inc(TotalH, StepY);
        Inc(TotalH, Form.Height);
      end;
    end;
    Cursor := WorkArea.Top +
      ((WorkArea.Bottom - WorkArea.Top) - TotalH) div 2;
    for I := 0 to N - 1 do
    begin
      Form := TStToastForm(FItems[I]);
      if not Form.FixedPos then
      begin
        Form.SetTargetPos(AreaX(Form.Width), Cursor);
        Inc(Cursor, Form.Height + StepY);
      end;
    end;
    Exit;
  end;

  if DirUp then
  begin
    Cursor := BaseY;
    for I := N - 1 downto 0 do
    begin
      Form := TStToastForm(FItems[I]);
      if not Form.FixedPos then
      begin
        Cursor := Cursor - Form.Height;
        Form.SetTargetPos(AreaX(Form.Width), Cursor);
        Cursor := Cursor - StepY;
      end;
    end;
  end
  else
  begin
    Cursor := BaseY;
    for I := 0 to N - 1 do
    begin
      Form := TStToastForm(FItems[I]);
      if not Form.FixedPos then
      begin
        Form.SetTargetPos(AreaX(Form.Width), Cursor);
        Cursor := Cursor + Form.Height + StepY;
      end;
    end;
  end;
end;

function TStToast.AddToast(const AData: TStToastData; AFixedPos: Boolean;
  AFixedX, AFixedY: Integer): Integer;
var
  Style: TStToastStyle;
  Form, OldForm: TStToastForm;
  I, OldId: Integer;
  AllowMouse: Boolean;
begin
  Result := 0;
  if Trim(AData.Text) = '' then Exit;
  if not Assigned(FItems) then Exit;

  { AllowDuplicate = False: refresh an existing identical toast instead of stacking. }
  if not FAllowDuplicate then
  begin
    for I := FItems.Count - 1 downto 0 do
    begin
      OldForm := TStToastForm(FItems[I]);
      if (OldForm.ToastKind = AData.Kind) and
         (OldForm.ToastTitle = StringReplace(AData.Title, '|', ' ', [rfReplaceAll])) and
         (OldForm.ToastText = StringReplace(AData.Text, '|', STTOAST_LINEBREAK, [rfReplaceAll])) then
      begin
        OldForm.ResetHold;
        Result := OldForm.ToastId;
        Exit;
      end;
    end;
  end;

  { Enforce MaxCount by gently dismissing the oldest toast. }
  if (FMaxCount > 0) and (FItems.Count >= FMaxCount) then
  begin
    OldForm := TStToastForm(FItems[0]);
    OldId := OldForm.ToastId;
    FItems.Delete(0);
    OldForm.BeginClosing;
    if Assigned(FOnToastClose) then
      FOnToastClose(Self, OldId);
  end;

  Style := MakeStyle;
  AllowMouse := Style.ClickToClose or Style.PauseOnHover or
    Style.ShowCloseButton or AData.IsPersistent or Assigned(FOnToastClick);

  Form := TStToastForm.Create(nil);
  try
    Form.Configure(AData, Style, AllowMouse, ToastAction);
    if AFixedPos then
      Form.SetFixedPos(AFixedX, AFixedY);
    FItems.Add(Form);
    FAll.Add(Form);
    DoLayout;
    if AFixedPos then
      Form.ShowAtPos(AFixedX, AFixedY)
    else
      Form.ShowAtPos(Form.TargetX, Form.TargetY);
    Result := AData.Id;
    if Assigned(FOnToastShow) then
      FOnToastShow(Self, AData.Id);
  except
    I := IndexOfId(AData.Id);
    if I >= 0 then FItems.Delete(I);
    I := FAll.IndexOf(Form);
    if I >= 0 then FAll.Delete(I);
    Form.Free;
    raise;
  end;
end;

function TStToast.Show(const AMsg: string): Integer;
begin
  Result := ShowEx(AMsg, FKind, -1);
end;

function TStToast.ShowEx(const AMsg: string; AKind: TStToastKind;
  ADuration: Integer): Integer;
begin
  Result := AddToast(MakeData('', AMsg, AKind, ADuration));
end;

function TStToast.ShowWithTitle(const ATitle, AMsg: string;
  AKind: TStToastKind; ADuration: Integer): Integer;
begin
  Result := AddToast(MakeData(ATitle, AMsg, AKind, ADuration));
end;

function TStToast.ShowAt(const AMsg: string; const APos: TPoint;
  AKind: TStToastKind; ADuration: Integer): Integer;
begin
  Result := AddToast(MakeData('', AMsg, AKind, ADuration), True, APos.X, APos.Y);
end;

function TStToast.ShowAt(const ATitle, AMsg: string; const APos: TPoint;
  AKind: TStToastKind; ADuration: Integer): Integer;
begin
  Result := AddToast(MakeData(ATitle, AMsg, AKind, ADuration), True,
    APos.X, APos.Y);
end;

function TStToast.Info(const AMsg: string; ADuration: Integer): Integer;
begin
  Result := ShowEx(AMsg, tkInfo, ADuration);
end;

function TStToast.Success(const AMsg: string; ADuration: Integer): Integer;
begin
  Result := ShowEx(AMsg, tkSuccess, ADuration);
end;

function TStToast.Warning(const AMsg: string; ADuration: Integer): Integer;
begin
  Result := ShowEx(AMsg, tkWarning, ADuration);
end;

function TStToast.Error(const AMsg: string; ADuration: Integer): Integer;
begin
  Result := ShowEx(AMsg, tkError, ADuration);
end;

function TStToast.Info(const ATitle, AMsg: string;
  ADuration: Integer): Integer;
begin
  Result := ShowWithTitle(ATitle, AMsg, tkInfo, ADuration);
end;

function TStToast.Success(const ATitle, AMsg: string;
  ADuration: Integer): Integer;
begin
  Result := ShowWithTitle(ATitle, AMsg, tkSuccess, ADuration);
end;

function TStToast.Warning(const ATitle, AMsg: string;
  ADuration: Integer): Integer;
begin
  Result := ShowWithTitle(ATitle, AMsg, tkWarning, ADuration);
end;

function TStToast.Error(const ATitle, AMsg: string;
  ADuration: Integer): Integer;
begin
  Result := ShowWithTitle(ATitle, AMsg, tkError, ADuration);
end;

function TStToast.Persistent(const AMsg: string;
  AKind: TStToastKind): Integer;
begin
  Result := ShowEx(AMsg, AKind, 0);
end;

function TStToast.Persistent(const ATitle, AMsg: string;
  AKind: TStToastKind): Integer;
begin
  Result := ShowWithTitle(ATitle, AMsg, AKind, 0);
end;

procedure TStToast.Close(AToastId: Integer);
var
  Idx: Integer;
begin
  Idx := IndexOfId(AToastId);
  if Idx >= 0 then
  begin
    TStToastForm(FItems[Idx]).BeginClosing;
    FItems.Delete(Idx);
    if Assigned(FOnToastClose) then
      FOnToastClose(Self, AToastId);
    DoLayout;
  end;
end;

procedure TStToast.CloseAll;
var
  I, Id: Integer;
  Form: TStToastForm;
begin
  if not Assigned(FItems) then Exit;
  for I := FItems.Count - 1 downto 0 do
  begin
    Form := TStToastForm(FItems[I]);
    Id := Form.ToastId;
    Form.BeginClosing;
    FItems.Delete(I);
    if Assigned(FOnToastClose) then
      FOnToastClose(Self, Id);
  end;
end;

function ToastManager: TStToast;
begin
  if StToast = nil then
    StToast := TStToast.Create(nil);
  Result := StToast;
end;

procedure ToastShow(const AMsg: string; AKind: TStToastKind;
  ADurationMS: Integer);
begin
  ToastManager.ShowEx(AMsg, AKind, ADurationMS);
end;

function ToastShowTitle(const ATitle, AMsg: string;
  AKind: TStToastKind; ADurationMS: Integer): Integer;
begin
  Result := ToastManager.ShowWithTitle(ATitle, AMsg, AKind, ADurationMS);
end;

procedure ToastInfo(const AMsg: string; ADurationMS: Integer);
begin
  ToastManager.ShowEx(AMsg, tkInfo, ADurationMS);
end;

procedure ToastSuccess(const AMsg: string; ADurationMS: Integer);
begin
  ToastManager.ShowEx(AMsg, tkSuccess, ADurationMS);
end;

procedure ToastWarning(const AMsg: string; ADurationMS: Integer);
begin
  ToastManager.ShowEx(AMsg, tkWarning, ADurationMS);
end;

procedure ToastError(const AMsg: string; ADurationMS: Integer);
begin
  ToastManager.ShowEx(AMsg, tkError, ADurationMS);
end;

function ToastInfoTitle(const ATitle, AMsg: string;
  ADurationMS: Integer): Integer;
begin
  Result := ToastManager.ShowWithTitle(ATitle, AMsg, tkInfo, ADurationMS);
end;

function ToastSuccessTitle(const ATitle, AMsg: string;
  ADurationMS: Integer): Integer;
begin
  Result := ToastManager.ShowWithTitle(ATitle, AMsg, tkSuccess, ADurationMS);
end;

function ToastWarningTitle(const ATitle, AMsg: string;
  ADurationMS: Integer): Integer;
begin
  Result := ToastManager.ShowWithTitle(ATitle, AMsg, tkWarning, ADurationMS);
end;

function ToastErrorTitle(const ATitle, AMsg: string;
  ADurationMS: Integer): Integer;
begin
  Result := ToastManager.ShowWithTitle(ATitle, AMsg, tkError, ADurationMS);
end;

procedure ToastPersistent(const AMsg: string; AKind: TStToastKind);
begin
  ToastManager.Persistent(AMsg, AKind);
end;

procedure ToastClose(AToastId: Integer);
begin
  if StToast <> nil then
    StToast.Close(AToastId);
end;

procedure ToastClear;
begin
  if StToast <> nil then
    StToast.CloseAll;
end;

initialization
  { Do not create the singleton here. When this unit is inside the runtime
    package and the IDE loads it at design time, unit initialization runs
    inside the IDE process; creating a VCL object (TFont inside TStToast)
    there crashes the IDE with an access violation. ToastManager creates the
    instance lazily on first use instead. }

finalization
  FreeAndNil(StToast);

end.
