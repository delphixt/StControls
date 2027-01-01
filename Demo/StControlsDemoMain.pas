unit StControlsDemoMain;

{ StControlsDemoMain.pas
  Interactive demo for the StControls package: TStDateEdit, TStWeekEdit,
  TStTimeEdit, TInlineEdit and TStToast. Every published property, public
  method and event of the five components is demonstrated in the UI.

  The form is built entirely in code (no DFM), so the same source compiles on
  Delphi 7, Delphi 2007, Delphi 10.3 and Delphi 13. All UI strings live in
  StControlsDemoText.pas as ASCII-only literals. }

interface

{$IF RTLVersion >= 23.0}
uses
  Winapi.Windows, Winapi.Messages,
  System.SysUtils, System.Classes, System.Types, System.UITypes,
  Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Menus, Vcl.Clipbrd,
  StConsts, StDateEdit, StWeekEdit, StTimeEdit, InlineEdit_vcl,
  StToastManager, StControlsDemoText;
{$ELSE}
uses
  Windows, Messages,
  SysUtils, Classes, Types,
  Controls, Forms, Graphics, Dialogs, StdCtrls,
  ExtCtrls, ComCtrls, Menus, Clipbrd,
  StConsts, StDateEdit, StWeekEdit, StTimeEdit, InlineEdit_vcl,
  StToastManager, StControlsDemoText;
{$IFEND}

const
  TOAST_INT_DURATION  = 1;
  TOAST_INT_FADE      = 2;
  TOAST_INT_CUSTOMX   = 3;
  TOAST_INT_CUSTOMY   = 4;
  TOAST_INT_MARGIN    = 5;
  TOAST_INT_SPACING   = 6;
  TOAST_INT_MAXCOUNT  = 7;
  TOAST_INT_OPACITY   = 8;
  TOAST_INT_RADIUS    = 9;
  TOAST_INT_WIDTH     = 10;
  TOAST_INT_MINWIDTH  = 11;
  TOAST_INT_MINHEIGHT = 12;
  TOAST_INT_MAX       = 12;

  TOAST_CHK_ALLOWDUP      = 0;
  TOAST_CHK_SOUND         = 1;
  TOAST_CHK_PAUSED        = 2;
  TOAST_CHK_PAUSEHOVER    = 3;
  TOAST_CHK_CLICKCLOSE    = 4;
  TOAST_CHK_STAYONTOP     = 5;
  TOAST_CHK_SHOWICON      = 6;
  TOAST_CHK_SHOWPROGRESS  = 7;
  TOAST_CHK_SHOWCLOSEBTN  = 8;
  TOAST_CHK_SHOWCLOSEHINT = 9;
  TOAST_CHK_USECUSTOMBG   = 10;
  TOAST_CHK_MAX           = 10;

  CONTENT_W = 820;

type
  TStControlsDemoForm = class(TForm)
  private
    FSilentMode: Boolean;
    FPage: TPageControl;
    FDateTab: TTabSheet;
    FLog: TMemo;
    FUiTimer: TTimer;

    FDate: TStDateEdit;
    FWeek: TStWeekEdit;
    FTime: TStTimeEdit;
    FInline: TInlineEdit;
    FToast: TStToast;

    FDateStatus, FWeekStatus, FTimeStatus, FInlineStatus, FToastStatus: TLabel;
    FDateValueEdit, FWeekValueEdit, FTimeValueEdit, FInlineTextEdit: TEdit;
    FInlineAlignCombo: TComboBox;

    FToastPage: TPageControl;
    FToastKindCombo, FToastAnimationCombo, FToastPositionCombo: TComboBox;
    FToastIntEdits: array[1..TOAST_INT_MAX] of TEdit;
    FToastChecks: array[0..TOAST_CHK_MAX] of TCheckBox;
    FToastCloseHintEdit: TEdit;
    FLastToastId: Integer;
    FLastGlobalToastId: Integer;
    FFontStep: Integer;

    { UI construction helpers }
    procedure BuildUI;
    procedure BuildDateTab;
    procedure BuildWeekTab;
    procedure BuildTimeTab;
    procedure BuildInlineTab;
    procedure BuildToastTab;
    procedure BuildToastPropsPage(APage: TTabSheet);
    procedure BuildToastMethodsPage(APage: TTabSheet);
    procedure BuildToastGlobalPage(APage: TTabSheet);

    function NewTab(const ACaption: string): TTabSheet;
    function NewScroll(ATab: TTabSheet): TScrollBox;
    function NewLabel(AParent: TWinControl; AX, AY, AWidth, AHeight: Integer;
      const ACaption: string): TLabel;
    function BuildPreview(ATab: TTabSheet; const ATitle, AHint, ANote: string;
      var AStatus: TLabel): TPanel;
    function AddSection(AParent: TWinControl; var AY: Integer;
      const ACaption: string): TLabel;
    function AddCheckRow(AParent: TWinControl; var AY: Integer;
      const ACaption: string; AChecked: Boolean;
      AOnClick: TNotifyEvent): TCheckBox;
    function AddEditRow(AParent: TWinControl; var AY: Integer;
      const ACaption, AValue, AButtonCaption: string;
      AOnClick: TNotifyEvent): TEdit;
    function AddIntRow(AParent: TWinControl; var AY: Integer;
      const ACaption: string; AValue, ATag: Integer): TEdit;
    function AddComboRow(AParent: TWinControl; var AY: Integer;
      const ACaption: string; const AItems: array of string;
      AItemIndex: Integer; AOnChange: TNotifyEvent): TComboBox;
    function AddButtonEx(AParent: TWinControl; AX, AY, AWidth, AHeight: Integer;
      const ACaption: string; AOnClick: TNotifyEvent; ATag: Integer): TButton;
    procedure AddButtonGrid(AParent: TWinControl; var AY: Integer;
      const ACaptions: array of string; const AHandlers: array of TNotifyEvent;
      ACols: Integer);
    procedure AddNoteRow(AParent: TWinControl; var AY: Integer;
      const ACaption: string);

    { Status and logging }
    procedure LogEvent(const AMsg: string);
    procedure UpdateAllStatus;
    function DateStatusText: string;
    function WeekStatusText: string;
    function TimeStatusText: string;
    function InlineStatusText: string;
    function ToastStatusText: string;

    { Toast helpers }
    procedure SetupToast;
    procedure SetToastDefaults;
    procedure SyncToastControls;
    function ToastIntPropName(ATag: Integer): string;
    function GetToastIntProp(ATag: Integer): Integer;
    function SetToastIntProp(ATag, AValue: Integer;
      var AApplied: Integer): Boolean;
    procedure ApplyToastIntEdit(AEdit: TEdit);
    procedure ToastIntEditExit(Sender: TObject);
    procedure ToastIntEditKeyPress(Sender: TObject; var Key: Char);

    { Common handlers }
    procedure LogClearClick(Sender: TObject);
    procedure UiTimerTick(Sender: TObject);
    procedure CommonClick(Sender: TObject);
    procedure CommonDblClick(Sender: TObject);
    procedure CommonEnter(Sender: TObject);
    procedure CommonExit(Sender: TObject);
{$IF RTLVersion >= 18.0}
    procedure CommonMouseEnter(Sender: TObject);
    procedure CommonMouseLeave(Sender: TObject);
{$IFEND}

    { Date handlers }
    procedure DateChange(Sender: TObject);
    procedure DateMenuPopup(Sender: TObject; Menu: TPopupMenu;
      X, Y: Integer; var Handled: Boolean);
    procedure DateReadOnlyClick(Sender: TObject);
    procedure DateShowClearClick(Sender: TObject);
    procedure DateShowClearAllClick(Sender: TObject);
    procedure DateValueApplyClick(Sender: TObject);
    procedure DateSetValueLeapClick(Sender: TObject);
    procedure DateSetValueInvalidClick(Sender: TObject);
    procedure DateSetValueDigitsClick(Sender: TObject);
    procedure DateAsDateSetClick(Sender: TObject);
    procedure DateAsDateZeroClick(Sender: TObject);
    procedure DateSetTodayClick(Sender: TObject);
    procedure DateClearClick(Sender: TObject);
    procedure DateStepPlusClick(Sender: TObject);
    procedure DateStepMinusClick(Sender: TObject);
    procedure DateDayMenuCountClick(Sender: TObject);
    procedure DateYearItemsToggle(Sender: TObject);
    procedure DateMonthItemsToggle(Sender: TObject);
    procedure DateDayItemsToggle(Sender: TObject);
    procedure DateRunTestsClick(Sender: TObject);

    { Week handlers }
    procedure WeekChange(Sender: TObject);
    procedure WeekMenuPopup(Sender: TObject; Menu: TPopupMenu;
      X, Y: Integer; var Handled: Boolean);
    procedure WeekReadOnlyClick(Sender: TObject);
    procedure WeekShowClearClick(Sender: TObject);
    procedure WeekValueApplyClick(Sender: TObject);
    procedure WeekSetMondayClick(Sender: TObject);
    procedure WeekSetSundayClick(Sender: TObject);
    procedure WeekDayOfWeek6Click(Sender: TObject);
    procedure WeekDayOfWeek0Click(Sender: TObject);
    procedure WeekItemsToggle(Sender: TObject);
    procedure WeekClearClick(Sender: TObject);
    procedure WeekParseClick(Sender: TObject);
    procedure WeekRunTestsClick(Sender: TObject);

    { Time handlers }
    procedure TimeChange(Sender: TObject);
    procedure TimeMenuPopup(Sender: TObject; Menu: TPopupMenu;
      X, Y: Integer; var Handled: Boolean);
    procedure TimeReadOnlyClick(Sender: TObject);
    procedure TimeShowClearClick(Sender: TObject);
    procedure TimeShowClearAllClick(Sender: TObject);
    procedure TimeValueApplyClick(Sender: TObject);
    procedure TimeQuick1Click(Sender: TObject);
    procedure TimeQuick2Click(Sender: TObject);
    procedure TimeHourItemsToggle(Sender: TObject);
    procedure TimeMinuteItemsToggle(Sender: TObject);
    procedure TimeSecondItemsToggle(Sender: TObject);
    procedure TimeMsItemsToggle(Sender: TObject);
    procedure TimeSetTimeClick(Sender: TObject);
    procedure TimeSetNowClick(Sender: TObject);
    procedure TimeClearClick(Sender: TObject);
    procedure TimeStepPlusClick(Sender: TObject);
    procedure TimeStepMinusClick(Sender: TObject);
    procedure TimeAsMsClick(Sender: TObject);
    procedure TimeAsTimeClick(Sender: TObject);
    procedure TimeAsTimeZeroClick(Sender: TObject);
    procedure TimeRunTestsClick(Sender: TObject);

    { InlineEdit handlers }
    procedure InlineChange(Sender: TObject);
    procedure InlineCommit(Sender: TObject; const NewText: string);
    procedure InlineMenuItemClick(Sender: TObject; Index: Integer;
      var Handled: Boolean);
    procedure InlineReadOnlyClick(Sender: TObject);
    procedure InlineShowMenuClick(Sender: TObject);
    procedure InlineAlignmentChange(Sender: TObject);
    procedure InlineTextApplyClick(Sender: TObject);
    procedure InlineTextNameClick(Sender: TObject);
    procedure InlineFollowNameClick(Sender: TObject);
    procedure InlineCycleColorClick(Sender: TObject);
    procedure InlineBeginClick(Sender: TObject);
    procedure InlineCancelClick(Sender: TObject);
    procedure InlineCommitClick(Sender: TObject);
    procedure InlineInsertDateClick(Sender: TObject);
    procedure InlineInsertTimeClick(Sender: TObject);
    procedure InlineSelectAllClick(Sender: TObject);
    procedure InlineCopyClick(Sender: TObject);
    procedure InlineClearClick(Sender: TObject);
    procedure InlineToggleCustomClick(Sender: TObject);
    procedure InlinePopupMenuClick(Sender: TObject);
    procedure InlineTestClickClick(Sender: TObject);
    procedure InlineTestPaintClick(Sender: TObject);
    procedure InlineTestRightClick(Sender: TObject);

    { Toast handlers }
    procedure ToastShowEvent(Sender: TObject; AToastId: Integer);
    procedure ToastClickEvent(Sender: TObject; AToastId: Integer;
      AButton: TMouseButton);
    procedure ToastCloseEvent(Sender: TObject; AToastId: Integer);
    procedure ToastKindChange(Sender: TObject);
    procedure ToastAnimationChange(Sender: TObject);
    procedure ToastPositionChange(Sender: TObject);
    procedure ToastAllowDuplicateClick(Sender: TObject);
    procedure ToastSoundClick(Sender: TObject);
    procedure ToastPausedClick(Sender: TObject);
    procedure ToastPauseHoverClick(Sender: TObject);
    procedure ToastClickToCloseClick(Sender: TObject);
    procedure ToastStayOnTopClick(Sender: TObject);
    procedure ToastShowIconClick(Sender: TObject);
    procedure ToastShowProgressClick(Sender: TObject);
    procedure ToastShowCloseButtonClick(Sender: TObject);
    procedure ToastShowCloseHintClick(Sender: TObject);
    procedure ToastUseCustomBackgroundClick(Sender: TObject);
    procedure ToastCloseHintApplyClick(Sender: TObject);
    procedure ToastCycleColorClick(Sender: TObject);
    procedure ToastFontClick(Sender: TObject);
    procedure ToastResetDefaultsClick(Sender: TObject);
    procedure ToastShowClick(Sender: TObject);
    procedure ToastShowExClick(Sender: TObject);
    procedure ToastShowWithTitleClick(Sender: TObject);
    procedure ToastShowAtClick1(Sender: TObject);
    procedure ToastShowAtClick2(Sender: TObject);
    procedure ToastInfoClick(Sender: TObject);
    procedure ToastInfoTitleClick(Sender: TObject);
    procedure ToastSuccessClick(Sender: TObject);
    procedure ToastSuccessTitleClick(Sender: TObject);
    procedure ToastWarningClick(Sender: TObject);
    procedure ToastWarningTitleClick(Sender: TObject);
    procedure ToastErrorClick(Sender: TObject);
    procedure ToastErrorTitleClick(Sender: TObject);
    procedure ToastPersistentClick(Sender: TObject);
    procedure ToastPersistentTitleClick(Sender: TObject);
    procedure ToastCloseClick(Sender: TObject);
    procedure ToastCloseAllClick(Sender: TObject);
    procedure ToastIsActiveClick(Sender: TObject);
    procedure ToastBoundsClick(Sender: TObject);
    procedure ToastCountClick(Sender: TObject);
    procedure ToastConfigSingletonClick(Sender: TObject);
    procedure ToastShowGlobalClick(Sender: TObject);
    procedure ToastShowTitleGlobalClick(Sender: TObject);
    procedure ToastInfoGlobalClick(Sender: TObject);
    procedure ToastSuccessGlobalClick(Sender: TObject);
    procedure ToastWarningGlobalClick(Sender: TObject);
    procedure ToastErrorGlobalClick(Sender: TObject);
    procedure ToastInfoTitleGlobalClick(Sender: TObject);
    procedure ToastSuccessTitleGlobalClick(Sender: TObject);
    procedure ToastWarningTitleGlobalClick(Sender: TObject);
    procedure ToastErrorTitleGlobalClick(Sender: TObject);
    procedure ToastPersistentGlobalClick(Sender: TObject);
    procedure ToastCloseGlobalClick(Sender: TObject);
    procedure ToastClearGlobalClick(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function RunSelfTest(const AReportFile: string): Boolean;
  end;

implementation

const
  ToastKindItems: array[0..4] of string =
    ('tkNone', 'tkInfo', 'tkSuccess', 'tkWarning', 'tkError');
  ToastAnimItems: array[0..5] of string =
    ('taNone', 'taFade', 'taSlideUp', 'taSlideDown', 'taSlideLeft', 'taSlideRight');
  ToastPosItems: array[0..8] of string =
    ('tpActiveCenterBottom', 'tpTopLeft', 'tpTopCenter', 'tpTopRight',
     'tpBottomLeft', 'tpBottomCenter', 'tpBottomRight', 'tpScreenCenter',
     'tpCustom');
  AlignItems: array[0..2] of string =
    ('taLeftJustify', 'taCenter', 'taRightJustify');
  ToastColorNames: array[0..6] of string =
    ('ProgressColor', 'TextColor', 'InfoColor', 'SuccessColor',
     'WarningColor', 'ErrorColor', 'BackgroundColor');

  DemoEditPalette: array[0..6] of TColor =
    (clWindow, clYellow, clWhite, clAqua, clSilver, clLime, clFuchsia);
  DemoBorderPalette: array[0..7] of TColor =
    (clHighlight, clRed, clGreen, clBlue, clPurple, clMaroon, clTeal, clBlack);
  DemoTextPalette: array[0..7] of TColor =
    (clWhite, clYellow, clLime, clAqua, clSilver, clFuchsia, clRed, clBlue);
  DemoProgressPalette: array[0..6] of TColor =
    (clWhite, clYellow, clRed, clLime, clAqua, clFuchsia, clSilver);
  DemoBackgroundPalette: array[0..10] of TColor =
    (clBlue, clGreen, clRed, clYellow, clAqua, clFuchsia, clPurple,
     clTeal, clNavy, clOlive, clSilver);

function BoolText(B: Boolean): string;
begin
  if B then Result := 'True' else Result := 'False';
end;

function CharText(C: Char): string;
begin
  Result := C;
end;

function ClampInt(V, Lo, Hi: Integer): Integer;
begin
  if V < Lo then Result := Lo
  else if V > Hi then Result := Hi
  else Result := V;
end;

function TryParseInt(const S: string; var V: Integer): Boolean;
begin
  Result := True;
  try
    V := StrToInt(Trim(S));
  except
    Result := False;
  end;
end;

function ColorHex(AColor: TColor): string;
begin
  Result := '$' + LowerCase(IntToHex(ColorToRGB(AColor), 6));
end;

function AlignmentText(A: TAlignment): string;
begin
  case A of
    taCenter: Result := 'taCenter';
    taRightJustify: Result := 'taRightJustify';
  else
    Result := 'taLeftJustify';
  end;
end;

function AlignmentIndex(A: TAlignment): Integer;
begin
  case A of
    taCenter: Result := 1;
    taRightJustify: Result := 2;
  else
    Result := 0;
  end;
end;

function NextColor(Current: TColor; const Palette: array of TColor): TColor;
var
  I, N: Integer;
begin
  N := Length(Palette);
  if N = 0 then
  begin
    Result := Current;
    Exit;
  end;
  Result := Palette[0];
  for I := 0 to N - 1 do
    if Palette[I] = Current then
    begin
      Result := Palette[(I + 1) mod N];
      Exit;
    end;
end;

procedure SetLabelCaption(ALabel: TLabel; const S: string);
begin
  if (ALabel <> nil) and (ALabel.Caption <> S) then
    ALabel.Caption := S;
end;

{ ---------------------------------------------------------------------------
  Construction
  --------------------------------------------------------------------------- }

constructor TStControlsDemoForm.Create(AOwner: TComponent);
begin
  inherited CreateNew(AOwner);
  FSilentMode := SameText(ParamStr(1), '--selftest');
  Caption := SDemoAppTitle;
  ClientWidth := 1340;
  ClientHeight := 900;
  Constraints.MinWidth := 1180;
  Constraints.MinHeight := 720;
  Position := poScreenCenter;
  Font.Name := 'Microsoft YaHei UI';
  Font.Size := 9;
  Color := clBtnFace;

  FLastToastId := 0;
  FLastGlobalToastId := 0;
  FFontStep := 0;

  SetupToast;
  BuildUI;

  FUiTimer := TTimer.Create(Self);
  FUiTimer.Interval := 250;
  FUiTimer.OnTimer := UiTimerTick;
  FUiTimer.Enabled := not FSilentMode;

  UpdateAllStatus;
  if not FSilentMode then
    LogEvent(SDemoLogReady);
end;

destructor TStControlsDemoForm.Destroy;
begin
  if FUiTimer <> nil then
    FUiTimer.Enabled := False;
  inherited Destroy;
end;

procedure TStControlsDemoForm.SetupToast;
begin
  FToast := TStToast.Create(Self);
  SetToastDefaults;
  { Slightly more visible initial state than the component defaults. }
  FToast.Position := tpBottomRight;
  FToast.Duration := 3000;
  FToast.ShowIcon := True;
  FToast.ShowProgress := True;
  FToast.ShowCloseButton := True;
  FToast.PauseOnHover := True;
  FToast.OnToastShow := ToastShowEvent;
  FToast.OnToastClick := ToastClickEvent;
  FToast.OnToastClose := ToastCloseEvent;
end;

procedure TStControlsDemoForm.SetToastDefaults;
begin
  FToast.Kind := tkInfo;
  FToast.Duration := STTOAST_DEFAULT_DURATION;
  FToast.FadeDuration := STTOAST_DEFAULT_FADE;
  FToast.Animation := taFade;
  FToast.Position := tpActiveCenterBottom;
  FToast.CustomX := 100;
  FToast.CustomY := 100;
  FToast.Margin := STTOAST_DEFAULT_MARGIN;
  FToast.Spacing := STTOAST_DEFAULT_SPACING;
  FToast.MaxCount := STTOAST_DEFAULT_MAXCOUNT;
  FToast.Opacity := STTOAST_DEFAULT_ALPHA;
  FToast.BorderRadius := STTOAST_DEFAULT_RADIUS;
  FToast.Width := STTOAST_DEFAULT_WIDTH;
  FToast.MinWidth := STTOAST_DEFAULT_MINWIDTH;
  FToast.MinHeight := STTOAST_DEFAULT_HEIGHT;
  FToast.ShowIcon := False;
  FToast.ShowCloseHint := False;
  FToast.CloseHintText := StToastCloseHint;
  FToast.ClickToClose := False;
  FToast.PauseOnHover := False;
  FToast.StayOnTop := False;
  FToast.AllowDuplicate := True;
  FToast.SoundEnabled := False;
  FToast.Paused := False;
  FToast.ShowProgress := False;
  FToast.ProgressColor := clWhite;
  FToast.ShowCloseButton := False;
  FToast.UseCustomBackground := False;
  FToast.TextColor := clWhite;
  FToast.InfoColor := RGB(45, 118, 210);
  FToast.SuccessColor := RGB(34, 158, 96);
  FToast.WarningColor := RGB(224, 146, 24);
  FToast.ErrorColor := RGB(214, 62, 62);
  FToast.BackgroundColor := clBlue;
  FToast.Font.Name := 'Tahoma';
  FToast.Font.Size := 11;
  FToast.Font.Style := [fsBold];
  FToast.Font.Color := clWhite;
end;

{ ---------------------------------------------------------------------------
  UI construction helpers
  --------------------------------------------------------------------------- }

procedure TStControlsDemoForm.BuildUI;
var
  Header, LogPanel, LogHead: TPanel;
  L: TLabel;
  Btn: TButton;
begin
  Header := TPanel.Create(Self);
  Header.Parent := Self;
  Header.Align := alTop;
  Header.Height := 60;
  Header.BevelOuter := bvNone;
  Header.ParentBackground := False;
  Header.Color := RGB(31, 78, 121);
  Header.Caption := '';

  L := NewLabel(Header, 18, 8, 900, 26, SDemoAppTitle);
  L.Font.Size := 16;
  L.Font.Style := [fsBold];
  L.Font.Color := clWhite;
  L.Transparent := True;

  L := NewLabel(Header, 18, 36, 1000, 18, SDemoAppSubtitle);
  L.Font.Color := RGB(205, 222, 240);
  L.Transparent := True;

  LogPanel := TPanel.Create(Self);
  LogPanel.Parent := Self;
  LogPanel.Align := alBottom;
  LogPanel.Height := 162;
  LogPanel.BevelOuter := bvNone;
  LogPanel.ParentBackground := False;
  LogPanel.Color := clWhite;
  LogPanel.Caption := '';

  LogHead := TPanel.Create(Self);
  LogHead.Parent := LogPanel;
  LogHead.Align := alTop;
  LogHead.Height := 28;
  LogHead.BevelOuter := bvNone;
  LogHead.ParentBackground := False;
  LogHead.Color := RGB(228, 236, 246);
  LogHead.Caption := '';

  L := NewLabel(LogHead, 12, 5, 700, 18, SDemoLogTitle);
  L.Font.Style := [fsBold];
  L.Font.Color := RGB(31, 78, 121);

  Btn := TButton.Create(Self);
  Btn.Parent := LogHead;
  Btn.Align := alRight;
  Btn.Width := 110;
  Btn.Caption := SDemoLogClear;
  Btn.OnClick := LogClearClick;

  FLog := TMemo.Create(Self);
  FLog.Parent := LogPanel;
  FLog.Align := alClient;
  FLog.ReadOnly := True;
  FLog.ScrollBars := ssBoth;
  FLog.WordWrap := False;
  FLog.BorderStyle := bsNone;
  FLog.Color := clWhite;
  FLog.Font.Name := 'Consolas';
  FLog.Font.Size := 9;

  FPage := TPageControl.Create(Self);
  FPage.Parent := Self;
  FPage.Align := alClient;

  BuildDateTab;
  BuildWeekTab;
  BuildTimeTab;
  BuildInlineTab;
  BuildToastTab;
  FPage.ActivePage := FDateTab;
end;

function TStControlsDemoForm.NewTab(const ACaption: string): TTabSheet;
begin
  Result := TTabSheet.Create(FPage);
  Result.PageControl := FPage;
  Result.Caption := ACaption;
end;

function TStControlsDemoForm.NewScroll(ATab: TTabSheet): TScrollBox;
begin
  Result := TScrollBox.Create(Self);
  Result.Parent := ATab;
  Result.Align := alClient;
end;

function TStControlsDemoForm.NewLabel(AParent: TWinControl; AX, AY, AWidth,
  AHeight: Integer; const ACaption: string): TLabel;
begin
  Result := TLabel.Create(Self);
  Result.Parent := AParent;
  Result.Left := AX;
  Result.Top := AY;
  Result.Width := AWidth;
  Result.Height := AHeight;
  Result.AutoSize := False;
  Result.Caption := ACaption;
end;

function TStControlsDemoForm.BuildPreview(ATab: TTabSheet; const ATitle, AHint,
  ANote: string; var AStatus: TLabel): TPanel;
var
  Card: TPanel;
  L: TLabel;
begin
  Result := TPanel.Create(Self);
  Result.Parent := ATab;
  Result.Align := alLeft;
  Result.Width := 392;
  Result.BevelOuter := bvNone;
  Result.ParentBackground := False;
  Result.Color := RGB(246, 248, 251);
  Result.Caption := '';

  L := NewLabel(Result, 18, 16, 356, 24, ATitle);
  L.Font.Size := 14;
  L.Font.Style := [fsBold];
  L.Font.Color := RGB(31, 78, 121);

  L := NewLabel(Result, 18, 48, 356, 50, AHint);
  L.WordWrap := True;
  L.Font.Color := RGB(70, 80, 95);

  Card := TPanel.Create(Self);
  Card.Parent := Result;
  Card.Left := 18;
  Card.Top := 210;
  Card.Width := 356;
  Card.Height := 290;
  Card.BevelOuter := bvLowered;
  Card.ParentBackground := False;
  Card.Color := clWhite;
  Card.Caption := '';

  L := NewLabel(Card, 12, 8, 332, 18, SDemoStatusTitle);
  L.Font.Style := [fsBold];
  L.Font.Color := RGB(31, 78, 121);

  AStatus := NewLabel(Card, 12, 32, 332, 244, '');
  AStatus.WordWrap := True;
  AStatus.Font.Name := 'Consolas';
  AStatus.Font.Size := 9;
  AStatus.Font.Color := RGB(30, 40, 50);

  L := NewLabel(Result, 18, 514, 356, 84, ANote);
  L.WordWrap := True;
  L.Font.Color := RGB(90, 96, 105);
end;

function TStControlsDemoForm.AddSection(AParent: TWinControl; var AY: Integer;
  const ACaption: string): TLabel;
begin
  Result := NewLabel(AParent, 12, AY, CONTENT_W, 20, ACaption);
  Result.Font.Style := [fsBold];
  Result.Font.Color := RGB(31, 78, 121);
  Inc(AY, 28);
end;

function TStControlsDemoForm.AddCheckRow(AParent: TWinControl; var AY: Integer;
  const ACaption: string; AChecked: Boolean;
  AOnClick: TNotifyEvent): TCheckBox;
begin
  Result := TCheckBox.Create(Self);
  Result.Parent := AParent;
  Result.Left := 14;
  Result.Top := AY;
  Result.Width := CONTENT_W - 20;
  Result.Caption := ACaption;
  Result.Checked := AChecked;
  Result.OnClick := AOnClick;
  Inc(AY, 28);
end;

function TStControlsDemoForm.AddEditRow(AParent: TWinControl; var AY: Integer;
  const ACaption, AValue, AButtonCaption: string;
  AOnClick: TNotifyEvent): TEdit;
begin
  NewLabel(AParent, 14, AY + 4, 170, 18, ACaption);
  Result := TEdit.Create(Self);
  Result.Parent := AParent;
  Result.Left := 190;
  Result.Top := AY;
  Result.Width := 240;
  Result.Text := AValue;
  if AButtonCaption <> '' then
    AddButtonEx(AParent, 440, AY - 1, 210, 26, AButtonCaption, AOnClick, 0);
  Inc(AY, 32);
end;

function TStControlsDemoForm.AddIntRow(AParent: TWinControl; var AY: Integer;
  const ACaption: string; AValue, ATag: Integer): TEdit;
var
  L: TLabel;
begin
  NewLabel(AParent, 14, AY + 4, 170, 18, ACaption);
  Result := TEdit.Create(Self);
  Result.Parent := AParent;
  Result.Left := 190;
  Result.Top := AY;
  Result.Width := 120;
  Result.Text := IntToStr(AValue);
  Result.Tag := ATag;
  Result.OnExit := ToastIntEditExit;
  Result.OnKeyPress := ToastIntEditKeyPress;
  L := NewLabel(AParent, 320, AY + 4, 300, 18, 'Enter / Tab');
  L.Font.Color := clGray;
  FToastIntEdits[ATag] := Result;
  Inc(AY, 32);
end;

function TStControlsDemoForm.AddComboRow(AParent: TWinControl; var AY: Integer;
  const ACaption: string; const AItems: array of string;
  AItemIndex: Integer; AOnChange: TNotifyEvent): TComboBox;
var
  I: Integer;
begin
  NewLabel(AParent, 14, AY + 4, 170, 18, ACaption);
  Result := TComboBox.Create(Self);
  Result.Parent := AParent;
  Result.Left := 190;
  Result.Top := AY;
  Result.Width := 240;
  Result.Style := csDropDownList;
  for I := 0 to High(AItems) do
    Result.Items.Add(AItems[I]);
  Result.ItemIndex := AItemIndex;
  Result.OnChange := AOnChange;
  Inc(AY, 32);
end;

function TStControlsDemoForm.AddButtonEx(AParent: TWinControl; AX, AY,
  AWidth, AHeight: Integer; const ACaption: string;
  AOnClick: TNotifyEvent; ATag: Integer): TButton;
begin
  Result := TButton.Create(Self);
  Result.Parent := AParent;
  Result.Left := AX;
  Result.Top := AY;
  Result.Width := AWidth;
  Result.Height := AHeight;
  Result.Caption := ACaption;
  Result.OnClick := AOnClick;
  Result.Tag := ATag;
end;

procedure TStControlsDemoForm.AddButtonGrid(AParent: TWinControl;
  var AY: Integer; const ACaptions: array of string;
  const AHandlers: array of TNotifyEvent; ACols: Integer);
var
  I, Col, Gap, W: Integer;
begin
  if ACols < 1 then ACols := 1;
  Gap := 8;
  W := (CONTENT_W - (ACols - 1) * Gap) div ACols;
  I := 0;
  while I <= High(ACaptions) do
  begin
    for Col := 0 to ACols - 1 do
    begin
      if I > High(ACaptions) then Break;
      AddButtonEx(AParent, 12 + Col * (W + Gap), AY, W, 27,
        ACaptions[I], AHandlers[I], 0);
      Inc(I);
    end;
    Inc(AY, 33);
  end;
end;

procedure TStControlsDemoForm.AddNoteRow(AParent: TWinControl;
  var AY: Integer; const ACaption: string);
var
  L: TLabel;
begin
  L := NewLabel(AParent, 14, AY, CONTENT_W - 20, 44, ACaption);
  L.WordWrap := True;
  L.Font.Color := RGB(90, 96, 105);
  Inc(AY, 50);
end;

{ ---------------------------------------------------------------------------
  Date tab
  --------------------------------------------------------------------------- }

procedure TStControlsDemoForm.BuildDateTab;
var
  Tab: TTabSheet;
  LeftPanel: TPanel;
  Scroll: TScrollBox;
  Y: Integer;
begin
  Tab := NewTab(SDemoTabDate);
  FDateTab := Tab;
  LeftPanel := BuildPreview(Tab, SDemoDateTitle, SDemoHintDate, SDemoNoteDate,
    FDateStatus);

  FDate := TStDateEdit.Create(Self);
  FDate.Parent := LeftPanel;
  FDate.Left := 24;
  FDate.Top := 112;
  FDate.Width := 260;
  FDate.Height := 78;
  FDate.SetValue('2026-12-28');
  FDate.OnChange := DateChange;
  FDate.OnSegmentMenuPopup := DateMenuPopup;
  FDate.OnClick := CommonClick;
  FDate.OnDblClick := CommonDblClick;
  FDate.OnEnter := CommonEnter;
  FDate.OnExit := CommonExit;
{$IF RTLVersion >= 18.0}
  FDate.OnMouseEnter := CommonMouseEnter;
  FDate.OnMouseLeave := CommonMouseLeave;
{$IFEND}

  Scroll := NewScroll(Tab);
  Y := 10;
  AddSection(Scroll, Y, SDemoSectionProps);
  AddCheckRow(Scroll, Y, 'ReadOnly', FDate.ReadOnly, DateReadOnlyClick);
  AddCheckRow(Scroll, Y, 'ShowClear', FDate.ShowClear, DateShowClearClick);
  AddCheckRow(Scroll, Y, 'ShowClearAll', FDate.ShowClearAll, DateShowClearAllClick);
  FDateValueEdit := AddEditRow(Scroll, Y, 'Value', FDate.Value,
    SDemoBtnSetValue, DateValueApplyClick);
  AddButtonGrid(Scroll, Y,
    [SDemoBtnSetValueLeap, SDemoBtnSetValueInvalid, SDemoBtnSetValueDigits],
    [DateSetValueLeapClick, DateSetValueInvalidClick, DateSetValueDigitsClick], 3);
  AddButtonGrid(Scroll, Y, [SDemoBtnAsDateSet, SDemoBtnAsDateZero],
    [DateAsDateSetClick, DateAsDateZeroClick], 2);

  AddSection(Scroll, Y, SDemoSectionCollections);
  AddButtonGrid(Scroll, Y, [SDemoYearItems, SDemoMonthItems, SDemoDayItems],
    [DateYearItemsToggle, DateMonthItemsToggle, DateDayItemsToggle], 3);

  AddSection(Scroll, Y, SDemoSectionMethods);
  AddButtonGrid(Scroll, Y,
    [SDemoBtnSetToday, SDemoBtnClear, SDemoBtnStepPlus, SDemoBtnStepMinus,
     SDemoBtnDayMenuCount],
    [DateSetTodayClick, DateClearClick, DateStepPlusClick,
     DateStepMinusClick, DateDayMenuCountClick], 3);

  AddSection(Scroll, Y, SDemoSectionTests);
  AddButtonGrid(Scroll, Y, [SDemoRunTests], [DateRunTestsClick], 3);
  AddNoteRow(Scroll, Y, SDemoNoteCommon);
end;

procedure TStControlsDemoForm.DateChange(Sender: TObject);
begin
  LogEvent(Format('Date.OnChange: Value=%s DisplayText=%s',
    [FDate.Value, FDate.DisplayText]));
end;

procedure TStControlsDemoForm.DateMenuPopup(Sender: TObject; Menu: TPopupMenu;
  X, Y: Integer; var Handled: Boolean);
begin
  LogEvent(Format('Date.OnSegmentMenuPopup: items=%d at (%d,%d) Handled=%s',
    [Menu.Items.Count, X, Y, BoolText(Handled)]));
end;

procedure TStControlsDemoForm.DateReadOnlyClick(Sender: TObject);
begin
  FDate.ReadOnly := TCheckBox(Sender).Checked;
  LogEvent('Date.ReadOnly := ' + BoolText(FDate.ReadOnly));
end;

procedure TStControlsDemoForm.DateShowClearClick(Sender: TObject);
begin
  FDate.ShowClear := TCheckBox(Sender).Checked;
  LogEvent('Date.ShowClear := ' + BoolText(FDate.ShowClear));
end;

procedure TStControlsDemoForm.DateShowClearAllClick(Sender: TObject);
begin
  FDate.ShowClearAll := TCheckBox(Sender).Checked;
  LogEvent('Date.ShowClearAll := ' + BoolText(FDate.ShowClearAll));
end;

procedure TStControlsDemoForm.DateValueApplyClick(Sender: TObject);
var
  S: string;
begin
  S := FDateValueEdit.Text;
  FDate.SetValue(S);
  FDateValueEdit.Text := FDate.Value;
  LogEvent('Date.SetValue("' + S + '") -> Value=' + FDate.Value);
end;

procedure TStControlsDemoForm.DateSetValueLeapClick(Sender: TObject);
begin
  FDate.SetValue('2024-02-29');
  FDateValueEdit.Text := FDate.Value;
  LogEvent('Date.SetValue("2024-02-29") -> Value=' + FDate.Value);
end;

procedure TStControlsDemoForm.DateSetValueInvalidClick(Sender: TObject);
begin
  FDate.SetValue('2023-02-29');
  FDateValueEdit.Text := FDate.Value;
  LogEvent('Date.SetValue("2023-02-29") -> Value=' + FDate.Value);
end;

procedure TStControlsDemoForm.DateSetValueDigitsClick(Sender: TObject);
begin
  FDate.SetValue('20240131');
  FDateValueEdit.Text := FDate.Value;
  LogEvent('Date.SetValue("20240131") -> Value=' + FDate.Value);
end;

procedure TStControlsDemoForm.DateAsDateSetClick(Sender: TObject);
begin
  FDate.AsDate := EncodeDate(2024, 3, 15);
  FDateValueEdit.Text := FDate.Value;
  LogEvent('Date.AsDate := EncodeDate(2024, 3, 15) -> Value=' + FDate.Value);
end;

procedure TStControlsDemoForm.DateAsDateZeroClick(Sender: TObject);
begin
  FDate.AsDate := 0;
  FDateValueEdit.Text := FDate.Value;
  LogEvent('Date.AsDate := 0 -> Value=' + FDate.Value);
end;

procedure TStControlsDemoForm.DateSetTodayClick(Sender: TObject);
begin
  FDate.SetToday;
  FDateValueEdit.Text := FDate.Value;
  LogEvent('Date.SetToday -> Value=' + FDate.Value);
end;

procedure TStControlsDemoForm.DateClearClick(Sender: TObject);
begin
  FDate.Clear;
  FDateValueEdit.Text := FDate.Value;
  LogEvent('Date.Clear -> Value=' + FDate.Value);
end;

procedure TStControlsDemoForm.DateStepPlusClick(Sender: TObject);
begin
  FDate.StepSegment(1);
  FDateValueEdit.Text := FDate.Value;
  LogEvent('Date.StepSegment(+1) -> Value=' + FDate.Value);
end;

procedure TStControlsDemoForm.DateStepMinusClick(Sender: TObject);
begin
  FDate.StepSegment(-1);
  FDateValueEdit.Text := FDate.Value;
  LogEvent('Date.StepSegment(-1) -> Value=' + FDate.Value);
end;

procedure TStControlsDemoForm.DateDayMenuCountClick(Sender: TObject);
begin
  LogEvent(Format('Date.DayMenuCount = %d (Value=%s)',
    [FDate.DayMenuCount, FDate.Value]));
end;

procedure TStControlsDemoForm.DateMonthItemsToggle(Sender: TObject);
begin
  if FDate.MonthMenuItems.Count > 0 then
  begin
    FDate.MonthMenuItems.Clear;
    LogEvent('Date.MonthMenuItems.Clear -> built-in list');
  end
  else
  begin
    FDate.MonthMenuItems.Add.Value := 1;
    FDate.MonthMenuItems.Add.Value := 6;
    FDate.MonthMenuItems.Add.Value := 12;
    LogEvent('Date.MonthMenuItems.Add: 1, 6, 12');
  end;
end;

procedure TStControlsDemoForm.DateDayItemsToggle(Sender: TObject);
begin
  if FDate.DayMenuItems.Count > 0 then
  begin
    FDate.DayMenuItems.Clear;
    LogEvent('Date.DayMenuItems.Clear -> built-in list');
  end
  else
  begin
    FDate.DayMenuItems.Add.Value := 1;
    FDate.DayMenuItems.Add.Value := 15;
    FDate.DayMenuItems.Add.Value := 28;
    FDate.DayMenuItems.Add.Value := 31;
    LogEvent('Date.DayMenuItems.Add: 1, 15, 28, 31');
  end;
end;

procedure TStControlsDemoForm.DateYearItemsToggle(Sender: TObject);
begin
  if FDate.YearMenuItems.Count > 0 then
  begin
    FDate.YearMenuItems.Clear;
    LogEvent('Date.YearMenuItems.Clear -> built-in list');
  end
  else
  begin
    FDate.YearMenuItems.Add.Value := 2024;
    FDate.YearMenuItems.Add.Value := 2025;
    FDate.YearMenuItems.Add.Value := 2026;
    FDate.YearMenuItems.Add.Value := 2027;
    LogEvent('Date.YearMenuItems.Add: 2024, 2025, 2026, 2027');
  end;
end;

procedure TStControlsDemoForm.DateRunTestsClick(Sender: TObject);
var
  Bmp: TBitmap;
  Saved: string;
begin
  Bmp := TBitmap.Create;
  try
    Bmp.Width := 260;
    Bmp.Height := 78;
    Bmp.Canvas.Brush.Color := clWhite;
    Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
    FDate.SetValue('2024-06-15');
    FDate.TestActivate;
    FDate.TestKey('2');
    FDate.TestVirtualKey(VK_RIGHT);
    FDate.TestPreset('y', 2024);
    FDate.TestPreset('m', 12);
    FDate.TestPreset('d', 31);
    LogEvent('Date.TestPreset -> Value=' + FDate.Value);
    FDate.TestSetCaret(0);
    FDate.TestSelectChar(0);
    LogEvent(Format('Date.TestHintAt(0)=%s TestSegmentAt(0)=%s TestSlotFromPoint(10,10)=%d',
      [FDate.TestHintAt(0), CharText(FDate.TestSegmentAt(0)),
       FDate.TestSlotFromPoint(10, 10)]));
    FDate.TestRealKey(VK_UP, []);
    FDate.TestMouseClick(10, 10, mbLeft);
    FDate.TestPaintTo(Bmp.Canvas);
    FDate.TestLeave;
    Saved := FDate.Value;
    FDate.TestActivate;
    FDate.TestKey('9');
    FDate.TestRevert;
    LogEvent(Format('Date.Test* completed: Saved=%s AfterRevert=%s',
      [Saved, FDate.Value]));
  finally
    Bmp.Free;
  end;
  FDate.SetValue('2026-12-28');
  FDateValueEdit.Text := FDate.Value;
end;

{ ---------------------------------------------------------------------------
  Week tab
  --------------------------------------------------------------------------- }

procedure TStControlsDemoForm.BuildWeekTab;
var
  Tab: TTabSheet;
  LeftPanel: TPanel;
  Scroll: TScrollBox;
  Y: Integer;
begin
  Tab := NewTab(SDemoTabWeek);
  LeftPanel := BuildPreview(Tab, SDemoWeekTitle, SDemoHintWeek, SDemoNoteWeek,
    FWeekStatus);

  FWeek := TStWeekEdit.Create(Self);
  FWeek.Parent := LeftPanel;
  FWeek.Left := 24;
  FWeek.Top := 112;
  FWeek.SetValue('3');
  FWeek.OnChange := WeekChange;
  FWeek.OnSegmentMenuPopup := WeekMenuPopup;
  FWeek.OnClick := CommonClick;
  FWeek.OnDblClick := CommonDblClick;
  FWeek.OnEnter := CommonEnter;
  FWeek.OnExit := CommonExit;
{$IF RTLVersion >= 18.0}
  FWeek.OnMouseEnter := CommonMouseEnter;
  FWeek.OnMouseLeave := CommonMouseLeave;
{$IFEND}

  Scroll := NewScroll(Tab);
  Y := 10;
  AddSection(Scroll, Y, SDemoSectionProps);
  AddCheckRow(Scroll, Y, 'ReadOnly', FWeek.ReadOnly, WeekReadOnlyClick);
  AddCheckRow(Scroll, Y, 'ShowClear', FWeek.ShowClear, WeekShowClearClick);
  FWeekValueEdit := AddEditRow(Scroll, Y, 'Value', FWeek.Value,
    SDemoBtnSetValue, WeekValueApplyClick);
  AddButtonGrid(Scroll, Y, [SDemoWeekSetMonday, SDemoWeekSetSunday],
    [WeekSetMondayClick, WeekSetSundayClick], 2);
  AddButtonGrid(Scroll, Y, [SDemoWeekDay6, SDemoWeekDay0],
    [WeekDayOfWeek6Click, WeekDayOfWeek0Click], 2);

  AddSection(Scroll, Y, SDemoSectionCollections);
  AddButtonGrid(Scroll, Y, [SDemoWeekItems], [WeekItemsToggle], 2);

  AddSection(Scroll, Y, SDemoSectionMethods);
  AddButtonGrid(Scroll, Y, [SDemoBtnClear, SDemoWeekParse],
    [WeekClearClick, WeekParseClick], 2);

  AddSection(Scroll, Y, SDemoSectionTests);
  AddButtonGrid(Scroll, Y, [SDemoRunTests], [WeekRunTestsClick], 3);
  AddNoteRow(Scroll, Y, SDemoNoteCommon);
end;

procedure TStControlsDemoForm.WeekChange(Sender: TObject);
begin
  LogEvent(Format('Week.OnChange: DayOfWeek=%d Value=%s DayName=%s',
    [FWeek.DayOfWeek, FWeek.Value, FWeek.DayName]));
end;

procedure TStControlsDemoForm.WeekMenuPopup(Sender: TObject; Menu: TPopupMenu;
  X, Y: Integer; var Handled: Boolean);
begin
  LogEvent(Format('Week.OnSegmentMenuPopup: items=%d at (%d,%d) Handled=%s',
    [Menu.Items.Count, X, Y, BoolText(Handled)]));
end;

procedure TStControlsDemoForm.WeekReadOnlyClick(Sender: TObject);
begin
  FWeek.ReadOnly := TCheckBox(Sender).Checked;
  LogEvent('Week.ReadOnly := ' + BoolText(FWeek.ReadOnly));
end;

procedure TStControlsDemoForm.WeekShowClearClick(Sender: TObject);
begin
  FWeek.ShowClear := TCheckBox(Sender).Checked;
  LogEvent('Week.ShowClear := ' + BoolText(FWeek.ShowClear));
end;

procedure TStControlsDemoForm.WeekValueApplyClick(Sender: TObject);
var
  S: string;
begin
  S := FWeekValueEdit.Text;
  FWeek.SetValue(S);
  FWeekValueEdit.Text := FWeek.Value;
  LogEvent('Week.SetValue("' + S + '") -> Value=' + FWeek.Value);
end;

procedure TStControlsDemoForm.WeekSetMondayClick(Sender: TObject);
begin
  FWeek.SetValue(SDemoWeekNameMonday);
  FWeekValueEdit.Text := FWeek.Value;
  LogEvent('Week.SetValue("' + SDemoWeekNameMonday + '") -> Value=' + FWeek.Value);
end;

procedure TStControlsDemoForm.WeekSetSundayClick(Sender: TObject);
begin
  FWeek.SetValue(SDemoWeekNameSunday);
  FWeekValueEdit.Text := FWeek.Value;
  LogEvent('Week.SetValue("' + SDemoWeekNameSunday + '") -> Value=' + FWeek.Value);
end;

procedure TStControlsDemoForm.WeekDayOfWeek6Click(Sender: TObject);
begin
  FWeek.DayOfWeek := 6;
  FWeekValueEdit.Text := FWeek.Value;
  LogEvent('Week.DayOfWeek := 6 -> Value=' + FWeek.Value);
end;

procedure TStControlsDemoForm.WeekDayOfWeek0Click(Sender: TObject);
begin
  FWeek.DayOfWeek := 0;
  FWeekValueEdit.Text := FWeek.Value;
  LogEvent('Week.DayOfWeek := 0 -> Value=' + FWeek.Value);
end;

procedure TStControlsDemoForm.WeekItemsToggle(Sender: TObject);
var
  I: Integer;
begin
  if FWeek.WeekMenuItems.Count > 0 then
  begin
    FWeek.WeekMenuItems.Clear;
    LogEvent('Week.WeekMenuItems.Clear -> built-in list');
  end
  else
  begin
    for I := 1 to 5 do
      FWeek.WeekMenuItems.Add.Value := I;
    LogEvent('Week.WeekMenuItems.Add: 1..5 (Mon..Fri)');
  end;
end;

procedure TStControlsDemoForm.WeekClearClick(Sender: TObject);
begin
  FWeek.Clear;
  FWeekValueEdit.Text := FWeek.Value;
  LogEvent('Week.Clear -> Value=' + FWeek.Value);
end;

procedure TStControlsDemoForm.WeekParseClick(Sender: TObject);
var
  I: Integer;
  S: string;
begin
  S := '';
  for I := 0 to 7 do
    S := S + IntToStr(I) + '=' + DayCharOf(I) + ' ';
  LogEvent('DayCharOf(0..7): ' + S);
  LogEvent(Format('ParseWeekDay("3")=%d ParseWeekDay(DayCharOf(3))=%d ParseWeekDay("")=%d',
    [ParseWeekDay('3'), ParseWeekDay(DayCharOf(3)), ParseWeekDay('')]));
end;

procedure TStControlsDemoForm.WeekRunTestsClick(Sender: TObject);
var
  Bmp: TBitmap;
  Saved: string;
begin
  Bmp := TBitmap.Create;
  try
    Bmp.Width := 190;
    Bmp.Height := 78;
    Bmp.Canvas.Brush.Color := clWhite;
    Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
    FWeek.TestActivate;
    FWeek.TestKey('6');
    FWeek.TestVirtualKey(VK_DOWN);
    FWeek.TestPreset(5);
    LogEvent(Format('Week.TestPreset(5) -> Value=%s Hint=%s Segment=%s Slot=%d',
      [FWeek.Value, FWeek.TestHintOf(0), CharText(FWeek.TestSegmentAt(0)),
       FWeek.TestSlotFromPoint(10, 10)]));
    FWeek.TestMouseClick(10, 10, mbLeft);
    FWeek.TestPaintTo(Bmp.Canvas);
    FWeek.TestLeave;
    Saved := FWeek.Value;
    FWeek.TestActivate;
    FWeek.TestKey('1');
    FWeek.TestRevert;
    LogEvent(Format('Week.Test* completed: Saved=%s AfterRevert=%s',
      [Saved, FWeek.Value]));
  finally
    Bmp.Free;
  end;
  FWeek.SetValue('3');
  FWeekValueEdit.Text := FWeek.Value;
end;

{ ---------------------------------------------------------------------------
  Time tab
  --------------------------------------------------------------------------- }

procedure TStControlsDemoForm.BuildTimeTab;
var
  Tab: TTabSheet;
  LeftPanel: TPanel;
  Scroll: TScrollBox;
  Y: Integer;
begin
  Tab := NewTab(SDemoTabTime);
  LeftPanel := BuildPreview(Tab, SDemoTimeTitle, SDemoHintTime, SDemoNoteTime,
    FTimeStatus);

  FTime := TStTimeEdit.Create(Self);
  FTime.Parent := LeftPanel;
  FTime.Left := 24;
  FTime.Top := 112;
  FTime.OnChange := TimeChange;
  FTime.OnSegmentMenuPopup := TimeMenuPopup;
  FTime.OnClick := CommonClick;
  FTime.OnDblClick := CommonDblClick;
  FTime.OnEnter := CommonEnter;
  FTime.OnExit := CommonExit;
{$IF RTLVersion >= 18.0}
  FTime.OnMouseEnter := CommonMouseEnter;
  FTime.OnMouseLeave := CommonMouseLeave;
{$IFEND}

  Scroll := NewScroll(Tab);
  Y := 10;
  AddSection(Scroll, Y, SDemoSectionProps);
  AddCheckRow(Scroll, Y, 'ReadOnly', FTime.ReadOnly, TimeReadOnlyClick);
  AddCheckRow(Scroll, Y, 'ShowClear', FTime.ShowClear, TimeShowClearClick);
  AddCheckRow(Scroll, Y, 'ShowClearAll', FTime.ShowClearAll, TimeShowClearAllClick);
  FTimeValueEdit := AddEditRow(Scroll, Y, 'Value', FTime.Value,
    SDemoBtnSetValue, TimeValueApplyClick);
  AddButtonGrid(Scroll, Y, [SDemoTimeQuick1, SDemoTimeQuick2],
    [TimeQuick1Click, TimeQuick2Click], 2);
  AddButtonGrid(Scroll, Y, [SDemoTimeAsMs, SDemoTimeAsTime, SDemoTimeAsTimeZero],
    [TimeAsMsClick, TimeAsTimeClick, TimeAsTimeZeroClick], 3);

  AddSection(Scroll, Y, SDemoSectionCollections);
  AddButtonGrid(Scroll, Y,
    [SDemoHourItems, SDemoMinuteItems, SDemoSecondItems, SDemoMsItems],
    [TimeHourItemsToggle, TimeMinuteItemsToggle,
     TimeSecondItemsToggle, TimeMsItemsToggle], 2);

  AddSection(Scroll, Y, SDemoSectionMethods);
  AddButtonGrid(Scroll, Y,
    [SDemoTimeSetTime, SDemoTimeSetNow, SDemoBtnClear,
     SDemoBtnStepPlus, SDemoBtnStepMinus],
    [TimeSetTimeClick, TimeSetNowClick, TimeClearClick,
     TimeStepPlusClick, TimeStepMinusClick], 3);

  AddSection(Scroll, Y, SDemoSectionTests);
  AddButtonGrid(Scroll, Y, [SDemoRunTests], [TimeRunTestsClick], 3);
  AddNoteRow(Scroll, Y, SDemoNoteCommon);
end;

procedure TStControlsDemoForm.TimeChange(Sender: TObject);
begin
  LogEvent(Format('Time.OnChange: Value=%s DisplayText=%s AsMilliseconds=%s',
    [FTime.Value, FTime.DisplayText, IntToStr(FTime.AsMilliseconds)]));
end;

procedure TStControlsDemoForm.TimeMenuPopup(Sender: TObject; Menu: TPopupMenu;
  X, Y: Integer; var Handled: Boolean);
begin
  LogEvent(Format('Time.OnSegmentMenuPopup: items=%d at (%d,%d) Handled=%s',
    [Menu.Items.Count, X, Y, BoolText(Handled)]));
end;

procedure TStControlsDemoForm.TimeReadOnlyClick(Sender: TObject);
begin
  FTime.ReadOnly := TCheckBox(Sender).Checked;
  LogEvent('Time.ReadOnly := ' + BoolText(FTime.ReadOnly));
end;

procedure TStControlsDemoForm.TimeShowClearClick(Sender: TObject);
begin
  FTime.ShowClear := TCheckBox(Sender).Checked;
  LogEvent('Time.ShowClear := ' + BoolText(FTime.ShowClear));
end;

procedure TStControlsDemoForm.TimeShowClearAllClick(Sender: TObject);
begin
  FTime.ShowClearAll := TCheckBox(Sender).Checked;
  LogEvent('Time.ShowClearAll := ' + BoolText(FTime.ShowClearAll));
end;

procedure TStControlsDemoForm.TimeValueApplyClick(Sender: TObject);
var
  S: string;
begin
  S := FTimeValueEdit.Text;
  FTime.SetValue(S);
  FTimeValueEdit.Text := FTime.Value;
  LogEvent('Time.SetValue("' + S + '") -> Value=' + FTime.Value);
end;

procedure TStControlsDemoForm.TimeQuick1Click(Sender: TObject);
begin
  FTime.SetValue('08:30:00,250');
  FTimeValueEdit.Text := FTime.Value;
  LogEvent('Time.SetValue("08:30:00,250") -> Value=' + FTime.Value);
end;

procedure TStControlsDemoForm.TimeQuick2Click(Sender: TObject);
begin
  FTime.SetValue('235959999');
  FTimeValueEdit.Text := FTime.Value;
  LogEvent('Time.SetValue("235959999") -> Value=' + FTime.Value);
end;

procedure TStControlsDemoForm.TimeHourItemsToggle(Sender: TObject);
begin
  if FTime.HourMenuItems.Count > 0 then
  begin
    FTime.HourMenuItems.Clear;
    LogEvent('Time.HourMenuItems.Clear -> built-in list');
  end
  else
  begin
    FTime.HourMenuItems.Add.Value := 9;
    FTime.HourMenuItems.Add.Value := 12;
    FTime.HourMenuItems.Add.Value := 18;
    LogEvent('Time.HourMenuItems.Add: 9, 12, 18');
  end;
end;

procedure TStControlsDemoForm.TimeMinuteItemsToggle(Sender: TObject);
begin
  if FTime.MinuteMenuItems.Count > 0 then
  begin
    FTime.MinuteMenuItems.Clear;
    LogEvent('Time.MinuteMenuItems.Clear -> built-in list');
  end
  else
  begin
    FTime.MinuteMenuItems.Add.Value := 0;
    FTime.MinuteMenuItems.Add.Value := 15;
    FTime.MinuteMenuItems.Add.Value := 30;
    FTime.MinuteMenuItems.Add.Value := 45;
    LogEvent('Time.MinuteMenuItems.Add: 0, 15, 30, 45');
  end;
end;

procedure TStControlsDemoForm.TimeSecondItemsToggle(Sender: TObject);
begin
  if FTime.SecondMenuItems.Count > 0 then
  begin
    FTime.SecondMenuItems.Clear;
    LogEvent('Time.SecondMenuItems.Clear -> built-in list');
  end
  else
  begin
    FTime.SecondMenuItems.Add.Value := 0;
    FTime.SecondMenuItems.Add.Value := 30;
    LogEvent('Time.SecondMenuItems.Add: 0, 30');
  end;
end;

procedure TStControlsDemoForm.TimeMsItemsToggle(Sender: TObject);
begin
  if FTime.MillisecondMenuItems.Count > 0 then
  begin
    FTime.MillisecondMenuItems.Clear;
    LogEvent('Time.MillisecondMenuItems.Clear -> built-in list');
  end
  else
  begin
    FTime.MillisecondMenuItems.Add.Value := 0;
    FTime.MillisecondMenuItems.Add.Value := 250;
    FTime.MillisecondMenuItems.Add.Value := 500;
    FTime.MillisecondMenuItems.Add.Value := 750;
    LogEvent('Time.MillisecondMenuItems.Add: 0, 250, 500, 750');
  end;
end;

procedure TStControlsDemoForm.TimeSetTimeClick(Sender: TObject);
begin
  FTime.SetTime(8, 30, 15, 500);
  FTimeValueEdit.Text := FTime.Value;
  LogEvent('Time.SetTime(8, 30, 15, 500) -> Value=' + FTime.Value);
end;

procedure TStControlsDemoForm.TimeSetNowClick(Sender: TObject);
begin
  FTime.SetNow;
  FTimeValueEdit.Text := FTime.Value;
  LogEvent('Time.SetNow -> Value=' + FTime.Value);
end;

procedure TStControlsDemoForm.TimeClearClick(Sender: TObject);
begin
  FTime.Clear;
  FTimeValueEdit.Text := FTime.Value;
  LogEvent('Time.Clear -> Value=' + FTime.Value);
end;

procedure TStControlsDemoForm.TimeStepPlusClick(Sender: TObject);
begin
  FTime.StepSegment(1);
  FTimeValueEdit.Text := FTime.Value;
  LogEvent('Time.StepSegment(+1) -> Value=' + FTime.Value);
end;

procedure TStControlsDemoForm.TimeStepMinusClick(Sender: TObject);
begin
  FTime.StepSegment(-1);
  FTimeValueEdit.Text := FTime.Value;
  LogEvent('Time.StepSegment(-1) -> Value=' + FTime.Value);
end;

procedure TStControlsDemoForm.TimeAsMsClick(Sender: TObject);
begin
  FTime.AsMilliseconds := 3723004;
  FTimeValueEdit.Text := FTime.Value;
  LogEvent('Time.AsMilliseconds := 3723004 -> Value=' + FTime.Value);
end;

procedure TStControlsDemoForm.TimeAsTimeClick(Sender: TObject);
begin
  FTime.AsTime := 0.5;
  FTimeValueEdit.Text := FTime.Value;
  LogEvent('Time.AsTime := 0.5 -> Value=' + FTime.Value);
end;

procedure TStControlsDemoForm.TimeAsTimeZeroClick(Sender: TObject);
begin
  FTime.AsTime := 0;
  FTimeValueEdit.Text := FTime.Value;
  LogEvent('Time.AsTime := 0 -> Value=' + FTime.Value);
end;

procedure TStControlsDemoForm.TimeRunTestsClick(Sender: TObject);
var
  Bmp: TBitmap;
  Saved: string;
begin
  Bmp := TBitmap.Create;
  try
    Bmp.Width := 300;
    Bmp.Height := 78;
    Bmp.Canvas.Brush.Color := clWhite;
    Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
    FTime.SetTime(1, 2, 3, 4);
    FTime.TestActivate;
    FTime.TestKey('0');
    FTime.TestSetCaret(0);
    FTime.TestSelectChar(0);
    FTime.TestVirtualKey(VK_RIGHT);
    FTime.TestPreset('h', 7);
    FTime.TestPreset('m', 8);
    FTime.TestPreset('s', 9);
    FTime.TestPreset('x', 100);
    LogEvent(Format('Time.TestPreset -> Value=%s Hint=%s Segment=%s CharAtX=%d CharIdx=%d',
      [FTime.Value, FTime.TestHintAt(0), CharText(FTime.TestSegmentAt(0)),
       FTime.TestCharFromPoint(10, 10), FTime.TestCharIndexFromPoint(10)]));
    FTime.TestRealKey(VK_UP, []);
    FTime.TestMouseClick(10, 10, mbLeft);
    FTime.TestPaintTo(Bmp.Canvas);
    FTime.TestLeave;
    Saved := FTime.Value;
    FTime.TestActivate;
    FTime.TestKey('9');
    FTime.TestRevert;
    LogEvent(Format('Time.Test* completed: Saved=%s AfterRevert=%s',
      [Saved, FTime.Value]));
  finally
    Bmp.Free;
  end;
  FTime.SetValue('22:30:00,000');
  FTimeValueEdit.Text := FTime.Value;
end;

{ ---------------------------------------------------------------------------
  InlineEdit tab
  --------------------------------------------------------------------------- }

procedure TStControlsDemoForm.BuildInlineTab;
var
  Tab: TTabSheet;
  LeftPanel: TPanel;
  Scroll: TScrollBox;
  Y, I: Integer;
begin
  Tab := NewTab(SDemoTabInline);
  LeftPanel := BuildPreview(Tab, SDemoInlineTitle, SDemoHintInline,
    SDemoNoteInlineName, FInlineStatus);

  FInline := TInlineEdit.Create(Self);
  FInline.Parent := LeftPanel;
  FInline.Left := 22;
  FInline.Top := 112;
  FInline.Width := 344;
  FInline.Height := 34;
  FInline.Font.Size := 11;
  FInline.Name := 'InlineEditDemo';
  FInline.OnChange := InlineChange;
  FInline.OnCommit := InlineCommit;
  FInline.OnMenuItemClick := InlineMenuItemClick;
  FInline.OnClick := CommonClick;
  FInline.OnDblClick := CommonDblClick;
  FInline.OnEnter := CommonEnter;
  FInline.OnExit := CommonExit;
{$IF RTLVersion >= 18.0}
  FInline.OnMouseEnter := CommonMouseEnter;
  FInline.OnMouseLeave := CommonMouseLeave;
{$IFEND}

  Scroll := NewScroll(Tab);
  Y := 10;
  AddSection(Scroll, Y, SDemoSectionProps);
  AddCheckRow(Scroll, Y, 'ReadOnly', FInline.ReadOnly, InlineReadOnlyClick);
  AddCheckRow(Scroll, Y, 'ShowContextMenu', FInline.ShowContextMenu,
    InlineShowMenuClick);
  FInlineAlignCombo := AddComboRow(Scroll, Y, 'Alignment', AlignItems,
    AlignmentIndex(FInline.Alignment), InlineAlignmentChange);
  FInlineTextEdit := AddEditRow(Scroll, Y, 'Text', FInline.Text,
    SDemoInlineTextApply, InlineTextApplyClick);
  AddButtonGrid(Scroll, Y, [SDemoInlineTextName, SDemoInlineFollowName],
    [InlineTextNameClick, InlineFollowNameClick], 2);
  for I := 0 to 1 do
  begin
    if I = 0 then
      AddButtonEx(Scroll, 12, Y, (CONTENT_W - 8) div 2, 27,
        SDemoInlineEditColor, InlineCycleColorClick, I)
    else
      AddButtonEx(Scroll, 12 + (CONTENT_W - 8) div 2 + 8, Y,
        (CONTENT_W - 8) div 2, 27, SDemoInlineBorderColor,
        InlineCycleColorClick, I);
  end;
  Inc(Y, 33);

  AddSection(Scroll, Y, SDemoSectionMethods);
  AddButtonGrid(Scroll, Y,
    [SDemoInlineBegin, SDemoInlineCancel, SDemoInlineCommit],
    [InlineBeginClick, InlineCancelClick, InlineCommitClick], 3);
  AddButtonGrid(Scroll, Y,
    [SDemoInlineInsertDate, SDemoInlineInsertTime, SDemoInlineSelectAll],
    [InlineInsertDateClick, InlineInsertTimeClick, InlineSelectAllClick], 3);
  AddButtonGrid(Scroll, Y,
    [SDemoInlineCopy, SDemoInlineClear, SDemoInlinePopupMenu],
    [InlineCopyClick, InlineClearClick, InlinePopupMenuClick], 3);
  AddButtonGrid(Scroll, Y,
    [SDemoInlineCustomItem],
    [InlineToggleCustomClick], 1);

  AddSection(Scroll, Y, SDemoSectionTests);
  AddButtonGrid(Scroll, Y,
    [SDemoInlineTestClick, SDemoInlineTestPaint, SDemoInlineTestRight],
    [InlineTestClickClick, InlineTestPaintClick, InlineTestRightClick], 3);
  AddNoteRow(Scroll, Y, SDemoNoteCommon);
end;

procedure TStControlsDemoForm.InlineChange(Sender: TObject);
begin
  LogEvent(Format('Inline.OnChange: Name=%s Text=%s',
    [FInline.Name, FInline.Text]));
end;

procedure TStControlsDemoForm.InlineCommit(Sender: TObject;
  const NewText: string);
begin
  LogEvent('Inline.OnCommit: NewText=' + NewText);
end;

procedure TStControlsDemoForm.InlineMenuItemClick(Sender: TObject; Index: Integer;
  var Handled: Boolean);
begin
  LogEvent(Format('Inline.OnMenuItemClick: Index=%d Cmd=%d Caption="%s" Editing=%s',
    [Index, Ord(FInline.MenuItems[Index].Command),
     FInline.MenuItems[Index].Caption, BoolText(FInline.Editing)]));
  Handled := False;
end;

procedure TStControlsDemoForm.InlineShowMenuClick(Sender: TObject);
begin
  FInline.ShowContextMenu := TCheckBox(Sender).Checked;
  LogEvent('Inline.ShowContextMenu := ' + BoolText(FInline.ShowContextMenu));
end;

procedure TStControlsDemoForm.InlineReadOnlyClick(Sender: TObject);
begin
  FInline.ReadOnly := TCheckBox(Sender).Checked;
  LogEvent('Inline.ReadOnly := ' + BoolText(FInline.ReadOnly));
end;

procedure TStControlsDemoForm.InlineAlignmentChange(Sender: TObject);
begin
  case TComboBox(Sender).ItemIndex of
    1: FInline.Alignment := taCenter;
    2: FInline.Alignment := taRightJustify;
  else
    FInline.Alignment := taLeftJustify;
  end;
  LogEvent('Inline.Alignment := ' + AlignmentText(FInline.Alignment));
end;

procedure TStControlsDemoForm.InlineTextApplyClick(Sender: TObject);
begin
  FInline.Text := FInlineTextEdit.Text;
  LogEvent('Inline.Text := "' + FInline.Text + '"');
end;

procedure TStControlsDemoForm.InlineTextNameClick(Sender: TObject);
begin
  if FInline.Editing then FInline.CancelEdit;
  FInline.Text := FInline.Name;
  FInlineTextEdit.Text := FInline.Text;
  LogEvent('Inline.Text := Inline.Name -> ' + FInline.Text);
end;

procedure TStControlsDemoForm.InlineFollowNameClick(Sender: TObject);
begin
  if FInline.Editing then FInline.CancelEdit;
  if FInline.Name = 'InlineEditDemo' then
    FInline.Name := 'InlineEditRenamed'
  else
    FInline.Name := 'InlineEditDemo';
  FInlineTextEdit.Text := FInline.Text;
  LogEvent(Format('Inline.Name := %s -> Text=%s FollowingName=%s',
    [FInline.Name, FInline.Text, BoolText(FInline.Text = FInline.Name)]));
end;

procedure TStControlsDemoForm.InlineCycleColorClick(Sender: TObject);
begin
  case TControl(Sender).Tag of
    0:
      begin
        FInline.EditColor := NextColor(FInline.EditColor, DemoEditPalette);
        LogEvent('Inline.EditColor := ' + ColorHex(FInline.EditColor));
      end;
    1:
      begin
        FInline.EditBorderColor := NextColor(FInline.EditBorderColor, DemoBorderPalette);
        LogEvent('Inline.EditBorderColor := ' + ColorHex(FInline.EditBorderColor));
      end;
  end;
end;

procedure TStControlsDemoForm.InlineBeginClick(Sender: TObject);
begin
  FInline.BeginEdit;
  LogEvent('Inline.BeginEdit -> Editing=' + BoolText(FInline.Editing));
end;

procedure TStControlsDemoForm.InlineCancelClick(Sender: TObject);
begin
  FInline.CancelEdit;
  FInlineTextEdit.Text := FInline.Text;
  LogEvent('Inline.CancelEdit -> Editing=' + BoolText(FInline.Editing) +
    ' Text=' + FInline.Text);
end;

procedure TStControlsDemoForm.InlineCommitClick(Sender: TObject);
begin
  FInline.CommitText(FInlineTextEdit.Text);
  FInlineTextEdit.Text := FInline.Text;
  LogEvent('Inline.CommitText("' + FInline.Text + '") -> Editing=' +
    BoolText(FInline.Editing));
end;

procedure TStControlsDemoForm.InlineInsertDateClick(Sender: TObject);
begin
  FInline.InsertDate;
  FInlineTextEdit.Text := FInline.EditingText;
  LogEvent('Inline.InsertDate -> Text=' + FInline.EditingText);
end;

procedure TStControlsDemoForm.InlineInsertTimeClick(Sender: TObject);
begin
  FInline.InsertTime;
  FInlineTextEdit.Text := FInline.EditingText;
  LogEvent('Inline.InsertTime -> Text=' + FInline.EditingText);
end;

procedure TStControlsDemoForm.InlineSelectAllClick(Sender: TObject);
begin
  FInline.SelectAll;
  LogEvent('Inline.SelectAll -> Editing=' + BoolText(FInline.Editing) +
    ' Text=' + FInline.EditingText);
end;

procedure TStControlsDemoForm.InlineCopyClick(Sender: TObject);
begin
  FInline.CopyToClipboard;
  LogEvent('Inline.CopyToClipboard -> Editing=' + BoolText(FInline.Editing));
end;

procedure TStControlsDemoForm.InlineClearClick(Sender: TObject);
begin
  FInline.Clear;
  FInlineTextEdit.Text := FInline.Text;
  LogEvent('Inline.Clear -> Text="' + FInline.Text + '"');
end;

procedure TStControlsDemoForm.InlineToggleCustomClick(Sender: TObject);
var
  I: Integer;
  Found: Boolean;
  It: TInlineEditMenuItem;
begin
  Found := False;
  for I := 0 to FInline.MenuItems.Count - 1 do
    if (FInline.MenuItems[I].Command = mcCustom) and
       (FInline.MenuItems[I].Caption = SDemoInlineCustomCaption) then
    begin
      FInline.MenuItems.Delete(I);
      Found := True;
      LogEvent('Inline.MenuItems: removed custom item');
      Break;
    end;
  if not Found then
  begin
    It := FInline.MenuItems.Insert(0);
    It.Command := mcCustom;
    It.Caption := SDemoInlineCustomCaption;
    It.InsertText := '[' + FormatDateTime('yyyy-mm-dd hh:nn', Now) + '] ';
    LogEvent('Inline.MenuItems: inserted custom item at 0');
  end;
  LogEvent('Inline.MenuItems.Count=' + IntToStr(FInline.MenuItems.Count));
end;

procedure TStControlsDemoForm.InlinePopupMenuClick(Sender: TObject);
begin
  if FSilentMode then
    // In silent mode just fill the menu to test the builder without popping up
    FInline.BuildContextMenu(FInline.Menu)
  else
    FInline.PopupContextMenu;
  LogEvent(Format('Inline.PopupContextMenu -> Items=%d',
    [FInline.Menu.Items.Count]));
end;

procedure TStControlsDemoForm.InlineTestClickClick(Sender: TObject);
begin
  FInline.TestMouseClick(20, 10, mbLeft);
  LogEvent('Inline.TestMouseClick -> Editing=' + BoolText(FInline.Editing));
end;

procedure TStControlsDemoForm.InlineTestPaintClick(Sender: TObject);
var
  Bmp: TBitmap;
begin
  Bmp := TBitmap.Create;
  try
    Bmp.Width := 340;
    Bmp.Height := 40;
    Bmp.Canvas.Brush.Color := clWhite;
    Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
    FInline.TestPaintTo(Bmp.Canvas);
    LogEvent('Inline.TestPaintTo(Bitmap) completed');
  finally
    Bmp.Free;
  end;
end;

procedure TStControlsDemoForm.InlineTestRightClick(Sender: TObject);
begin
  if FInline.Editing then FInline.CancelEdit;
  FInline.TestRightClick(20, 10);
  LogEvent('Inline.TestRightClick -> OnLabelContext fired');
end;

{ ---------------------------------------------------------------------------
  Toast tab
  --------------------------------------------------------------------------- }

procedure TStControlsDemoForm.BuildToastTab;
var
  Tab: TTabSheet;
  Sub: TTabSheet;
begin
  Tab := NewTab(SDemoTabToast);
  BuildPreview(Tab, SDemoToastTitle, SDemoHintToast,
    SDemoNoteToastProps, FToastStatus);

  FToastPage := TPageControl.Create(Self);
  FToastPage.Parent := Tab;
  FToastPage.Align := alClient;

  Sub := TTabSheet.Create(FToastPage);
  Sub.PageControl := FToastPage;
  Sub.Caption := SDemoToastPropsTab;
  BuildToastPropsPage(Sub);

  Sub := TTabSheet.Create(FToastPage);
  Sub.PageControl := FToastPage;
  Sub.Caption := SDemoToastMethodsTab;
  BuildToastMethodsPage(Sub);

  Sub := TTabSheet.Create(FToastPage);
  Sub.PageControl := FToastPage;
  Sub.Caption := SDemoToastGlobalTab;
  BuildToastGlobalPage(Sub);

  FToastPage.ActivePageIndex := 0;
end;

procedure TStControlsDemoForm.BuildToastPropsPage(APage: TTabSheet);
var
  Scroll: TScrollBox;
  Y, I, Col, RowY, BtnW: Integer;
begin
  Scroll := NewScroll(APage);
  Y := 10;

  AddSection(Scroll, Y, SDemoSectionBehavior);
  FToastKindCombo := AddComboRow(Scroll, Y, 'Kind', ToastKindItems,
    Ord(FToast.Kind), ToastKindChange);
  FToastIntEdits[TOAST_INT_DURATION] := AddIntRow(Scroll, Y, 'Duration',
    FToast.Duration, TOAST_INT_DURATION);
  FToastIntEdits[TOAST_INT_FADE] := AddIntRow(Scroll, Y, 'FadeDuration',
    FToast.FadeDuration, TOAST_INT_FADE);
  FToastAnimationCombo := AddComboRow(Scroll, Y, 'Animation', ToastAnimItems,
    Ord(FToast.Animation), ToastAnimationChange);
  FToastIntEdits[TOAST_INT_MAXCOUNT] := AddIntRow(Scroll, Y, 'MaxCount',
    FToast.MaxCount, TOAST_INT_MAXCOUNT);
  FToastChecks[TOAST_CHK_ALLOWDUP] := AddCheckRow(Scroll, Y, 'AllowDuplicate',
    FToast.AllowDuplicate, ToastAllowDuplicateClick);
  FToastChecks[TOAST_CHK_SOUND] := AddCheckRow(Scroll, Y, 'SoundEnabled',
    FToast.SoundEnabled, ToastSoundClick);
  FToastChecks[TOAST_CHK_PAUSED] := AddCheckRow(Scroll, Y, 'Paused',
    FToast.Paused, ToastPausedClick);
  FToastChecks[TOAST_CHK_PAUSEHOVER] := AddCheckRow(Scroll, Y, 'PauseOnHover',
    FToast.PauseOnHover, ToastPauseHoverClick);
  FToastChecks[TOAST_CHK_CLICKCLOSE] := AddCheckRow(Scroll, Y, 'ClickToClose',
    FToast.ClickToClose, ToastClickToCloseClick);
  FToastChecks[TOAST_CHK_STAYONTOP] := AddCheckRow(Scroll, Y, 'StayOnTop',
    FToast.StayOnTop, ToastStayOnTopClick);

  AddSection(Scroll, Y, SDemoSectionLayout);
  FToastPositionCombo := AddComboRow(Scroll, Y, 'Position', ToastPosItems,
    Ord(FToast.Position), ToastPositionChange);
  FToastIntEdits[TOAST_INT_CUSTOMX] := AddIntRow(Scroll, Y, 'CustomX',
    FToast.CustomX, TOAST_INT_CUSTOMX);
  FToastIntEdits[TOAST_INT_CUSTOMY] := AddIntRow(Scroll, Y, 'CustomY',
    FToast.CustomY, TOAST_INT_CUSTOMY);
  FToastIntEdits[TOAST_INT_MARGIN] := AddIntRow(Scroll, Y, 'Margin',
    FToast.Margin, TOAST_INT_MARGIN);
  FToastIntEdits[TOAST_INT_SPACING] := AddIntRow(Scroll, Y, 'Spacing',
    FToast.Spacing, TOAST_INT_SPACING);
  FToastIntEdits[TOAST_INT_WIDTH] := AddIntRow(Scroll, Y, 'Width',
    FToast.Width, TOAST_INT_WIDTH);
  FToastIntEdits[TOAST_INT_MINWIDTH] := AddIntRow(Scroll, Y, 'MinWidth',
    FToast.MinWidth, TOAST_INT_MINWIDTH);
  FToastIntEdits[TOAST_INT_MINHEIGHT] := AddIntRow(Scroll, Y, 'MinHeight',
    FToast.MinHeight, TOAST_INT_MINHEIGHT);
  FToastIntEdits[TOAST_INT_OPACITY] := AddIntRow(Scroll, Y, 'Opacity',
    FToast.Opacity, TOAST_INT_OPACITY);
  FToastIntEdits[TOAST_INT_RADIUS] := AddIntRow(Scroll, Y, 'BorderRadius',
    FToast.BorderRadius, TOAST_INT_RADIUS);

  AddSection(Scroll, Y, SDemoSectionAppearance);
  FToastChecks[TOAST_CHK_SHOWICON] := AddCheckRow(Scroll, Y, 'ShowIcon',
    FToast.ShowIcon, ToastShowIconClick);
  FToastChecks[TOAST_CHK_SHOWPROGRESS] := AddCheckRow(Scroll, Y, 'ShowProgress',
    FToast.ShowProgress, ToastShowProgressClick);
  FToastChecks[TOAST_CHK_SHOWCLOSEBTN] := AddCheckRow(Scroll, Y, 'ShowCloseButton',
    FToast.ShowCloseButton, ToastShowCloseButtonClick);
  FToastChecks[TOAST_CHK_SHOWCLOSEHINT] := AddCheckRow(Scroll, Y, 'ShowCloseHint',
    FToast.ShowCloseHint, ToastShowCloseHintClick);
  FToastChecks[TOAST_CHK_USECUSTOMBG] := AddCheckRow(Scroll, Y, 'UseCustomBackground',
    FToast.UseCustomBackground, ToastUseCustomBackgroundClick);
  FToastCloseHintEdit := AddEditRow(Scroll, Y, 'CloseHintText',
    FToast.CloseHintText, SDemoApply, ToastCloseHintApplyClick);

  BtnW := (CONTENT_W - 2 * 8) div 3;
  Col := 0;
  RowY := Y;
  for I := 0 to 6 do
  begin
    if (I > 0) and (I mod 3 = 0) then
    begin
      Inc(RowY, 33);
      Col := 0;
    end;
    AddButtonEx(Scroll, 12 + Col * (BtnW + 8), RowY, BtnW, 27,
      ToastColorNames[I] + ' ' + SDemoCycle, ToastCycleColorClick, I);
    Inc(Col);
  end;
  Y := RowY + 33;

  AddButtonEx(Scroll, 12, Y, BtnW, 27, 'Font ' + SDemoCycle, ToastFontClick, 0);
  Inc(Y, 33);
  AddButtonGrid(Scroll, Y, [SDemoResetDefaults],
    [ToastResetDefaultsClick], 2);
end;

procedure TStControlsDemoForm.BuildToastMethodsPage(APage: TTabSheet);
var
  Scroll: TScrollBox;
  Y: Integer;
begin
  Scroll := NewScroll(APage);
  Y := 10;

  AddSection(Scroll, Y, SDemoSectionShow);
  AddButtonGrid(Scroll, Y,
    ['Show(SMsgSaved)',
     'ShowEx(SMsgSaved, tkSuccess, 2500)',
     'ShowWithTitle(title, msg)',
     'ShowAt(msg, Point(80, 80))',
     'ShowAt(title, msg, Point(80, 160))',
     'Info(SMsgInfo)',
     'Info(title, msg)',
     'Success(SMsgSaved)',
     'Success(title, msg)',
     'Warning(SMsgWarning)',
     'Warning(title, msg)',
     'Error(SMsgError)',
     'Error(title, msg)',
     'Persistent(SMsgPersistent)',
     'Persistent(title, msg)'],
    [ToastShowClick, ToastShowExClick, ToastShowWithTitleClick,
     ToastShowAtClick1, ToastShowAtClick2,
     ToastInfoClick, ToastInfoTitleClick,
     ToastSuccessClick, ToastSuccessTitleClick,
     ToastWarningClick, ToastWarningTitleClick,
     ToastErrorClick, ToastErrorTitleClick,
     ToastPersistentClick, ToastPersistentTitleClick], 3);

  AddSection(Scroll, Y, SDemoSectionControl);
  AddButtonGrid(Scroll, Y,
    ['Close(lastId)', 'CloseAll', 'IsActive(lastId)', 'ToastBounds(lastId)',
     'Count'],
    [ToastCloseClick, ToastCloseAllClick, ToastIsActiveClick,
     ToastBoundsClick, ToastCountClick], 3);

  AddNoteRow(Scroll, Y, SDemoNoteToastEvents);
end;

procedure TStControlsDemoForm.BuildToastGlobalPage(APage: TTabSheet);
var
  Scroll: TScrollBox;
  Y: Integer;
begin
  Scroll := NewScroll(APage);
  Y := 10;

  AddSection(Scroll, Y, SDemoSectionGlobalSingleton);
  AddButtonGrid(Scroll, Y, [SDemoToastConfig],
    [ToastConfigSingletonClick], 3);
  AddNoteRow(Scroll, Y, SDemoNoteToastGlobal);

  AddSection(Scroll, Y, SDemoSectionGlobalShow);
  AddButtonGrid(Scroll, Y,
    ['ToastShow', 'ToastShowTitle', 'ToastInfo', 'ToastSuccess',
     'ToastWarning', 'ToastError', 'ToastInfoTitle', 'ToastSuccessTitle',
     'ToastWarningTitle', 'ToastErrorTitle', 'ToastPersistent'],
    [ToastShowGlobalClick, ToastShowTitleGlobalClick, ToastInfoGlobalClick,
     ToastSuccessGlobalClick, ToastWarningGlobalClick, ToastErrorGlobalClick,
     ToastInfoTitleGlobalClick, ToastSuccessTitleGlobalClick,
     ToastWarningTitleGlobalClick, ToastErrorTitleGlobalClick,
     ToastPersistentGlobalClick], 3);

  AddSection(Scroll, Y, SDemoSectionGlobalControl);
  AddButtonGrid(Scroll, Y,
    ['ToastClose(lastGlobalId)', 'ToastClear'],
    [ToastCloseGlobalClick, ToastClearGlobalClick], 2);
  AddNoteRow(Scroll, Y, SDemoNoteToastA);
end;

{ ---------------------------------------------------------------------------
  Toast property helpers
  --------------------------------------------------------------------------- }

function TStControlsDemoForm.ToastIntPropName(ATag: Integer): string;
begin
  case ATag of
    TOAST_INT_DURATION: Result := 'Duration';
    TOAST_INT_FADE: Result := 'FadeDuration';
    TOAST_INT_CUSTOMX: Result := 'CustomX';
    TOAST_INT_CUSTOMY: Result := 'CustomY';
    TOAST_INT_MARGIN: Result := 'Margin';
    TOAST_INT_SPACING: Result := 'Spacing';
    TOAST_INT_MAXCOUNT: Result := 'MaxCount';
    TOAST_INT_OPACITY: Result := 'Opacity';
    TOAST_INT_RADIUS: Result := 'BorderRadius';
    TOAST_INT_WIDTH: Result := 'Width';
    TOAST_INT_MINWIDTH: Result := 'MinWidth';
    TOAST_INT_MINHEIGHT: Result := 'MinHeight';
  else
    Result := 'Unknown';
  end;
end;

function TStControlsDemoForm.GetToastIntProp(ATag: Integer): Integer;
begin
  case ATag of
    TOAST_INT_DURATION: Result := FToast.Duration;
    TOAST_INT_FADE: Result := FToast.FadeDuration;
    TOAST_INT_CUSTOMX: Result := FToast.CustomX;
    TOAST_INT_CUSTOMY: Result := FToast.CustomY;
    TOAST_INT_MARGIN: Result := FToast.Margin;
    TOAST_INT_SPACING: Result := FToast.Spacing;
    TOAST_INT_MAXCOUNT: Result := FToast.MaxCount;
    TOAST_INT_OPACITY: Result := FToast.Opacity;
    TOAST_INT_RADIUS: Result := FToast.BorderRadius;
    TOAST_INT_WIDTH: Result := FToast.Width;
    TOAST_INT_MINWIDTH: Result := FToast.MinWidth;
    TOAST_INT_MINHEIGHT: Result := FToast.MinHeight;
  else
    Result := 0;
  end;
end;

function TStControlsDemoForm.SetToastIntProp(ATag, AValue: Integer;
  var AApplied: Integer): Boolean;
begin
  Result := True;
  case ATag of
    TOAST_INT_DURATION:
      begin
        AApplied := ClampInt(AValue, 0, 60000);
        FToast.Duration := AApplied;
      end;
    TOAST_INT_FADE:
      begin
        AApplied := ClampInt(AValue, 0, 5000);
        FToast.FadeDuration := AApplied;
      end;
    TOAST_INT_CUSTOMX:
      begin
        AApplied := ClampInt(AValue, 0, 3000);
        FToast.CustomX := AApplied;
      end;
    TOAST_INT_CUSTOMY:
      begin
        AApplied := ClampInt(AValue, 0, 3000);
        FToast.CustomY := AApplied;
      end;
    TOAST_INT_MARGIN:
      begin
        AApplied := ClampInt(AValue, 0, 300);
        FToast.Margin := AApplied;
      end;
    TOAST_INT_SPACING:
      begin
        AApplied := ClampInt(AValue, 0, 100);
        FToast.Spacing := AApplied;
      end;
    TOAST_INT_MAXCOUNT:
      begin
        AApplied := ClampInt(AValue, 0, 20);
        FToast.MaxCount := AApplied;
      end;
    TOAST_INT_OPACITY:
      begin
        AApplied := ClampInt(AValue, 0, 255);
        FToast.Opacity := Byte(AApplied);
      end;
    TOAST_INT_RADIUS:
      begin
        AApplied := ClampInt(AValue, 0, 100);
        FToast.BorderRadius := AApplied;
      end;
    TOAST_INT_WIDTH:
      begin
        AApplied := ClampInt(AValue, 160, 1200);
        FToast.Width := AApplied;
      end;
    TOAST_INT_MINWIDTH:
      begin
        AApplied := ClampInt(AValue, 120, 1200);
        FToast.MinWidth := AApplied;
      end;
    TOAST_INT_MINHEIGHT:
      begin
        AApplied := ClampInt(AValue, 30, 600);
        FToast.MinHeight := AApplied;
      end;
  else
    AApplied := AValue;
    Result := False;
  end;
end;

procedure TStControlsDemoForm.ApplyToastIntEdit(AEdit: TEdit);
var
  V, OldV, Applied: Integer;
  PName: string;
begin
  PName := ToastIntPropName(AEdit.Tag);
  if not TryParseInt(AEdit.Text, V) then
  begin
    AEdit.Text := IntToStr(GetToastIntProp(AEdit.Tag));
    LogEvent('Toast.' + PName + ': invalid integer, value restored');
    Exit;
  end;
  OldV := GetToastIntProp(AEdit.Tag);
  if SetToastIntProp(AEdit.Tag, V, Applied) then
  begin
    AEdit.Text := IntToStr(Applied);
    if Applied <> OldV then
      LogEvent(Format('Toast.%s := %d', [PName, Applied]))
    else
      LogEvent(Format('Toast.%s unchanged (%d)', [PName, Applied]));
  end;
end;

procedure TStControlsDemoForm.ToastIntEditExit(Sender: TObject);
begin
  ApplyToastIntEdit(TEdit(Sender));
end;

procedure TStControlsDemoForm.ToastIntEditKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    ApplyToastIntEdit(TEdit(Sender));
  end;
end;

procedure TStControlsDemoForm.SyncToastControls;
var
  I: Integer;
begin
  if FToastKindCombo = nil then Exit;
  FToastKindCombo.ItemIndex := Ord(FToast.Kind);
  FToastAnimationCombo.ItemIndex := Ord(FToast.Animation);
  FToastPositionCombo.ItemIndex := Ord(FToast.Position);
  for I := 1 to TOAST_INT_MAX do
    if FToastIntEdits[I] <> nil then
      FToastIntEdits[I].Text := IntToStr(GetToastIntProp(I));
  FToastChecks[TOAST_CHK_ALLOWDUP].Checked := FToast.AllowDuplicate;
  FToastChecks[TOAST_CHK_SOUND].Checked := FToast.SoundEnabled;
  FToastChecks[TOAST_CHK_PAUSED].Checked := FToast.Paused;
  FToastChecks[TOAST_CHK_PAUSEHOVER].Checked := FToast.PauseOnHover;
  FToastChecks[TOAST_CHK_CLICKCLOSE].Checked := FToast.ClickToClose;
  FToastChecks[TOAST_CHK_STAYONTOP].Checked := FToast.StayOnTop;
  FToastChecks[TOAST_CHK_SHOWICON].Checked := FToast.ShowIcon;
  FToastChecks[TOAST_CHK_SHOWPROGRESS].Checked := FToast.ShowProgress;
  FToastChecks[TOAST_CHK_SHOWCLOSEBTN].Checked := FToast.ShowCloseButton;
  FToastChecks[TOAST_CHK_SHOWCLOSEHINT].Checked := FToast.ShowCloseHint;
  FToastChecks[TOAST_CHK_USECUSTOMBG].Checked := FToast.UseCustomBackground;
  if FToastCloseHintEdit <> nil then
    FToastCloseHintEdit.Text := FToast.CloseHintText;
end;

procedure TStControlsDemoForm.ToastKindChange(Sender: TObject);
begin
  FToast.Kind := TStToastKind(TComboBox(Sender).ItemIndex);
  LogEvent('Toast.Kind := ' + ToastKindItems[TComboBox(Sender).ItemIndex]);
end;

procedure TStControlsDemoForm.ToastAnimationChange(Sender: TObject);
begin
  FToast.Animation := TStToastAnimation(TComboBox(Sender).ItemIndex);
  LogEvent('Toast.Animation := ' + ToastAnimItems[TComboBox(Sender).ItemIndex]);
end;

procedure TStControlsDemoForm.ToastPositionChange(Sender: TObject);
begin
  FToast.Position := TStToastPosition(TComboBox(Sender).ItemIndex);
  LogEvent('Toast.Position := ' + ToastPosItems[TComboBox(Sender).ItemIndex]);
end;

procedure TStControlsDemoForm.ToastAllowDuplicateClick(Sender: TObject);
begin
  FToast.AllowDuplicate := TCheckBox(Sender).Checked;
  LogEvent('Toast.AllowDuplicate := ' + BoolText(FToast.AllowDuplicate));
end;

procedure TStControlsDemoForm.ToastSoundClick(Sender: TObject);
begin
  FToast.SoundEnabled := TCheckBox(Sender).Checked;
  LogEvent('Toast.SoundEnabled := ' + BoolText(FToast.SoundEnabled));
end;

procedure TStControlsDemoForm.ToastPausedClick(Sender: TObject);
begin
  FToast.Paused := TCheckBox(Sender).Checked;
  LogEvent('Toast.Paused := ' + BoolText(FToast.Paused));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastPauseHoverClick(Sender: TObject);
begin
  FToast.PauseOnHover := TCheckBox(Sender).Checked;
  LogEvent('Toast.PauseOnHover := ' + BoolText(FToast.PauseOnHover));
end;

procedure TStControlsDemoForm.ToastClickToCloseClick(Sender: TObject);
begin
  FToast.ClickToClose := TCheckBox(Sender).Checked;
  LogEvent('Toast.ClickToClose := ' + BoolText(FToast.ClickToClose));
end;

procedure TStControlsDemoForm.ToastStayOnTopClick(Sender: TObject);
begin
  FToast.StayOnTop := TCheckBox(Sender).Checked;
  LogEvent('Toast.StayOnTop := ' + BoolText(FToast.StayOnTop));
end;

procedure TStControlsDemoForm.ToastShowIconClick(Sender: TObject);
begin
  FToast.ShowIcon := TCheckBox(Sender).Checked;
  LogEvent('Toast.ShowIcon := ' + BoolText(FToast.ShowIcon));
end;

procedure TStControlsDemoForm.ToastShowProgressClick(Sender: TObject);
begin
  FToast.ShowProgress := TCheckBox(Sender).Checked;
  LogEvent('Toast.ShowProgress := ' + BoolText(FToast.ShowProgress));
end;

procedure TStControlsDemoForm.ToastShowCloseButtonClick(Sender: TObject);
begin
  FToast.ShowCloseButton := TCheckBox(Sender).Checked;
  LogEvent('Toast.ShowCloseButton := ' + BoolText(FToast.ShowCloseButton));
end;

procedure TStControlsDemoForm.ToastShowCloseHintClick(Sender: TObject);
begin
  FToast.ShowCloseHint := TCheckBox(Sender).Checked;
  LogEvent('Toast.ShowCloseHint := ' + BoolText(FToast.ShowCloseHint));
end;

procedure TStControlsDemoForm.ToastUseCustomBackgroundClick(Sender: TObject);
begin
  FToast.UseCustomBackground := TCheckBox(Sender).Checked;
  LogEvent('Toast.UseCustomBackground := ' + BoolText(FToast.UseCustomBackground));
end;

procedure TStControlsDemoForm.ToastCloseHintApplyClick(Sender: TObject);
begin
  FToast.CloseHintText := FToastCloseHintEdit.Text;
  LogEvent('Toast.CloseHintText := "' + FToast.CloseHintText + '"');
end;

procedure TStControlsDemoForm.ToastCycleColorClick(Sender: TObject);
var
  Idx: Integer;
begin
  Idx := TControl(Sender).Tag;
  case Idx of
    0:
      begin
        FToast.ProgressColor := NextColor(FToast.ProgressColor, DemoProgressPalette);
        LogEvent('Toast.ProgressColor := ' + ColorHex(FToast.ProgressColor));
      end;
    1:
      begin
        FToast.TextColor := NextColor(FToast.TextColor, DemoTextPalette);
        LogEvent('Toast.TextColor := ' + ColorHex(FToast.TextColor));
      end;
    2:
      begin
        FToast.InfoColor := NextColor(FToast.InfoColor, DemoBackgroundPalette);
        LogEvent('Toast.InfoColor := ' + ColorHex(FToast.InfoColor));
      end;
    3:
      begin
        FToast.SuccessColor := NextColor(FToast.SuccessColor, DemoBackgroundPalette);
        LogEvent('Toast.SuccessColor := ' + ColorHex(FToast.SuccessColor));
      end;
    4:
      begin
        FToast.WarningColor := NextColor(FToast.WarningColor, DemoBackgroundPalette);
        LogEvent('Toast.WarningColor := ' + ColorHex(FToast.WarningColor));
      end;
    5:
      begin
        FToast.ErrorColor := NextColor(FToast.ErrorColor, DemoBackgroundPalette);
        LogEvent('Toast.ErrorColor := ' + ColorHex(FToast.ErrorColor));
      end;
    6:
      begin
        FToast.BackgroundColor := NextColor(FToast.BackgroundColor, DemoBackgroundPalette);
        LogEvent('Toast.BackgroundColor := ' + ColorHex(FToast.BackgroundColor));
      end;
  end;
end;

procedure TStControlsDemoForm.ToastFontClick(Sender: TObject);
var
  F: TFont;
begin
  F := TFont.Create;
  try
    F.Assign(FToast.Font);
    Inc(FFontStep);
    if FFontStep > 3 then FFontStep := 0;
    case FFontStep of
      0:
        begin
          F.Name := 'Tahoma';
          F.Size := 11;
          F.Style := [fsBold];
        end;
      1:
        begin
          F.Name := 'Tahoma';
          F.Size := 9;
          F.Style := [];
        end;
      2:
        begin
          F.Name := 'Tahoma';
          F.Size := 13;
          F.Style := [fsBold];
        end;
      3:
        begin
          F.Name := 'Microsoft YaHei UI';
          F.Size := 12;
          F.Style := [fsBold];
        end;
    end;
    FToast.Font := F;
    LogEvent(Format('Toast.Font := %s %d (Bold=%s)',
      [F.Name, F.Size, BoolText(fsBold in F.Style)]));
  finally
    F.Free;
  end;
end;

procedure TStControlsDemoForm.ToastResetDefaultsClick(Sender: TObject);
begin
  SetToastDefaults;
  FFontStep := 0;
  SyncToastControls;
  LogEvent('Toast properties reset to documented defaults');
  UpdateAllStatus;
end;

{ ---------------------------------------------------------------------------
  Toast methods and global helpers
  --------------------------------------------------------------------------- }

procedure TStControlsDemoForm.ToastShowEvent(Sender: TObject; AToastId: Integer);
begin
  LogEvent(Format('OnToastShow: ID=%d Count=%d',
    [AToastId, FToast.Count]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastClickEvent(Sender: TObject; AToastId: Integer;
  AButton: TMouseButton);
begin
  if AButton = mbRight then
    LogEvent(Format('OnToastClick: ID=%d Button=mbRight', [AToastId]))
  else
    LogEvent(Format('OnToastClick: ID=%d Button=mbLeft', [AToastId]));
end;

procedure TStControlsDemoForm.ToastCloseEvent(Sender: TObject; AToastId: Integer);
begin
  LogEvent(Format('OnToastClose: ID=%d Count=%d',
    [AToastId, FToast.Count]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastShowClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := FToast.Show(SMsgSaved);
  FLastToastId := Id;
  LogEvent(Format('Toast.Show -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastShowExClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := FToast.ShowEx(SMsgSaved, tkSuccess, 2500);
  FLastToastId := Id;
  LogEvent(Format('Toast.ShowEx(tkSuccess, 2500) -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastShowWithTitleClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := FToast.ShowWithTitle(SMsgUploadTitle, SMsgUploadBody);
  FLastToastId := Id;
  LogEvent(Format('Toast.ShowWithTitle -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastShowAtClick1(Sender: TObject);
var
  Id: Integer;
begin
  Id := FToast.ShowAt(SMsgShowAt, Point(80, 80));
  FLastToastId := Id;
  LogEvent(Format('Toast.ShowAt(msg, Point(80, 80)) -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastShowAtClick2(Sender: TObject);
var
  Id: Integer;
begin
  Id := FToast.ShowAt(SMsgShowAtTitle, SMsgShowAtBody, Point(80, 160),
    tkWarning, 3000);
  FLastToastId := Id;
  LogEvent(Format('Toast.ShowAt(title, msg, Point(80, 160)) -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastInfoClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := FToast.Info(SMsgInfo);
  FLastToastId := Id;
  LogEvent(Format('Toast.Info(msg) -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastInfoTitleClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := FToast.Info(SMsgInfoTitle, SMsgInfoBody);
  FLastToastId := Id;
  LogEvent(Format('Toast.Info(title, msg) -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastSuccessClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := FToast.Success(SMsgSaved);
  FLastToastId := Id;
  LogEvent(Format('Toast.Success(msg) -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastSuccessTitleClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := FToast.Success(SMsgUploadTitle, SMsgUploadBody);
  FLastToastId := Id;
  LogEvent(Format('Toast.Success(title, msg) -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastWarningClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := FToast.Warning(SMsgWarning);
  FLastToastId := Id;
  LogEvent(Format('Toast.Warning(msg) -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastWarningTitleClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := FToast.Warning(SMsgWarningTitle, SMsgWarningBody);
  FLastToastId := Id;
  LogEvent(Format('Toast.Warning(title, msg) -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastErrorClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := FToast.Error(SMsgError);
  FLastToastId := Id;
  LogEvent(Format('Toast.Error(msg) -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastErrorTitleClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := FToast.Error(SMsgErrorTitle, SMsgErrorBody);
  FLastToastId := Id;
  LogEvent(Format('Toast.Error(title, msg) -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastPersistentClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := FToast.Persistent(SMsgPersistent);
  FLastToastId := Id;
  LogEvent(Format('Toast.Persistent(msg) -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastPersistentTitleClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := FToast.Persistent(SMsgPersistentTitle, SMsgPersistentBody);
  FLastToastId := Id;
  LogEvent(Format('Toast.Persistent(title, msg) -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastCloseClick(Sender: TObject);
begin
  LogEvent(Format('Toast.Close(%d)', [FLastToastId]));
  FToast.Close(FLastToastId);
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastCloseAllClick(Sender: TObject);
begin
  FToast.CloseAll;
  LogEvent('Toast.CloseAll');
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastIsActiveClick(Sender: TObject);
begin
  LogEvent(Format('Toast.IsActive(%d) = %s',
    [FLastToastId, BoolText(FToast.IsActive(FLastToastId))]));
end;

procedure TStControlsDemoForm.ToastBoundsClick(Sender: TObject);
var
  R: TRect;
begin
  R := FToast.ToastBounds(FLastToastId);
  LogEvent(Format('Toast.ToastBounds(%d) = (%d,%d,%d,%d)',
    [FLastToastId, R.Left, R.Top, R.Right, R.Bottom]));
end;

procedure TStControlsDemoForm.ToastCountClick(Sender: TObject);
begin
  LogEvent(Format('Toast.Count = %d', [FToast.Count]));
end;

procedure TStControlsDemoForm.ToastConfigSingletonClick(Sender: TObject);
begin
  ToastManager.Position := tpBottomRight;
  ToastManager.Duration := 3000;
  ToastManager.Kind := tkInfo;
  ToastManager.ShowIcon := True;
  ToastManager.ShowProgress := True;
  ToastManager.ShowCloseButton := True;
  ToastManager.PauseOnHover := True;
  LogEvent(Format('StToast configured; ToastManager = StToast -> %s',
    [BoolText(ToastManager = StToast)]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastShowGlobalClick(Sender: TObject);
begin
  ToastShow(SMsgGlobalShow, tkInfo, 2500);
  LogEvent('ToastShow(SMsgGlobalShow, tkInfo, 2500)');
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastShowTitleGlobalClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := ToastShowTitle(SMsgGlobalTitle, SMsgGlobalBody, tkSuccess, 3000);
  FLastGlobalToastId := Id;
  LogEvent(Format('ToastShowTitle -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastInfoGlobalClick(Sender: TObject);
begin
  ToastInfo(SMsgGlobalInfo, 2500);
  LogEvent('ToastInfo(SMsgGlobalInfo, 2500)');
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastSuccessGlobalClick(Sender: TObject);
begin
  ToastSuccess(SMsgGlobalSuccess, 2500);
  LogEvent('ToastSuccess(SMsgGlobalSuccess, 2500)');
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastWarningGlobalClick(Sender: TObject);
begin
  ToastWarning(SMsgGlobalWarning, 2500);
  LogEvent('ToastWarning(SMsgGlobalWarning, 2500)');
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastErrorGlobalClick(Sender: TObject);
begin
  ToastError(SMsgGlobalError, 2500);
  LogEvent('ToastError(SMsgGlobalError, 2500)');
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastInfoTitleGlobalClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := ToastInfoTitle(SMsgGlobalInfoTitle, SMsgGlobalBodyShort, 3000);
  FLastGlobalToastId := Id;
  LogEvent(Format('ToastInfoTitle -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastSuccessTitleGlobalClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := ToastSuccessTitle(SMsgGlobalSuccessTitle, SMsgGlobalBodyShort, 3000);
  FLastGlobalToastId := Id;
  LogEvent(Format('ToastSuccessTitle -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastWarningTitleGlobalClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := ToastWarningTitle(SMsgGlobalWarningTitle, SMsgGlobalBodyShort, 3000);
  FLastGlobalToastId := Id;
  LogEvent(Format('ToastWarningTitle -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastErrorTitleGlobalClick(Sender: TObject);
var
  Id: Integer;
begin
  Id := ToastErrorTitle(SMsgGlobalErrorTitle, SMsgGlobalBodyShort, 3000);
  FLastGlobalToastId := Id;
  LogEvent(Format('ToastErrorTitle -> ID=%d', [Id]));
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastPersistentGlobalClick(Sender: TObject);
begin
  ToastPersistent(SMsgGlobalPersistent, tkWarning);
  LogEvent('ToastPersistent(SMsgGlobalPersistent, tkWarning)');
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastCloseGlobalClick(Sender: TObject);
begin
  LogEvent(Format('ToastClose(%d)', [FLastGlobalToastId]));
  ToastClose(FLastGlobalToastId);
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.ToastClearGlobalClick(Sender: TObject);
begin
  ToastClear;
  LogEvent(Format('ToastClear -> global Count=%d', [ToastManager.Count]));
  UpdateAllStatus;
end;

{ ---------------------------------------------------------------------------
  Logging, status and common events
  --------------------------------------------------------------------------- }

procedure TStControlsDemoForm.LogEvent(const AMsg: string);
begin
  if FLog = nil then Exit;
  FLog.Lines.Add(FormatDateTime('hh:nn:ss', Now) + '  ' + AMsg);
  if FLog.Lines.Count > 500 then
  begin
    FLog.Lines.BeginUpdate;
    try
      while FLog.Lines.Count > 400 do
        FLog.Lines.Delete(0);
    finally
      FLog.Lines.EndUpdate;
    end;
  end;
  FLog.SelStart := Length(FLog.Text);
  FLog.SelLength := 0;
  FLog.Perform(EM_SCROLLCARET, 0, 0);
end;

procedure TStControlsDemoForm.LogClearClick(Sender: TObject);
begin
  FLog.Lines.Clear;
  LogEvent(SDemoLogCleared);
end;

procedure TStControlsDemoForm.UiTimerTick(Sender: TObject);
begin
  UpdateAllStatus;
end;

procedure TStControlsDemoForm.UpdateAllStatus;
begin
  SetLabelCaption(FDateStatus, DateStatusText);
  SetLabelCaption(FWeekStatus, WeekStatusText);
  SetLabelCaption(FTimeStatus, TimeStatusText);
  SetLabelCaption(FInlineStatus, InlineStatusText);
  SetLabelCaption(FToastStatus, ToastStatusText);
end;

function TStControlsDemoForm.DateStatusText: string;
var
  D: TDateTime;
  DS: string;
begin
  D := FDate.AsDate;
  if D > 0 then
    DS := FormatDateTime('yyyy-mm-dd', D)
  else
    DS := '0';
  Result :=
    'DisplayText : ' + FDate.DisplayText + #13#10 +
    'Value       : ' + FDate.Value + #13#10 +
    'AsDate      : ' + DS + #13#10 +
    'Year        : ' + IntToStr(FDate.Year) + #13#10 +
    'Month       : ' + IntToStr(FDate.Month) + #13#10 +
    'Day         : ' + IntToStr(FDate.Day) + #13#10 +
    'IsEmpty     : ' + BoolText(FDate.IsEmpty) + #13#10 +
    'IsComplete  : ' + BoolText(FDate.IsComplete) + #13#10 +
    'CaretSlot   : ' + IntToStr(FDate.CaretSlot) + #13#10 +
    'Editing     : ' + BoolText(FDate.Editing) + #13#10 +
    'SelStart/SelLength : ' + IntToStr(FDate.SelStart) + ' / ' +
      IntToStr(FDate.SelLength) + #13#10 +
    'ReadOnly    : ' + BoolText(FDate.ReadOnly);
end;

function TStControlsDemoForm.WeekStatusText: string;
begin
  Result :=
    'DisplayText : ' + FWeek.DisplayText + #13#10 +
    'Value       : ' + FWeek.Value + #13#10 +
    'DayOfWeek   : ' + IntToStr(FWeek.DayOfWeek) + #13#10 +
    'DayName     : ' + FWeek.DayName + #13#10 +
    'Editing     : ' + BoolText(FWeek.Editing) + #13#10 +
    'SelStart    : ' + IntToStr(FWeek.SelStart) + #13#10 +
    'SelLength   : ' + IntToStr(FWeek.SelLength) + #13#10 +
    'ReadOnly    : ' + BoolText(FWeek.ReadOnly);
end;

function TStControlsDemoForm.TimeStatusText: string;
begin
  Result :=
    'DisplayText : ' + FTime.DisplayText + #13#10 +
    'Value       : ' + FTime.Value + #13#10 +
    'Hour/Min/Sec/Ms : ' + IntToStr(FTime.Hour) + ' / ' +
      IntToStr(FTime.Minute) + ' / ' + IntToStr(FTime.Second) + ' / ' +
      IntToStr(FTime.Millisecond) + #13#10 +
    'AsMilliseconds : ' + IntToStr(FTime.AsMilliseconds) + #13#10 +
    'AsTime      : ' + FormatFloat('0.00000000', FTime.AsTime) + #13#10 +
    'CaretSlot   : ' + IntToStr(FTime.CaretSlot) + #13#10 +
    'Editing     : ' + BoolText(FTime.Editing) + #13#10 +
    'SelStart/SelLength : ' + IntToStr(FTime.SelStart) + ' / ' +
      IntToStr(FTime.SelLength) + #13#10 +
    'ReadOnly    : ' + BoolText(FTime.ReadOnly);
end;

function TStControlsDemoForm.InlineStatusText: string;
begin
  Result :=
    'Name        : ' + FInline.Name + #13#10 +
    'Text        : ' + FInline.Text + #13#10 +
    'Editing     : ' + BoolText(FInline.Editing) + #13#10 +
    'ReadOnly    : ' + BoolText(FInline.ReadOnly) + #13#10 +
    'Alignment   : ' + AlignmentText(FInline.Alignment) + #13#10 +
    'EditColor   : ' + ColorHex(FInline.EditColor) + #13#10 +
    'EditBorder  : ' + ColorHex(FInline.EditBorderColor);
end;

function TStControlsDemoForm.ToastStatusText: string;
var
  R: TRect;
begin
  R := FToast.ToastBounds(0);
  if FLastToastId > 0 then
    R := FToast.ToastBounds(FLastToastId);
  Result :=
    'Count       : ' + IntToStr(FToast.Count) + #13#10 +
    'Last ID     : ' + IntToStr(FLastToastId) + #13#10 +
    'IsActive    : ' + BoolText(FToast.IsActive(FLastToastId)) + #13#10 +
    'Bounds      : (' + IntToStr(R.Left) + ',' + IntToStr(R.Top) + ',' +
      IntToStr(R.Right) + ',' + IntToStr(R.Bottom) + ')' + #13#10 +
    'GlobalID    : ' + IntToStr(FLastGlobalToastId) + #13#10 +
    'GlobalActive: ' + BoolText(ToastManager.IsActive(FLastGlobalToastId)) + #13#10 +
    'StToast=ToastManager: ' + BoolText(ToastManager = StToast) + #13#10 +
    'Paused      : ' + BoolText(FToast.Paused) + #13#10 +
    'Duration    : ' + IntToStr(FToast.Duration) + ' ms' + #13#10 +
    'CloseHint   : ' + FToast.CloseHintText;
end;

procedure TStControlsDemoForm.CommonClick(Sender: TObject);
begin
  LogEvent('OnClick: ' + (Sender as TControl).Name);
end;

procedure TStControlsDemoForm.CommonDblClick(Sender: TObject);
begin
  LogEvent('OnDblClick: ' + (Sender as TControl).Name);
end;

procedure TStControlsDemoForm.CommonEnter(Sender: TObject);
begin
  LogEvent('OnEnter: ' + (Sender as TControl).Name);
end;

procedure TStControlsDemoForm.CommonExit(Sender: TObject);
begin
  LogEvent('OnExit: ' + (Sender as TControl).Name);
end;

{$IF RTLVersion >= 18.0}
procedure TStControlsDemoForm.CommonMouseEnter(Sender: TObject);
begin
  LogEvent('OnMouseEnter: ' + (Sender as TControl).Name);
end;

procedure TStControlsDemoForm.CommonMouseLeave(Sender: TObject);
begin
  LogEvent('OnMouseLeave: ' + (Sender as TControl).Name);
end;
{$IFEND}

{ ---------------------------------------------------------------------------
  Self test (command line: StControlsDemo.exe --selftest [report-file])
  --------------------------------------------------------------------------- }

function TStControlsDemoForm.RunSelfTest(const AReportFile: string): Boolean;
var
  Lines: TStringList;
  Failures, Checks: Integer;
  OldSilent: Boolean;
  FileName: string;
  Bmp: TBitmap;
  TmpFont: TFont;
  Id, Id2, AId, BId: Integer;
  R: TRect;
  S: string;
  I: Integer;
  It: TInlineEditMenuItem;

  procedure Note(const S: string);
  begin
    Lines.Add(S);
  end;

  procedure Check(Ok: Boolean; const Msg: string);
  begin
    Inc(Checks);
    if Ok then
      Lines.Add('PASS: ' + Msg)
    else
    begin
      Inc(Failures);
      Lines.Add('FAIL: ' + Msg);
    end;
  end;

  procedure CheckInt(Actual, Expected: Integer; const Name: string);
  begin
    Check(Actual = Expected, Format('%s = %d (expected %d)',
      [Name, Actual, Expected]));
  end;

  procedure CheckStr(const Actual, Expected, Name: string);
  begin
    Check(Actual = Expected, Format('%s = "%s" (expected "%s")',
      [Name, Actual, Expected]));
  end;

  procedure CheckToast(ToastId: Integer; const Name: string);
  begin
    Check(ToastId > 0, Format('%s returns ID=%d', [Name, ToastId]));
    Check(FToast.IsActive(ToastId), Format('%s IsActive(%d)', [Name, ToastId]));
  end;

begin
  FileName := AReportFile;
  if FileName = '' then
    FileName := ChangeFileExt(ParamStr(0), '.selftest.log');
  Lines := TStringList.Create;
  Failures := 0;
  Checks := 0;
  OldSilent := FSilentMode;
  FSilentMode := True;
  try
    try
      { ---------------- TStDateEdit ---------------- }
      Note('--- TStDateEdit ---');
      FDate.ReadOnly := False;
      FDate.ShowClear := True;
      FDate.ShowClearAll := True;
      FDate.SetValue('2024-02-29');
      Check(FDate.IsComplete, 'Date 2024-02-29 IsComplete');
      CheckInt(FDate.Year, 2024, 'Date.Year');
      CheckInt(FDate.Month, 2, 'Date.Month');
      CheckInt(FDate.Day, 29, 'Date.Day');
      CheckStr(FDate.DisplayText, '2024-02-29', 'Date.DisplayText');
      Check(FDate.AsDate = EncodeDate(2024, 2, 29), 'Date.AsDate read');
      FDate.AsDate := EncodeDate(2025, 1, 31);
      CheckStr(FDate.Value, '2025-01-31', 'Date.AsDate write');
      FDate.SetValue('2023-02-29');
      Check(FDate.IsEmpty, 'Date invalid 2023-02-29 -> empty');
      Check(not FDate.IsComplete, 'Date invalid IsComplete=False');
      Check(FDate.AsDate = 0, 'Date empty AsDate=0');
      FDate.SetValue('20240131');
      CheckStr(FDate.Value, '2024-01-31', 'Date SetValue 8 digits');
      FDate.SetValue('2024/03/15');
      CheckStr(FDate.Value, '2024-03-15', 'Date SetValue slash');
      FDate.Clear;
      Check(FDate.IsEmpty, 'Date.Clear IsEmpty');
      FDate.SetToday;
      Check(FDate.IsComplete, 'Date.SetToday IsComplete');
      FDate.SetValue('2024-12-31');
      FDate.TestActivate;
      FDate.StepSegment(1);
      CheckInt(FDate.Year, 2025, 'Date.StepSegment(+1) year');
      FDate.StepSegment(-1);
      CheckInt(FDate.Year, 2024, 'Date.StepSegment(-1) year');
      FDate.TestLeave;
      FDate.SetValue('2024-02-15');
      CheckInt(FDate.DayMenuCount, 29, 'Date.DayMenuCount leap Feb');
      FDate.SetValue('2023-02-15');
      CheckInt(FDate.DayMenuCount, 28, 'Date.DayMenuCount non-leap Feb');
      FDate.Clear;
      CheckInt(FDate.DayMenuCount, 31, 'Date.DayMenuCount empty month');
      FDate.YearMenuItems.Clear;
      FDate.YearMenuItems.Add.Value := 2024;
      FDate.YearMenuItems.Add.Value := 2027;
      CheckInt(FDate.YearMenuItems.Count, 2, 'Date.YearMenuItems add');
      FDate.YearMenuItems.Clear;
      CheckInt(FDate.YearMenuItems.Count, 0, 'Date.YearMenuItems clear');
      FDate.MonthMenuItems.Clear;
      FDate.MonthMenuItems.Add.Value := 6;
      CheckInt(FDate.MonthMenuItems.Count, 1, 'Date.MonthMenuItems add');
      FDate.MonthMenuItems.Clear;
      FDate.DayMenuItems.Clear;
      FDate.DayMenuItems.Add.Value := 15;
      CheckInt(FDate.DayMenuItems.Count, 1, 'Date.DayMenuItems add');
      FDate.DayMenuItems.Clear;

      Bmp := TBitmap.Create;
      try
        Bmp.Width := 260;
        Bmp.Height := 78;
        Bmp.Canvas.Brush.Color := clWhite;
        Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
        FDate.SetValue('2024-06-15');
        FDate.TestActivate;
        FDate.TestKey('2');
        FDate.TestVirtualKey(VK_RIGHT);
        FDate.TestPreset('y', 2024);
        FDate.TestPreset('m', 12);
        FDate.TestPreset('d', 31);
        CheckStr(FDate.Value, '2024-12-31', 'Date.TestPreset');
        FDate.TestSetCaret(0);
        FDate.TestSelectChar(0);
        Check(FDate.TestSlotFromPoint(10, 10) >= 0, 'Date.TestSlotFromPoint');
        Check(Length(FDate.TestHintAt(0)) > 0, 'Date.TestHintAt');
        Check(Length(CharText(FDate.TestSegmentAt(0))) > 0,
          'Date.TestSegmentAt');
        FDate.TestRealKey(VK_UP, []);
        FDate.TestMouseClick(10, 10, mbLeft);
        FDate.TestPaintTo(Bmp.Canvas);
        FDate.TestLeave;
        S := FDate.Value;
        FDate.TestActivate;
        FDate.TestKey('9');
        FDate.TestRevert;
        CheckStr(FDate.Value, S, 'Date.TestRevert restores value');
        Check(not FDate.Editing, 'Date.TestRevert leaves edit');
      finally
        Bmp.Free;
      end;
      FDate.SetValue('2026-12-28');
      FDateValueEdit.Text := FDate.Value;

      { ---------------- TStWeekEdit ---------------- }
      Note('--- TStWeekEdit ---');
      FWeek.ReadOnly := False;
      FWeek.ShowClear := True;
      FWeek.DayOfWeek := 9;
      CheckInt(FWeek.DayOfWeek, 7, 'Week.DayOfWeek clamp high');
      FWeek.DayOfWeek := -3;
      CheckInt(FWeek.DayOfWeek, 0, 'Week.DayOfWeek clamp low');
      FWeek.SetValue(SDemoWeekNameWednesday);
      CheckInt(FWeek.DayOfWeek, 3, 'Week.SetValue name');
      CheckStr(FWeek.Value, '3', 'Week.Value');
      Check(FWeek.DayName <> '', 'Week.DayName non-empty');
      FWeek.SetValue(SDemoWeekNameSunday);
      CheckInt(FWeek.DayOfWeek, 7, 'Week.SetValue Sunday');
      FWeek.DayOfWeek := 6;
      CheckStr(FWeek.Value, '6', 'Week.DayOfWeek write');
      FWeek.Clear;
      CheckInt(FWeek.DayOfWeek, 0, 'Week.Clear');
      CheckInt(ParseWeekDay('3'), 3, 'ParseWeekDay("3")');
      CheckInt(ParseWeekDay(DayCharOf(3)), 3, 'ParseWeekDay(DayCharOf(3))');
      CheckInt(ParseWeekDay(''), -1, 'ParseWeekDay("")');
      Check(DayCharOf(1) <> '', 'DayCharOf(1) non-empty');
      FWeek.WeekMenuItems.Clear;
      for I := 1 to 5 do
        FWeek.WeekMenuItems.Add.Value := I;
      CheckInt(FWeek.WeekMenuItems.Count, 5, 'Week.WeekMenuItems add');
      FWeek.WeekMenuItems.Clear;
      CheckInt(FWeek.WeekMenuItems.Count, 0, 'Week.WeekMenuItems clear');

      Bmp := TBitmap.Create;
      try
        Bmp.Width := 190;
        Bmp.Height := 78;
        Bmp.Canvas.Brush.Color := clWhite;
        Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
        FWeek.SetValue('2');
        FWeek.TestActivate;
        FWeek.TestKey('6');
        FWeek.TestVirtualKey(VK_DOWN);
        FWeek.TestPreset(5);
        CheckInt(FWeek.DayOfWeek, 5, 'Week.TestPreset');
        Check(FWeek.TestHintOf(0) <> '', 'Week.TestHintOf');
        Check(CharText(FWeek.TestSegmentAt(0)) <> '', 'Week.TestSegmentAt');
        Check(FWeek.TestSlotFromPoint(10, 10) >= 0, 'Week.TestSlotFromPoint');
        FWeek.TestMouseClick(10, 10, mbLeft);
        FWeek.TestPaintTo(Bmp.Canvas);
        FWeek.TestLeave;
        S := FWeek.Value;
        FWeek.TestActivate;
        FWeek.TestKey('1');
        FWeek.TestRevert;
        CheckStr(FWeek.Value, S, 'Week.TestRevert restores value');
        Check(not FWeek.Editing, 'Week.TestRevert leaves edit');
      finally
        Bmp.Free;
      end;
      FWeek.SetValue('3');
      FWeekValueEdit.Text := FWeek.Value;

      { ---------------- TStTimeEdit ---------------- }
      Note('--- TStTimeEdit ---');
      FTime.ReadOnly := False;
      FTime.ShowClear := True;
      FTime.ShowClearAll := True;
      FTime.SetValue('08:30:00,250');
      CheckStr(FTime.Value, '08:30:00,250', 'Time.SetValue');
      CheckInt(FTime.Hour, 8, 'Time.Hour');
      CheckInt(FTime.Minute, 30, 'Time.Minute');
      CheckInt(FTime.Second, 0, 'Time.Second');
      CheckInt(FTime.Millisecond, 250, 'Time.Millisecond');
      FTime.SetTime(99, -1, 88, 2000);
      CheckStr(FTime.Value, '23:00:59,999', 'Time.SetTime low clamp');
      FTime.SetTime(99, 99, 88, 2000);
      CheckStr(FTime.Value, '23:59:59,999', 'Time.SetTime high clamp');
      FTime.Clear;
      CheckStr(FTime.Value, '00:00:00,000', 'Time.Clear');
      FTime.SetValue('24:00:00,000');
      CheckStr(FTime.Value, '00:00:00,000', 'Time invalid resets to zero');
      FTime.SetValue('235959999');
      CheckStr(FTime.Value, '23:59:59,999', 'Time SetValue 9 digits');
      FTime.AsMilliseconds := 3723004;
      CheckStr(FTime.Value, '01:02:03,004', 'Time.AsMilliseconds write');
      CheckInt(FTime.AsMilliseconds, 3723004, 'Time.AsMilliseconds read');
      FTime.AsMilliseconds := -5;
      CheckStr(FTime.Value, '00:00:00,000', 'Time.AsMilliseconds negative');
      FTime.AsTime := 0.5;
      CheckStr(FTime.Value, '12:00:00,000', 'Time.AsTime 0.5');
      FTime.AsTime := 1.25;
      CheckStr(FTime.Value, '06:00:00,000', 'Time.AsTime 1.25');
      FTime.AsTime := -0.5;
      CheckStr(FTime.Value, '00:00:00,000', 'Time.AsTime negative');
      FTime.SetNow;
      Check((FTime.Hour >= 0) and (FTime.Hour <= 23), 'Time.SetNow hour');
      FTime.SetTime(23, 59, 58, 500);
      FTime.TestActivate;
      FTime.StepSegment(1);
      CheckInt(FTime.Hour, 0, 'Time.StepSegment(+1) wraps hour');
      FTime.TestLeave;
      FTime.HourMenuItems.Clear;
      FTime.HourMenuItems.Add.Value := 9;
      FTime.HourMenuItems.Add.Value := 18;
      CheckInt(FTime.HourMenuItems.Count, 2, 'Time.HourMenuItems add');
      FTime.HourMenuItems.Clear;
      FTime.MinuteMenuItems.Add.Value := 15;
      CheckInt(FTime.MinuteMenuItems.Count, 1, 'Time.MinuteMenuItems add');
      FTime.MinuteMenuItems.Clear;
      FTime.SecondMenuItems.Add.Value := 30;
      CheckInt(FTime.SecondMenuItems.Count, 1, 'Time.SecondMenuItems add');
      FTime.SecondMenuItems.Clear;
      FTime.MillisecondMenuItems.Add.Value := 500;
      CheckInt(FTime.MillisecondMenuItems.Count, 1, 'Time.MillisecondMenuItems add');
      FTime.MillisecondMenuItems.Clear;

      Bmp := TBitmap.Create;
      try
        Bmp.Width := 300;
        Bmp.Height := 78;
        Bmp.Canvas.Brush.Color := clWhite;
        Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
        FTime.SetTime(1, 2, 3, 4);
        FTime.TestActivate;
        FTime.TestKey('0');
        FTime.TestSetCaret(0);
        FTime.TestSelectChar(0);
        FTime.TestVirtualKey(VK_RIGHT);
        FTime.TestPreset('h', 7);
        FTime.TestPreset('m', 8);
        FTime.TestPreset('s', 9);
        FTime.TestPreset('x', 100);
        CheckStr(FTime.Value, '07:08:09,100', 'Time.TestPreset');
        Check(Length(FTime.TestHintAt(0)) > 0, 'Time.TestHintAt');
        Check(CharText(FTime.TestSegmentAt(0)) <> '', 'Time.TestSegmentAt');
        FTime.TestCharFromPoint(10, 10);
        FTime.TestCharIndexFromPoint(10);
        FTime.TestRealKey(VK_UP, []);
        FTime.TestMouseClick(10, 10, mbLeft);
        FTime.TestPaintTo(Bmp.Canvas);
        FTime.TestLeave;
        S := FTime.Value;
        FTime.TestActivate;
        FTime.TestKey('9');
        FTime.TestRevert;
        CheckStr(FTime.Value, S, 'Time.TestRevert restores value');
        Check(not FTime.Editing, 'Time.TestRevert leaves edit');
      finally
        Bmp.Free;
      end;
      FTime.SetValue('22:30:00,000');
      FTimeValueEdit.Text := FTime.Value;

      { ---------------- TInlineEdit ---------------- }
      Note('--- TInlineEdit ---');
      FInline.ReadOnly := False;
      FInline.Name := 'InlineEditDemo';
      FInline.Text := 'InlineEditDemo';
      CheckStr(FInline.Text, 'InlineEditDemo', 'Inline initial text');
      FInline.Name := 'InlineEditRenamed';
      CheckStr(FInline.Text, 'InlineEditRenamed', 'Inline follows Name');
      FInline.Text := 'Custom Text';
      FInline.Name := 'InlineEditOther';
      CheckStr(FInline.Text, 'Custom Text', 'Inline independent text');
      FInline.Text := FInline.Name;
      CheckStr(FInline.Text, 'InlineEditOther', 'Inline restores follow');
      FInline.Name := 'InlineEditDemo';
      CheckStr(FInline.Text, 'InlineEditDemo', 'Inline follows again');
      FInline.ReadOnly := True;
      FInline.BeginEdit;
      Check(not FInline.Editing, 'Inline.ReadOnly blocks BeginEdit');
      FInline.ReadOnly := False;
      FInline.Alignment := taCenter;
      Check(FInline.Alignment = taCenter, 'Inline.Alignment taCenter');
      FInline.Alignment := taRightJustify;
      Check(FInline.Alignment = taRightJustify, 'Inline.Alignment right');
      FInline.Alignment := taLeftJustify;
      Check(FInline.Alignment = taLeftJustify, 'Inline.Alignment left');
      FInline.EditColor := clYellow;
      FInline.EditBorderColor := clRed;
      Check(FInline.EditColor = clYellow, 'Inline.EditColor');
      Check(FInline.EditBorderColor = clRed, 'Inline.EditBorderColor');
      FInline.CommitText('Committed Text');
      CheckStr(FInline.Text, 'Committed Text', 'Inline.CommitText');
      Check(not FInline.Editing, 'Inline.CommitText leaves edit');
      FInline.BeginEdit;
      Check(FInline.Editing, 'Inline.BeginEdit enters edit');
      FInline.CancelEdit;
      Check(not FInline.Editing, 'Inline.CancelEdit leaves edit');
      CheckStr(FInline.Text, 'Committed Text', 'Inline.CancelEdit keeps text');
      Bmp := TBitmap.Create;
      try
        Bmp.Width := 340;
        Bmp.Height := 40;
        Bmp.Canvas.Brush.Color := clWhite;
        Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
        FInline.TestPaintTo(Bmp.Canvas);
      finally
        Bmp.Free;
      end;
      FInline.TestMouseClick(20, 10, mbLeft);
      Check(FInline.Editing, 'Inline.TestMouseClick enters edit');
      FInline.CancelEdit;
      FInline.TestRightClick(20, 10);
      Check(not FInline.Editing, 'Inline.TestRightClick label state');
      { Built-in context menu }
      FInline.ResetMenuItems;
      CheckInt(FInline.MenuItems.Count, 13, 'Inline default MenuItems count');
      Check(FInline.MenuItems[0].Command = mcUndo, 'Inline default item 0 Undo');
      Check(FInline.MenuItems[6].Command = mcSeparator, 'Inline default item 6 sep');
      Check(FInline.MenuItems[10].Command = mcInsertDirectories,
        'Inline default item 10 directories');
      Check(FInline.MenuItems[12].Command = mcClear, 'Inline default item 12 Clear');
      Check(FInline.DirectoryItems.Count > 0, 'Inline default DirectoryItems');
      FInline.BuildContextMenu(FInline.Menu);
      CheckInt(FInline.Menu.Items.Count, 13, 'Inline BuildContextMenu count');
      FInline.ShowContextMenu := False;
      Check(not FInline.ShowContextMenu, 'Inline.ShowContextMenu false');
      FInline.ShowContextMenu := True;
      Check(FInline.ShowContextMenu, 'Inline.ShowContextMenu true');

      FInline.Text := 'Hello';
      FInline.BeginEdit;
      FInline.SelectAll;
      Check(FInline.Editing, 'Inline.SelectAll enters edit');
      FInline.CancelEdit;
      FInline.InsertText(' World');
      CheckStr(FInline.EditingText, 'Hello World', 'Inline.InsertText appends');
      FInline.CancelEdit;
      FInline.Text := '';
      FInline.InsertDate;
      CheckStr(FInline.EditingText, FormatDateTime('yyyy-mm-dd', Now),
        'Inline.InsertDate');
      FInline.CancelEdit;
      FInline.Text := '';
      FInline.InsertTime;
      CheckStr(FInline.EditingText, FormatDateTime('hh:nn:ss', Now),
        'Inline.InsertTime');
      FInline.CancelEdit;
      FInline.Text := '';
      FInline.InsertDateTime;
      CheckStr(FInline.EditingText,
        FormatDateTime('yyyy-mm-dd', Now) + ' ' + FormatDateTime('hh:nn:ss', Now),
        'Inline.InsertDateTime');
      FInline.CancelEdit;
      FInline.Clear;
      CheckStr(FInline.Text, '', 'Inline.Clear label state');
      Check(FInline.IsEmpty, 'Inline.IsEmpty true');
      FInline.Text := 'CopyMe';
      FInline.CopyToClipboard;
      CheckStr(Clipboard.AsText, 'CopyMe', 'Inline.CopyToClipboard label state');
      FInline.BeginEdit;
      Check(FInline.Editing, 'Inline editing before Clear');
      FInline.Clear;
      CheckStr(FInline.EditingText, '', 'Inline.Clear edit state');
      FInline.CancelEdit;
      FInline.Text := 'MenuExec';

      { ExecuteMenuItem: default items (InsertDate = index 7) }
      FInline.ExecuteMenuItem(7);
      CheckStr(FInline.EditingText, 'MenuExec' + FormatDateTime('yyyy-mm-dd', Now),
        'Inline.ExecuteMenuItem InsertDate');
      FInline.CancelEdit;

      { Custom item at index 0 }
      It := FInline.MenuItems.Insert(0);
      It.Command := mcCustom;
      It.Caption := 'Mark';
      It.InsertText := '[] ';
      CheckInt(FInline.MenuItems.Count, 14, 'Inline MenuItems insert custom');
      FInline.Text := 'X';
      FInline.ExecuteMenuItem(0);
      CheckStr(FInline.EditingText, 'X[] ', 'Inline custom item insert');
      FInline.CancelEdit;

      { ResetMenuItems restores the default preset }
      FInline.ResetMenuItems;
      CheckInt(FInline.MenuItems.Count, 13, 'Inline.ResetMenuItems count');
      FInline.ResetDirectoryItems;
      Check(FInline.DirectoryItems.Count > 0, 'Inline.ResetDirectoryItems');
      FInline.CommitText('Committed Text');
      FInline.Name := 'InlineEditDemo';
      FInline.Text := 'InlineEditDemo';
      FInline.Alignment := taLeftJustify;
      FInline.EditColor := clWindow;
      FInline.EditBorderColor := clHighlight;
      FInlineAlignCombo.ItemIndex := AlignmentIndex(FInline.Alignment);
      FInlineTextEdit.Text := FInline.Text;

      { ---------------- TStToast properties ---------------- }
      Note('--- TStToast properties ---');
      SetToastDefaults;
      SyncToastControls;
      Check(FToast.Kind = tkInfo, 'Toast default Kind');
      CheckInt(FToast.Duration, STTOAST_DEFAULT_DURATION, 'Toast default Duration');
      FToast.Kind := tkWarning;
      Check(FToast.Kind = tkWarning, 'Toast.Kind write');
      FToast.Duration := 3500;
      CheckInt(FToast.Duration, 3500, 'Toast.Duration write');
      FToast.FadeDuration := 300;
      CheckInt(FToast.FadeDuration, 300, 'Toast.FadeDuration write');
      FToast.Animation := taSlideUp;
      Check(FToast.Animation = taSlideUp, 'Toast.Animation write');
      FToast.Position := tpBottomRight;
      Check(FToast.Position = tpBottomRight, 'Toast.Position write');
      FToast.CustomX := 120;
      CheckInt(FToast.CustomX, 120, 'Toast.CustomX write');
      FToast.CustomY := 140;
      CheckInt(FToast.CustomY, 140, 'Toast.CustomY write');
      FToast.Margin := 20;
      CheckInt(FToast.Margin, 20, 'Toast.Margin write');
      FToast.Spacing := 12;
      CheckInt(FToast.Spacing, 12, 'Toast.Spacing write');
      FToast.MaxCount := 4;
      CheckInt(FToast.MaxCount, 4, 'Toast.MaxCount write');
      FToast.Opacity := 200;
      CheckInt(FToast.Opacity, 200, 'Toast.Opacity write');
      FToast.BorderRadius := 18;
      CheckInt(FToast.BorderRadius, 18, 'Toast.BorderRadius write');
      FToast.Width := 500;
      CheckInt(FToast.Width, 500, 'Toast.Width write');
      FToast.MinWidth := 180;
      CheckInt(FToast.MinWidth, 180, 'Toast.MinWidth write');
      FToast.MinHeight := 64;
      CheckInt(FToast.MinHeight, 64, 'Toast.MinHeight write');
      FToast.ShowIcon := True;
      Check(FToast.ShowIcon, 'Toast.ShowIcon write');
      FToast.ShowCloseHint := True;
      Check(FToast.ShowCloseHint, 'Toast.ShowCloseHint write');
      FToast.CloseHintText := 'Close me';
      CheckStr(FToast.CloseHintText, 'Close me', 'Toast.CloseHintText write');
      FToast.ClickToClose := True;
      Check(FToast.ClickToClose, 'Toast.ClickToClose write');
      FToast.PauseOnHover := True;
      Check(FToast.PauseOnHover, 'Toast.PauseOnHover write');
      FToast.StayOnTop := True;
      Check(FToast.StayOnTop, 'Toast.StayOnTop write');
      FToast.AllowDuplicate := False;
      Check(not FToast.AllowDuplicate, 'Toast.AllowDuplicate write');
      FToast.SoundEnabled := True;
      Check(FToast.SoundEnabled, 'Toast.SoundEnabled write');
      FToast.Paused := True;
      Check(FToast.Paused, 'Toast.Paused write true');
      FToast.Paused := False;
      Check(not FToast.Paused, 'Toast.Paused write false');
      FToast.ShowProgress := True;
      Check(FToast.ShowProgress, 'Toast.ShowProgress write');
      FToast.ProgressColor := clYellow;
      Check(FToast.ProgressColor = clYellow, 'Toast.ProgressColor write');
      FToast.ShowCloseButton := True;
      Check(FToast.ShowCloseButton, 'Toast.ShowCloseButton write');
      FToast.UseCustomBackground := True;
      Check(FToast.UseCustomBackground, 'Toast.UseCustomBackground write');
      FToast.TextColor := clInfoBk;
      Check(FToast.TextColor = clInfoBk, 'Toast.TextColor write');
      FToast.InfoColor := TColor(RGB(10, 20, 30));
      Check(FToast.InfoColor = TColor(RGB(10, 20, 30)), 'Toast.InfoColor write');
      FToast.SuccessColor := TColor(RGB(40, 50, 60));
      Check(FToast.SuccessColor = TColor(RGB(40, 50, 60)), 'Toast.SuccessColor write');
      FToast.WarningColor := TColor(RGB(70, 80, 90));
      Check(FToast.WarningColor = TColor(RGB(70, 80, 90)), 'Toast.WarningColor write');
      FToast.ErrorColor := TColor(RGB(100, 110, 120));
      Check(FToast.ErrorColor = TColor(RGB(100, 110, 120)), 'Toast.ErrorColor write');
      FToast.BackgroundColor := clTeal;
      Check(FToast.BackgroundColor = clTeal, 'Toast.BackgroundColor write');
      TmpFont := TFont.Create;
      try
        TmpFont.Name := 'Tahoma';
        TmpFont.Size := 10;
        TmpFont.Style := [fsBold];
        FToast.Font := TmpFont;
        CheckInt(FToast.Font.Size, 10, 'Toast.Font write');
      finally
        TmpFont.Free;
      end;

      { ---------------- TStToast methods ---------------- }
      Note('--- TStToast methods ---');
      SetToastDefaults;
      SyncToastControls;
      FToast.Position := tpBottomRight;
      FToast.Duration := 3000;
      FToast.MaxCount := 6;
      FToast.ShowIcon := True;
      FToast.ShowProgress := True;
      FToast.ShowCloseButton := True;
      FToast.PauseOnHover := True;
      CheckInt(FToast.Count, 0, 'Toast initial Count');

      Id := FToast.Show('SelfTest Show');
      FLastToastId := Id;
      CheckToast(Id, 'Toast.Show');
      R := FToast.ToastBounds(Id);
      Check((R.Right > R.Left) and (R.Bottom > R.Top), 'Toast.ToastBounds non-empty');
      Check(not FToast.IsActive(999999), 'Toast.IsActive unknown ID');
      R := FToast.ToastBounds(999999);
      Check((R.Left = 0) and (R.Top = 0) and (R.Right = 0) and (R.Bottom = 0),
        'Toast.ToastBounds unknown ID = zero');

      Id := FToast.ShowEx('SelfTest ShowEx', tkSuccess, 2500);
      CheckToast(Id, 'Toast.ShowEx');
      Id := FToast.ShowWithTitle('SelfTest title', 'SelfTest body|line 2');
      CheckToast(Id, 'Toast.ShowWithTitle');
      Id := FToast.ShowAt('SelfTest ShowAt', Point(60, 60));
      CheckToast(Id, 'Toast.ShowAt(msg)');
      Id := FToast.ShowAt('SelfTest ShowAt title', 'SelfTest ShowAt body',
        Point(60, 140), tkWarning, 3000);
      CheckToast(Id, 'Toast.ShowAt(title,msg)');
      Id := FToast.Info('SelfTest Info');
      CheckToast(Id, 'Toast.Info(msg)');
      Id := FToast.Info('SelfTest Info title', 'SelfTest Info body');
      CheckToast(Id, 'Toast.Info(title,msg)');
      Id := FToast.Success('SelfTest Success');
      CheckToast(Id, 'Toast.Success(msg)');
      Id := FToast.Success('SelfTest Success title', 'SelfTest Success body');
      CheckToast(Id, 'Toast.Success(title,msg)');
      Id := FToast.Warning('SelfTest Warning');
      CheckToast(Id, 'Toast.Warning(msg)');
      Id := FToast.Warning('SelfTest Warning title', 'SelfTest Warning body');
      CheckToast(Id, 'Toast.Warning(title,msg)');
      Id := FToast.Error('SelfTest Error');
      CheckToast(Id, 'Toast.Error(msg)');
      Id := FToast.Error('SelfTest Error title', 'SelfTest Error body');
      CheckToast(Id, 'Toast.Error(title,msg)');
      Id := FToast.Persistent('SelfTest Persistent');
      CheckToast(Id, 'Toast.Persistent(msg)');
      Id := FToast.Persistent('SelfTest Persistent title', 'SelfTest body');
      CheckToast(Id, 'Toast.Persistent(title,msg)');
      Check(FToast.Count <= 6, 'Toast.MaxCount respected');

      FToast.CloseAll;
      CheckInt(FToast.Count, 0, 'Toast.CloseAll -> Count 0');
      FToast.MaxCount := 10;
      FToast.AllowDuplicate := False;
      AId := FToast.Success('SelfTest duplicate', 3000);
      BId := FToast.Success('SelfTest duplicate', 3000);
      Check(AId = BId, 'Toast.AllowDuplicate=False reuses ID');
      CheckInt(FToast.Count, 1, 'Toast.AllowDuplicate=False keeps one');
      FToast.AllowDuplicate := True;
      FToast.Close(AId);
      Check(not FToast.IsActive(AId), 'Toast.Close removes toast');

      FToast.MaxCount := 2;
      for I := 1 to 4 do
        FToast.Info('SelfTest MaxCount ' + IntToStr(I));
      Check(FToast.Count <= 2, 'Toast.MaxCount evicts oldest');
      FToast.MaxCount := 5;
      FToast.CloseAll;
      CheckInt(FToast.Count, 0, 'Toast.CloseAll second pass');

      FToast.Paused := True;
      Id := FToast.Warning('SelfTest Paused');
      CheckToast(Id, 'Toast.Paused show');
      FToast.Paused := False;
      FToast.CloseAll;

      { ---------------- Global singleton helpers ---------------- }
      Note('--- Global StToast helpers ---');
      Check(ToastManager = StToast, 'ToastManager = StToast');
      ToastShow(SMsgGlobalShow, tkInfo, 2500);
      Check(ToastManager.Count >= 1, 'ToastShow shows toast');
      Id := ToastShowTitle(SMsgGlobalTitle, SMsgGlobalBody, tkSuccess, 3000);
      FLastGlobalToastId := Id;
      Check(Id > 0, 'ToastShowTitle returns ID');
      Check(ToastManager.IsActive(Id), 'ToastShowTitle toast active');
      ToastInfo(SMsgGlobalInfo, 2500);
      ToastSuccess(SMsgGlobalSuccess, 2500);
      ToastWarning(SMsgGlobalWarning, 2500);
      ToastError(SMsgGlobalError, 2500);
      Id2 := ToastInfoTitle(SMsgGlobalInfoTitle, SMsgGlobalBodyShort, 3000);
      Check(Id2 > 0, 'ToastInfoTitle returns ID');
      Id2 := ToastSuccessTitle(SMsgGlobalSuccessTitle, SMsgGlobalBodyShort, 3000);
      Check(Id2 > 0, 'ToastSuccessTitle returns ID');
      Id2 := ToastWarningTitle(SMsgGlobalWarningTitle, SMsgGlobalBodyShort, 3000);
      Check(Id2 > 0, 'ToastWarningTitle returns ID');
      Id2 := ToastErrorTitle(SMsgGlobalErrorTitle, SMsgGlobalBodyShort, 3000);
      Check(Id2 > 0, 'ToastErrorTitle returns ID');
      ToastPersistent(SMsgGlobalPersistent, tkWarning);
      Check(ToastManager.Count > 0, 'Global toasts active');
      ToastClose(Id);
      Check(not ToastManager.IsActive(Id), 'ToastClose removes global toast');
      ToastClear;
      CheckInt(ToastManager.Count, 0, 'ToastClear -> Count 0');
    except
      on E: Exception do
      begin
        Inc(Failures);
        Lines.Add('EXCEPTION: ' + E.ClassName + ': ' + E.Message);
      end;
    end;
  finally
    FSilentMode := OldSilent;
    Lines.Insert(0, Format('RESULT: %s  checks=%d failures=%d',
      [BoolText(Failures = 0), Checks, Failures]));
    try
      Lines.SaveToFile(FileName);
    except
    end;
    Lines.Free;
  end;
  Result := Failures = 0;
end;

end.
