unit StControlsDemoDFMMain;

{ StControlsDemoDFMMain.pas
  Detailed DFM-based demo for the StControls package:
  TStDateEdit, TStWeekEdit, TStTimeEdit, TInlineEdit and TStToast.

  Design-time / run-time split:
    * EVERY control, menu, timer and non-visual component (including both
      TStToast instances) is declared in StControlsDemoDFMMain.dfm. This
      unit never creates a component at run time.
    * All properties are assigned or modified in code (FormCreate and the
      event handlers below), and every published property, public method
      and event of the five components is exercised.
    * The DFM is plain ASCII and uses only properties common to Delphi 7
      and Delphi 13; localized captions are applied in code from
      StControlsDemoDFMText.pas (Unicode code points / GBK bytes).

  Command line self test:
    StControlsDemoDFM.exe --selftest [report-file] }

interface

{$IF RTLVersion >= 23.0}
uses
  Winapi.Windows, Winapi.Messages,
  System.SysUtils, System.Classes, System.Types, System.UITypes,
  Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Menus, Vcl.Clipbrd,
  StConsts, StDateEdit, StWeekEdit, StTimeEdit, InlineEdit_vcl,
  StToastManager, StControlsDemoDFMText;
{$ELSE}
uses
  Windows, Messages,
  SysUtils, Classes, Types,
  Controls, Forms, Graphics, StdCtrls,
  ExtCtrls, ComCtrls, Menus, Clipbrd,
  StConsts, StDateEdit, StWeekEdit, StTimeEdit, InlineEdit_vcl,
  StToastManager, StControlsDemoDFMText;
{$IFEND}

const
  { Tags of the TStToast integer property editors (same tags in the DFM) }
  ED_DURATION   = 510;
  ED_FADE       = 511;
  ED_MAXCOUNT   = 512;
  ED_CUSTOMX    = 513;
  ED_CUSTOMY    = 514;
  ED_MARGIN     = 515;
  ED_SPACING    = 516;
  ED_WIDTH      = 517;
  ED_MINWIDTH   = 518;
  ED_MINHEIGHT  = 519;
  ED_OPACITY    = 520;
  ED_RADIUS     = 521;

type
  TStControlsDemoDFMForm = class(TForm)
    PnlHeader: TPanel;
    LblTitle: TLabel;
    LblSub: TLabel;
    PnlLog: TPanel;
    PnlLogHead: TPanel;
    LblLogTitle: TLabel;
    BtnLogClear: TButton;
    MemoLog: TMemo;
    PageMain: TPageControl;
    TabDate: TTabSheet;
    PnlDatePrev: TPanel;
    LblDateTitle: TLabel;
    LblDateHint: TLabel;
    PnlDateCard: TPanel;
    LblDateMainCap: TLabel;
    StDateMain: TStDateEdit;
    LblDateSecondCap: TLabel;
    StDateSecond: TStDateEdit;
    LblDateStatusTitle: TLabel;
    LblDateStatus: TLabel;
    LblDateNote: TLabel;
    ScrollDate: TScrollBox;
    LblDateSecProps: TLabel;
    ChkDateReadOnly: TCheckBox;
    ChkDateShowClear: TCheckBox;
    ChkDateShowClearAll: TCheckBox;
    LblDateValue: TLabel;
    EdDateValue: TEdit;
    BtnDateValueApply: TButton;
    BtnDateSetLeap: TButton;
    BtnDateSetInvalid: TButton;
    BtnDateSetDigits: TButton;
    BtnDateAsDate: TButton;
    BtnDateAsDateZero: TButton;
    LblDateSecCollections: TLabel;
    BtnDateYearItems: TButton;
    BtnDateMonthItems: TButton;
    BtnDateDayItems: TButton;
    LblDateSecMethods: TLabel;
    BtnDateSetToday: TButton;
    BtnDateClear: TButton;
    BtnDateStepPlus: TButton;
    BtnDateStepMinus: TButton;
    BtnDateDayCount: TButton;
    LblDateSecTests: TLabel;
    BtnDateRunTests: TButton;
    BtnDateTestActivate: TButton;
    BtnDateTestSetCaret: TButton;
    BtnDateTestSelectChar: TButton;
    BtnDateTestKey: TButton;
    BtnDateTestVirtualKey: TButton;
    BtnDateTestPreset: TButton;
    BtnDateTestLeave: TButton;
    BtnDateTestRevert: TButton;
    BtnDateTestHintAt: TButton;
    BtnDateTestSegmentAt: TButton;
    BtnDateTestSlotFromPoint: TButton;
    BtnDateTestRealKey: TButton;
    BtnDateTestMouseClick: TButton;
    BtnDateTestPaintTo: TButton;
    TabWeek: TTabSheet;
    PnlWeekPrev: TPanel;
    LblWeekTitle: TLabel;
    LblWeekHint: TLabel;
    PnlWeekCard: TPanel;
    LblWeekMainCap: TLabel;
    StWeekMain: TStWeekEdit;
    LblWeekSecondCap: TLabel;
    StWeekSecond: TStWeekEdit;
    LblWeekStatusTitle: TLabel;
    LblWeekStatus: TLabel;
    LblWeekNote: TLabel;
    ScrollWeek: TScrollBox;
    LblWeekSecProps: TLabel;
    ChkWeekReadOnly: TCheckBox;
    ChkWeekShowClear: TCheckBox;
    LblWeekValue: TLabel;
    EdWeekValue: TEdit;
    BtnWeekValueApply: TButton;
    BtnWeekSetMonday: TButton;
    BtnWeekSetSunday: TButton;
    BtnWeekDay6: TButton;
    BtnWeekDay0: TButton;
    BtnWeekParse: TButton;
    LblWeekSecCollections: TLabel;
    BtnWeekItemsToggle: TButton;
    LblWeekSecMethods: TLabel;
    BtnWeekClear: TButton;
    LblWeekSecTests: TLabel;
    BtnWeekRunTests: TButton;
    BtnWeekTestActivate: TButton;
    BtnWeekTestKey: TButton;
    BtnWeekTestVirtualKey: TButton;
    BtnWeekTestPreset: TButton;
    BtnWeekTestLeave: TButton;
    BtnWeekTestRevert: TButton;
    BtnWeekTestMouseClick: TButton;
    BtnWeekTestPaintTo: TButton;
    BtnWeekTestHintOf: TButton;
    BtnWeekTestSlotFromPoint: TButton;
    BtnWeekTestSegmentAt: TButton;
    TabTime: TTabSheet;
    PnlTimePrev: TPanel;
    LblTimeTitle: TLabel;
    LblTimeHint: TLabel;
    PnlTimeCard: TPanel;
    LblTimeMainCap: TLabel;
    StTimeMain: TStTimeEdit;
    LblTimeSecondCap: TLabel;
    StTimeSecond: TStTimeEdit;
    LblTimeStatusTitle: TLabel;
    LblTimeStatus: TLabel;
    LblTimeNote: TLabel;
    ScrollTime: TScrollBox;
    LblTimeSecProps: TLabel;
    ChkTimeReadOnly: TCheckBox;
    ChkTimeShowClear: TCheckBox;
    ChkTimeShowClearAll: TCheckBox;
    LblTimeValue: TLabel;
    EdTimeValue: TEdit;
    BtnTimeValueApply: TButton;
    BtnTimeSet0830: TButton;
    BtnTimeSet2359: TButton;
    BtnTimeAsMs: TButton;
    BtnTimeAsTime: TButton;
    BtnTimeAsTimeZero: TButton;
    LblTimeSecCollections: TLabel;
    BtnTimeHourItems: TButton;
    BtnTimeMinuteItems: TButton;
    BtnTimeSecondItems: TButton;
    BtnTimeMsItems: TButton;
    LblTimeSecMethods: TLabel;
    BtnTimeSetTime: TButton;
    BtnTimeSetNow: TButton;
    BtnTimeClear: TButton;
    BtnTimeStepPlus: TButton;
    BtnTimeStepMinus: TButton;
    LblTimeSecTests: TLabel;
    BtnTimeRunTests: TButton;
    BtnTimeTestActivate: TButton;
    BtnTimeTestSetCaret: TButton;
    BtnTimeTestSelectChar: TButton;
    BtnTimeTestKey: TButton;
    BtnTimeTestVirtualKey: TButton;
    BtnTimeTestPreset: TButton;
    BtnTimeTestLeave: TButton;
    BtnTimeTestRevert: TButton;
    BtnTimeTestHintAt: TButton;
    BtnTimeTestSegmentAt: TButton;
    BtnTimeTestCharFromPoint: TButton;
    BtnTimeTestCharIndexFromPoint: TButton;
    BtnTimeTestRealKey: TButton;
    BtnTimeTestMouseClick: TButton;
    BtnTimeTestPaintTo: TButton;
    TabInline: TTabSheet;
    PnlInlinePrev: TPanel;
    LblInlineTitle: TLabel;
    LblInlineHint: TLabel;
    PnlInlineCard: TPanel;
    LblInlineMainCap: TLabel;
    InlineEditDemo: TInlineEdit;
    LblInlineSecondCap: TLabel;
    InlineSecond: TInlineEdit;
    LblInlineStatusTitle: TLabel;
    LblInlineStatus: TLabel;
    LblInlineNote: TLabel;
    ScrollInline: TScrollBox;
    LblInlineSecProps: TLabel;
    ChkInlineReadOnly: TCheckBox;
    LblInlineAlignment: TLabel;
    CboInlineAlign: TComboBox;
    LblInlineText: TLabel;
    EdInlineText: TEdit;
    BtnInlineTextApply: TButton;
    BtnInlineTextName: TButton;
    BtnInlineToggleName: TButton;
    BtnInlineEditColor: TButton;
    BtnInlineBorderColor: TButton;
    LblInlineSecMethods: TLabel;
    BtnInlineBegin: TButton;
    BtnInlineCancel: TButton;
    BtnInlineCommit: TButton;
    LblInlineSecTests: TLabel;
    BtnInlineTestClick: TButton;
    BtnInlineTestPaint: TButton;
    BtnInlineTestRight: TButton;
    LblInlineSecMenu: TLabel;
    ChkInlineShowMenu: TCheckBox;
    BtnInlineInsertDate: TButton;
    BtnInlineInsertTime: TButton;
    BtnInlineSelectAll: TButton;
    BtnInlineCopy: TButton;
    BtnInlineClear: TButton;
    BtnInlineToggleCustom: TButton;
    BtnInlinePopupMenu: TButton;
    BtnInlineBuildMenu: TButton;
    BtnInlineResetMenu: TButton;
    TabToast: TTabSheet;
    PnlToastPrev: TPanel;
    LblToastTitle: TLabel;
    LblToastHint: TLabel;
    LblToastStatusTitle: TLabel;
    LblToastStatus: TLabel;
    LblToastNote: TLabel;
    PageToast: TPageControl;
    TabToastProps: TTabSheet;
    ScrollToastProps: TScrollBox;
    LblToastSecBasic: TLabel;
    LblToastKind: TLabel;
    CboToastKind: TComboBox;
    LblToastAnim: TLabel;
    CboToastAnim: TComboBox;
    LblToastDuration: TLabel;
    EdToastDuration: TEdit;
    LblToastFade: TLabel;
    EdToastFade: TEdit;
    LblToastMaxCount: TLabel;
    EdToastMaxCount: TEdit;
    ChkToastAllowDuplicate: TCheckBox;
    ChkToastSound: TCheckBox;
    ChkToastPaused: TCheckBox;
    ChkToastPauseOnHover: TCheckBox;
    ChkToastClickToClose: TCheckBox;
    ChkToastStayOnTop: TCheckBox;
    LblToastSecLayout: TLabel;
    LblToastPosition: TLabel;
    CboToastPosition: TComboBox;
    LblToastCustomX: TLabel;
    EdToastCustomX: TEdit;
    LblToastCustomY: TLabel;
    EdToastCustomY: TEdit;
    LblToastMargin: TLabel;
    EdToastMargin: TEdit;
    LblToastSpacing: TLabel;
    EdToastSpacing: TEdit;
    LblToastWidth: TLabel;
    EdToastWidth: TEdit;
    LblToastMinWidth: TLabel;
    EdToastMinWidth: TEdit;
    LblToastMinHeight: TLabel;
    EdToastMinHeight: TEdit;
    LblToastOpacity: TLabel;
    EdToastOpacity: TEdit;
    LblToastRadius: TLabel;
    EdToastBorderRadius: TEdit;
    LblToastSecLook: TLabel;
    ChkToastShowIcon: TCheckBox;
    ChkToastShowProgress: TCheckBox;
    ChkToastShowCloseButton: TCheckBox;
    ChkToastShowCloseHint: TCheckBox;
    ChkToastUseCustomBg: TCheckBox;
    LblToastCloseHint: TLabel;
    EdToastCloseHint: TEdit;
    BtnToastCloseHintApply: TButton;
    BtnToastColorProgress: TButton;
    BtnToastColorText: TButton;
    BtnToastColorInfo: TButton;
    BtnToastColorSuccess: TButton;
    BtnToastColorWarning: TButton;
    BtnToastColorError: TButton;
    BtnToastColorBg: TButton;
    BtnToastFontCycle: TButton;
    BtnToastResetDefaults: TButton;
    LblToastIntHint: TLabel;
    TabToastMethods: TTabSheet;
    ScrollToastMethods: TScrollBox;
    LblToastSecShow: TLabel;
    BtnToastShow: TButton;
    BtnToastShowEx: TButton;
    BtnToastShowWithTitle: TButton;
    BtnToastShowAtMsg: TButton;
    BtnToastShowAtTitle: TButton;
    BtnToastInfoMsg: TButton;
    BtnToastInfoTitle: TButton;
    BtnToastSuccessMsg: TButton;
    BtnToastSuccessTitle: TButton;
    BtnToastWarningMsg: TButton;
    BtnToastWarningTitle: TButton;
    BtnToastErrorMsg: TButton;
    BtnToastErrorTitle: TButton;
    BtnToastPersistentMsg: TButton;
    BtnToastPersistentTitle: TButton;
    LblToastSecCtl: TLabel;
    BtnToastCloseLast: TButton;
    BtnToastCloseAll: TButton;
    BtnToastIsActive: TButton;
    BtnToastBounds: TButton;
    BtnToastCount: TButton;
    BtnToastAltShow: TButton;
    LblToastSecPresets: TLabel;
    BtnToastPresetSuccess: TButton;
    BtnToastPresetError: TButton;
    BtnToastPresetCompact: TButton;
    LblToastEventsHint: TLabel;
    TabToastGlobal: TTabSheet;
    ScrollToastGlobal: TScrollBox;
    LblToastSecGlobalSingleton: TLabel;
    LblGToastNote: TLabel;
    BtnGToastConfig: TButton;
    LblToastSecGlobalShow: TLabel;
    BtnGToastShow: TButton;
    BtnGToastShowTitle: TButton;
    BtnGToastInfo: TButton;
    BtnGToastSuccess: TButton;
    BtnGToastWarning: TButton;
    BtnGToastError: TButton;
    BtnGToastInfoTitle: TButton;
    BtnGToastSuccessTitle: TButton;
    BtnGToastWarningTitle: TButton;
    BtnGToastErrorTitle: TButton;
    BtnGToastPersistent: TButton;
    LblToastSecGlobalCtl: TLabel;
    BtnGToastClose: TButton;
    BtnGToastClear: TButton;
    ToastMain: TStToast;
    ToastAlt: TStToast;
    UiTimer: TTimer;
    procedure FormCreate(Sender: TObject);
  private
    FSilentMode: Boolean;
    FLoading: Boolean;
    FLastToastId: Integer;
    FLastGlobalToastId: Integer;
    FFontStep: Integer;
    FInlineCustomAdded: Boolean;

    procedure ApplyLocalization;
    procedure ApplyStyles;
    procedure SetInitialValues;
    procedure BindEvents;
    procedure BindCommonEvents;
    procedure WireComponentEvents;

    procedure SyncToastControls;
    procedure SetToastDefaults;
    function  ToastIntPropName(ATag: Integer): string;
    function  GetToastIntProp(ATag: Integer): Integer;
    function  SetToastIntProp(ATag, AValue: Integer;
      var AApplied: Integer): Boolean;
    procedure ApplyToastIntEdit(AEdit: TEdit);
    procedure TrackToast(AId: Integer; const ADesc: string);

    procedure RunDateTests;
    procedure RunWeekTests;
    procedure RunTimeTests;

    { dispatchers driven by the Tag property set in the DFM }
    procedure CmdClick(Sender: TObject);
    procedure OptClick(Sender: TObject);
    procedure CboChange(Sender: TObject);
    procedure ToastIntEditExit(Sender: TObject);
    procedure ToastIntEditKeyPress(Sender: TObject; var Key: Char);

    { component events bound in code }
    procedure DateChange(Sender: TObject);
    procedure DateMenuPopup(Sender: TObject; Menu: TPopupMenu;
      X, Y: Integer; var Handled: Boolean);
    procedure WeekChange(Sender: TObject);
    procedure WeekMenuPopup(Sender: TObject; Menu: TPopupMenu;
      X, Y: Integer; var Handled: Boolean);
    procedure TimeChange(Sender: TObject);
    procedure TimeMenuPopup(Sender: TObject; Menu: TPopupMenu;
      X, Y: Integer; var Handled: Boolean);
    procedure InlineChange(Sender: TObject);
    procedure InlineCommit(Sender: TObject; const NewText: string);
    procedure InlineMenuItemClick(Sender: TObject; Index: Integer;
      var Handled: Boolean);
    procedure ToastShowEvent(Sender: TObject; AToastId: Integer);
    procedure ToastClickEvent(Sender: TObject; AToastId: Integer;
      AButton: TMouseButton);
    procedure ToastCloseEvent(Sender: TObject; AToastId: Integer);
    procedure UiTimerTick(Sender: TObject);

    procedure CommonClick(Sender: TObject);
    procedure CommonDblClick(Sender: TObject);
    procedure CommonEnter(Sender: TObject);
    procedure CommonExit(Sender: TObject);
{$IF RTLVersion >= 18.0}
    procedure CommonMouseEnter(Sender: TObject);
    procedure CommonMouseLeave(Sender: TObject);
{$IFEND}

    procedure LogEvent(const AMsg: string);
    procedure UpdateAllStatus;
    function  DateStatusText: string;
    function  WeekStatusText: string;
    function  TimeStatusText: string;
    function  InlineStatusText: string;
    function  ToastStatusText: string;
  public
    function RunSelfTest(const AReportFile: string): Boolean;
  end;

var
  { Interface-level form variable: the Delphi IDE form designer resolves
    the form through this variable when opening the project, and
    Application.CreateForm assigns the DFM-streamed instance to it.
    Do not remove it, and keep the unit name different from this
    identifier (a unit and a variable cannot share one name). }
  StControlsDemoDFMForm: TStControlsDemoDFMForm;

implementation

{$R *.dfm}

const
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

{ ---------------------------------------------------------------------------
  Form creation - properties are assigned here, components come from the DFM
  --------------------------------------------------------------------------- }

procedure TStControlsDemoDFMForm.FormCreate(Sender: TObject);
begin
  FSilentMode := SameText(ParamStr(1), '--selftest');
  FLoading := True;
  try
    Application.Title := SDemoAppTitleDFM;
    Font.Name := 'Microsoft YaHei UI';
    Font.Size := 9;
    ApplyLocalization;
    ApplyStyles;
    SetInitialValues;
    BindEvents;
    WireComponentEvents;
    SyncToastControls;
    UpdateAllStatus;
    if not FSilentMode then
      LogEvent(SDemoLogReadyDFM);
  finally
    FLoading := False;
  end;
end;

procedure TStControlsDemoDFMForm.ApplyLocalization;
begin
  Caption := SDemoAppTitleDFM;
  LblTitle.Caption := SDemoAppTitleDFM;
  LblSub.Caption := SDemoAppSubtitleDFM;
  LblLogTitle.Caption := SDemoLogTitle;
  BtnLogClear.Caption := SDemoLogClear;

  TabDate.Caption := SDemoTabDate;
  TabWeek.Caption := SDemoTabWeek;
  TabTime.Caption := SDemoTabTime;
  TabInline.Caption := SDemoTabInline;
  TabToast.Caption := SDemoTabToast;

  LblDateTitle.Caption := SDemoDateTitle;
  LblDateHint.Caption := SDemoHintDate;
  LblDateStatusTitle.Caption := SDemoStatusTitle;
  LblDateSecondCap.Caption := 'StDateSecond - ' + SDemoSecondInstance;
  LblDateNote.Caption := SDemoNoteDFM + ' ' + SDemoNoteCommon;
  LblDateSecProps.Caption := SDemoSectionProps;
  LblDateSecCollections.Caption := SDemoSectionCollections;
  LblDateSecMethods.Caption := SDemoSectionMethods;
  LblDateSecTests.Caption := SDemoSectionTests;

  LblWeekTitle.Caption := SDemoWeekTitle;
  LblWeekHint.Caption := SDemoHintWeek;
  LblWeekStatusTitle.Caption := SDemoStatusTitle;
  LblWeekSecondCap.Caption := 'StWeekSecond - ' + SDemoSecondInstance;
  LblWeekNote.Caption := SDemoNoteDFM + ' ' + SDemoNoteCommon;
  LblWeekSecProps.Caption := SDemoSectionProps;
  LblWeekSecCollections.Caption := SDemoSectionCollections;
  LblWeekSecMethods.Caption := SDemoSectionMethods;
  LblWeekSecTests.Caption := SDemoSectionTests;

  LblTimeTitle.Caption := SDemoTimeTitle;
  LblTimeHint.Caption := SDemoHintTime;
  LblTimeStatusTitle.Caption := SDemoStatusTitle;
  LblTimeSecondCap.Caption := 'StTimeSecond - ' + SDemoSecondInstance;
  LblTimeNote.Caption := SDemoNoteDFM + ' ' + SDemoNoteCommon;
  LblTimeSecProps.Caption := SDemoSectionProps;
  LblTimeSecCollections.Caption := SDemoSectionCollections;
  LblTimeSecMethods.Caption := SDemoSectionMethods;
  LblTimeSecTests.Caption := SDemoSectionTests;

  LblInlineTitle.Caption := SDemoInlineTitle;
  LblInlineHint.Caption := SDemoHintInline;
  LblInlineStatusTitle.Caption := SDemoStatusTitle;
  LblInlineSecondCap.Caption := 'InlineSecond - ' + SDemoSecondInstance;
  LblInlineNote.Caption := SDemoNoteDFM + ' ' + SDemoNoteInline;
  LblInlineSecProps.Caption := SDemoSectionProps;
  LblInlineSecMethods.Caption := SDemoSectionMethods;
  LblInlineSecTests.Caption := SDemoSectionTests;
  LblInlineSecMenu.Caption := 'Context menu';

  LblToastTitle.Caption := SDemoToastTitle;
  LblToastHint.Caption := SDemoHintToast;
  LblToastStatusTitle.Caption := SDemoStatusTitle;
  LblToastNote.Caption := SDemoNoteDFM + ' ' + SDemoNoteToastEvents;
  TabToastProps.Caption := SDemoToastPropsTab;
  TabToastMethods.Caption := SDemoToastMethodsTab;
  TabToastGlobal.Caption := SDemoToastGlobalTab;
  LblToastSecBasic.Caption := SDemoSectionBehavior;
  LblToastSecLayout.Caption := SDemoSectionLayout;
  LblToastSecLook.Caption := SDemoSectionAppearance;
  LblToastIntHint.Caption := SDemoToastIntHint;
  LblToastSecShow.Caption := SDemoSectionShow;
  LblToastSecCtl.Caption := SDemoSectionControl;
  LblToastSecPresets.Caption := SDemoSectionPresets;
  LblToastEventsHint.Caption := SDemoNoteToastEvents;
  LblToastSecGlobalSingleton.Caption := SDemoSectionGlobalSingleton;
  LblGToastNote.Caption := SDemoNoteToastGlobal;
  LblToastSecGlobalShow.Caption := SDemoSectionGlobalShow;
  LblToastSecGlobalCtl.Caption := SDemoSectionGlobalControl;
end;

procedure TStControlsDemoDFMForm.ApplyStyles;
var
  I: Integer;
  C: TComponent;

  procedure StyleSection(L: TLabel);
  begin
    L.ParentFont := False;
    L.Font.Name := 'Microsoft YaHei UI';
    L.Font.Size := 10;
    L.Font.Style := [fsBold];
    L.Font.Color := TColor(RGB(31, 78, 121));
  end;

  procedure StylePreview(LTitle, LHint, LStatusTitle, LStatus, LNote: TLabel);
  begin
    LTitle.ParentFont := False;
    LTitle.Font.Name := 'Microsoft YaHei UI';
    LTitle.Font.Size := 11;
    LTitle.Font.Style := [fsBold];
    LTitle.Font.Color := TColor(RGB(31, 78, 121));

    LHint.ParentFont := False;
    LHint.Font.Name := 'Microsoft YaHei UI';
    LHint.Font.Size := 8;
    LHint.Font.Color := TColor(RGB(84, 98, 112));

    LStatusTitle.ParentFont := False;
    LStatusTitle.Font.Name := 'Microsoft YaHei UI';
    LStatusTitle.Font.Size := 9;
    LStatusTitle.Font.Style := [fsBold];
    LStatusTitle.Font.Color := TColor(RGB(31, 78, 121));

    LStatus.ParentFont := False;
    LStatus.Font.Name := 'Consolas';
    LStatus.Font.Size := 9;
    LStatus.Font.Color := TColor(RGB(40, 50, 60));

    LNote.ParentFont := False;
    LNote.Font.Name := 'Microsoft YaHei UI';
    LNote.Font.Size := 8;
    LNote.Font.Color := TColor(RGB(110, 120, 130));
  end;

begin
  for I := 0 to ComponentCount - 1 do
  begin
    C := Components[I];
    if C is TLabel then
      TLabel(C).Transparent := True;
  end;

  PnlHeader.ParentBackground := False;
  PnlHeader.Color := TColor(RGB(31, 78, 121));
  LblTitle.ParentFont := False;
  LblTitle.Font.Name := 'Microsoft YaHei UI';
  LblTitle.Font.Size := 15;
  LblTitle.Font.Style := [fsBold];
  LblTitle.Font.Color := clWhite;
  LblSub.ParentFont := False;
  LblSub.Font.Name := 'Microsoft YaHei UI';
  LblSub.Font.Size := 9;
  LblSub.Font.Color := TColor(RGB(205, 222, 240));

  PnlLog.ParentBackground := False;
  PnlLog.Color := clWhite;
  PnlLogHead.ParentBackground := False;
  PnlLogHead.Color := TColor(RGB(228, 236, 246));
  BtnLogClear.Anchors := [akTop, akRight];
  LblLogTitle.ParentFont := False;
  LblLogTitle.Font.Name := 'Microsoft YaHei UI';
  LblLogTitle.Font.Size := 9;
  LblLogTitle.Font.Style := [fsBold];
  LblLogTitle.Font.Color := TColor(RGB(31, 78, 121));
  MemoLog.ParentFont := False;
  MemoLog.Font.Name := 'Consolas';
  MemoLog.Font.Size := 9;

  PnlDatePrev.ParentBackground := False;
  PnlDatePrev.Color := TColor(RGB(246, 248, 251));
  PnlDateCard.ParentBackground := False;
  PnlDateCard.Color := clWhite;
  PnlWeekPrev.ParentBackground := False;
  PnlWeekPrev.Color := TColor(RGB(246, 248, 251));
  PnlWeekCard.ParentBackground := False;
  PnlWeekCard.Color := clWhite;
  PnlTimePrev.ParentBackground := False;
  PnlTimePrev.Color := TColor(RGB(246, 248, 251));
  PnlTimeCard.ParentBackground := False;
  PnlTimeCard.Color := clWhite;
  PnlInlinePrev.ParentBackground := False;
  PnlInlinePrev.Color := TColor(RGB(246, 248, 251));
  PnlInlineCard.ParentBackground := False;
  PnlInlineCard.Color := clWhite;
  PnlToastPrev.ParentBackground := False;
  PnlToastPrev.Color := TColor(RGB(246, 248, 251));

  StylePreview(LblDateTitle, LblDateHint, LblDateStatusTitle, LblDateStatus, LblDateNote);
  StylePreview(LblWeekTitle, LblWeekHint, LblWeekStatusTitle, LblWeekStatus, LblWeekNote);
  StylePreview(LblTimeTitle, LblTimeHint, LblTimeStatusTitle, LblTimeStatus, LblTimeNote);
  StylePreview(LblInlineTitle, LblInlineHint, LblInlineStatusTitle, LblInlineStatus, LblInlineNote);
  StylePreview(LblToastTitle, LblToastHint, LblToastStatusTitle, LblToastStatus, LblToastNote);

  StyleSection(LblDateSecProps);
  StyleSection(LblDateSecCollections);
  StyleSection(LblDateSecMethods);
  StyleSection(LblDateSecTests);
  StyleSection(LblWeekSecProps);
  StyleSection(LblWeekSecCollections);
  StyleSection(LblWeekSecMethods);
  StyleSection(LblWeekSecTests);
  StyleSection(LblTimeSecProps);
  StyleSection(LblTimeSecCollections);
  StyleSection(LblTimeSecMethods);
  StyleSection(LblTimeSecTests);
  StyleSection(LblInlineSecProps);
  StyleSection(LblInlineSecMethods);
  StyleSection(LblInlineSecTests);
  StyleSection(LblInlineSecMenu);
  StyleSection(LblToastSecBasic);
  StyleSection(LblToastSecLayout);
  StyleSection(LblToastSecLook);
  StyleSection(LblToastSecShow);
  StyleSection(LblToastSecCtl);
  StyleSection(LblToastSecPresets);
  StyleSection(LblToastSecGlobalSingleton);
  StyleSection(LblToastSecGlobalShow);
  StyleSection(LblToastSecGlobalCtl);
end;

procedure TStControlsDemoDFMForm.SetInitialValues;
begin
  { ---- TStDateEdit -- main instance + read-only second instance ---- }
  StDateMain.Value := '2026-12-28';
  StDateMain.ReadOnly := False;
  StDateMain.ShowClear := True;
  StDateMain.ShowClearAll := True;
  StDateSecond.Value := '2024-02-29';
  StDateSecond.ReadOnly := True;
  StDateSecond.ShowClear := False;
  StDateSecond.ShowClearAll := False;
  ChkDateReadOnly.Checked := StDateMain.ReadOnly;
  ChkDateShowClear.Checked := StDateMain.ShowClear;
  ChkDateShowClearAll.Checked := StDateMain.ShowClearAll;
  EdDateValue.Text := StDateMain.Value;

  { ---- TStWeekEdit ---- }
  StWeekMain.Value := '3';
  StWeekMain.ReadOnly := False;
  StWeekMain.ShowClear := True;
  StWeekSecond.Value := '7';
  StWeekSecond.ReadOnly := True;
  StWeekSecond.ShowClear := False;
  ChkWeekReadOnly.Checked := StWeekMain.ReadOnly;
  ChkWeekShowClear.Checked := StWeekMain.ShowClear;
  EdWeekValue.Text := StWeekMain.Value;

  { ---- TStTimeEdit ---- }
  StTimeMain.Value := '22:30:00,000';
  StTimeMain.ReadOnly := False;
  StTimeMain.ShowClear := True;
  StTimeMain.ShowClearAll := True;
  StTimeSecond.Value := '08:30:00,250';
  StTimeSecond.ReadOnly := True;
  StTimeSecond.ShowClear := False;
  StTimeSecond.ShowClearAll := False;
  ChkTimeReadOnly.Checked := StTimeMain.ReadOnly;
  ChkTimeShowClear.Checked := StTimeMain.ShowClear;
  ChkTimeShowClearAll.Checked := StTimeMain.ShowClearAll;
  EdTimeValue.Text := StTimeMain.Value;

  { ---- TInlineEdit -- InlineEditDemo keeps Text following Name ---- }
  InlineEditDemo.Alignment := taLeftJustify;
  InlineEditDemo.EditColor := clWindow;
  InlineEditDemo.EditBorderColor := clHighlight;
  InlineEditDemo.ReadOnly := False;
  InlineSecond.Text := 'Right aligned';
  InlineSecond.Alignment := taRightJustify;
  InlineSecond.EditColor := clInfoBk;
  InlineSecond.EditBorderColor := clRed;
  InlineSecond.ReadOnly := True;
  CboInlineAlign.ItemIndex := 0;
  InlineEditDemo.ShowContextMenu := True;
  ChkInlineReadOnly.Checked := InlineEditDemo.ReadOnly;
  ChkInlineShowMenu.Checked := InlineEditDemo.ShowContextMenu;
  EdInlineText.Text := InlineEditDemo.Text;

  { ---- TStToast: ToastMain (controlled by the UI) ---- }
  ToastMain.Kind := tkInfo;
  ToastMain.Duration := 3000;
  ToastMain.FadeDuration := STTOAST_DEFAULT_FADE;
  ToastMain.Animation := taFade;
  ToastMain.Position := tpBottomRight;
  ToastMain.CustomX := 100;
  ToastMain.CustomY := 100;
  ToastMain.Margin := STTOAST_DEFAULT_MARGIN;
  ToastMain.Spacing := STTOAST_DEFAULT_SPACING;
  ToastMain.MaxCount := STTOAST_DEFAULT_MAXCOUNT;
  ToastMain.Opacity := STTOAST_DEFAULT_ALPHA;
  ToastMain.BorderRadius := STTOAST_DEFAULT_RADIUS;
  ToastMain.Width := STTOAST_DEFAULT_WIDTH;
  ToastMain.MinWidth := STTOAST_DEFAULT_MINWIDTH;
  ToastMain.MinHeight := STTOAST_DEFAULT_HEIGHT;
  ToastMain.ShowIcon := True;
  ToastMain.ShowCloseHint := False;
  ToastMain.CloseHintText := StToastCloseHint;
  ToastMain.ClickToClose := False;
  ToastMain.PauseOnHover := True;
  ToastMain.StayOnTop := False;
  ToastMain.AllowDuplicate := True;
  ToastMain.SoundEnabled := False;
  ToastMain.Paused := False;
  ToastMain.ShowProgress := True;
  ToastMain.ProgressColor := clWhite;
  ToastMain.ShowCloseButton := True;
  ToastMain.UseCustomBackground := False;
  ToastMain.TextColor := clWhite;
  ToastMain.InfoColor := TColor(RGB(45, 118, 210));
  ToastMain.SuccessColor := TColor(RGB(34, 158, 96));
  ToastMain.WarningColor := TColor(RGB(224, 146, 24));
  ToastMain.ErrorColor := TColor(RGB(214, 62, 62));
  ToastMain.BackgroundColor := clBlue;
  ToastMain.Font.Name := 'Tahoma';
  ToastMain.Font.Size := 11;
  ToastMain.Font.Style := [fsBold];
  ToastMain.Font.Color := clWhite;

  { ---- TStToast: ToastAlt -- second DFM instance with its own config ---- }
  ToastAlt.Kind := tkSuccess;
  ToastAlt.Duration := 2200;
  ToastAlt.Animation := taSlideRight;
  ToastAlt.Position := tpTopLeft;
  ToastAlt.Margin := 16;
  ToastAlt.Spacing := 8;
  ToastAlt.MaxCount := 3;
  ToastAlt.BorderRadius := 14;
  ToastAlt.Width := 340;
  ToastAlt.ShowIcon := True;
  ToastAlt.ShowCloseButton := True;
  ToastAlt.PauseOnHover := True;
  ToastAlt.ClickToClose := True;
  ToastAlt.AllowDuplicate := True;
  ToastAlt.ProgressColor := clWhite;
  ToastAlt.TextColor := clWhite;
  ToastAlt.InfoColor := TColor(RGB(45, 118, 210));
  ToastAlt.SuccessColor := TColor(RGB(34, 158, 96));
  ToastAlt.WarningColor := TColor(RGB(224, 146, 24));
  ToastAlt.ErrorColor := TColor(RGB(214, 62, 62));
  ToastAlt.BackgroundColor := clBlue;
  ToastAlt.Font.Name := 'Tahoma';
  ToastAlt.Font.Size := 10;
  ToastAlt.Font.Style := [fsBold];
  ToastAlt.Font.Color := clWhite;

  SyncToastControls;
end;

procedure TStControlsDemoDFMForm.BindEvents;
begin
  { TStDateEdit events }
  StDateMain.OnChange := DateChange;
  StDateMain.OnSegmentMenuPopup := DateMenuPopup;

  { TStWeekEdit events }
  StWeekMain.OnChange := WeekChange;
  StWeekMain.OnSegmentMenuPopup := WeekMenuPopup;

  { TStTimeEdit events }
  StTimeMain.OnChange := TimeChange;
  StTimeMain.OnSegmentMenuPopup := TimeMenuPopup;

  { TInlineEdit events }
  InlineEditDemo.OnChange := InlineChange;
  InlineEditDemo.OnCommit := InlineCommit;
  InlineEditDemo.OnMenuItemClick := InlineMenuItemClick;

  { TStToast events - bound on both DFM instances }
  ToastMain.OnToastShow := ToastShowEvent;
  ToastMain.OnToastClick := ToastClickEvent;
  ToastMain.OnToastClose := ToastCloseEvent;
  ToastAlt.OnToastShow := ToastShowEvent;
  ToastAlt.OnToastClick := ToastClickEvent;
  ToastAlt.OnToastClose := ToastCloseEvent;

  { TTimer events }
  UiTimer.OnTimer := UiTimerTick;
  UiTimer.Enabled := not FSilentMode;

  BindCommonEvents;
end;

procedure TStControlsDemoDFMForm.BindCommonEvents;
begin
  StDateMain.OnClick := CommonClick;
  StDateMain.OnDblClick := CommonDblClick;
  StDateMain.OnEnter := CommonEnter;
  StDateMain.OnExit := CommonExit;
{$IF RTLVersion >= 18.0}
  StDateMain.OnMouseEnter := CommonMouseEnter;
  StDateMain.OnMouseLeave := CommonMouseLeave;
{$IFEND}

  StDateSecond.OnClick := CommonClick;
  StDateSecond.OnDblClick := CommonDblClick;
  StDateSecond.OnEnter := CommonEnter;
  StDateSecond.OnExit := CommonExit;
{$IF RTLVersion >= 18.0}
  StDateSecond.OnMouseEnter := CommonMouseEnter;
  StDateSecond.OnMouseLeave := CommonMouseLeave;
{$IFEND}

  StWeekMain.OnClick := CommonClick;
  StWeekMain.OnDblClick := CommonDblClick;
  StWeekMain.OnEnter := CommonEnter;
  StWeekMain.OnExit := CommonExit;
{$IF RTLVersion >= 18.0}
  StWeekMain.OnMouseEnter := CommonMouseEnter;
  StWeekMain.OnMouseLeave := CommonMouseLeave;
{$IFEND}

  StWeekSecond.OnClick := CommonClick;
  StWeekSecond.OnDblClick := CommonDblClick;
  StWeekSecond.OnEnter := CommonEnter;
  StWeekSecond.OnExit := CommonExit;
{$IF RTLVersion >= 18.0}
  StWeekSecond.OnMouseEnter := CommonMouseEnter;
  StWeekSecond.OnMouseLeave := CommonMouseLeave;
{$IFEND}

  StTimeMain.OnClick := CommonClick;
  StTimeMain.OnDblClick := CommonDblClick;
  StTimeMain.OnEnter := CommonEnter;
  StTimeMain.OnExit := CommonExit;
{$IF RTLVersion >= 18.0}
  StTimeMain.OnMouseEnter := CommonMouseEnter;
  StTimeMain.OnMouseLeave := CommonMouseLeave;
{$IFEND}

  StTimeSecond.OnClick := CommonClick;
  StTimeSecond.OnDblClick := CommonDblClick;
  StTimeSecond.OnEnter := CommonEnter;
  StTimeSecond.OnExit := CommonExit;
{$IF RTLVersion >= 18.0}
  StTimeSecond.OnMouseEnter := CommonMouseEnter;
  StTimeSecond.OnMouseLeave := CommonMouseLeave;
{$IFEND}

  InlineEditDemo.OnClick := CommonClick;
  InlineEditDemo.OnDblClick := CommonDblClick;
  InlineEditDemo.OnEnter := CommonEnter;
  InlineEditDemo.OnExit := CommonExit;
{$IF RTLVersion >= 18.0}
  InlineEditDemo.OnMouseEnter := CommonMouseEnter;
  InlineEditDemo.OnMouseLeave := CommonMouseLeave;
{$IFEND}

  InlineSecond.OnClick := CommonClick;
  InlineSecond.OnDblClick := CommonDblClick;
  InlineSecond.OnEnter := CommonEnter;
  InlineSecond.OnExit := CommonExit;
{$IF RTLVersion >= 18.0}
  InlineSecond.OnMouseEnter := CommonMouseEnter;
  InlineSecond.OnMouseLeave := CommonMouseLeave;
{$IFEND}
end;

procedure TStControlsDemoDFMForm.WireComponentEvents;
var
  I: Integer;
  C: TComponent;
begin
  for I := 0 to ComponentCount - 1 do
  begin
    C := Components[I];
    if C is TButton then
      TButton(C).OnClick := CmdClick
    else if C is TCheckBox then
      TCheckBox(C).OnClick := OptClick
    else if C is TComboBox then
      TComboBox(C).OnChange := CboChange
    else if (C is TEdit) and (C.Tag >= ED_DURATION) and (C.Tag <= ED_RADIUS) then
    begin
      TEdit(C).OnExit := ToastIntEditExit;
      TEdit(C).OnKeyPress := ToastIntEditKeyPress;
    end;
  end;
end;

{ ---------------------------------------------------------------------------
  TStToast property helpers
  --------------------------------------------------------------------------- }

procedure TStControlsDemoDFMForm.SetToastDefaults;
begin
  ToastMain.Kind := tkInfo;
  ToastMain.Duration := STTOAST_DEFAULT_DURATION;
  ToastMain.FadeDuration := STTOAST_DEFAULT_FADE;
  ToastMain.Animation := taFade;
  ToastMain.Position := tpActiveCenterBottom;
  ToastMain.CustomX := 100;
  ToastMain.CustomY := 100;
  ToastMain.Margin := STTOAST_DEFAULT_MARGIN;
  ToastMain.Spacing := STTOAST_DEFAULT_SPACING;
  ToastMain.MaxCount := STTOAST_DEFAULT_MAXCOUNT;
  ToastMain.Opacity := STTOAST_DEFAULT_ALPHA;
  ToastMain.BorderRadius := STTOAST_DEFAULT_RADIUS;
  ToastMain.Width := STTOAST_DEFAULT_WIDTH;
  ToastMain.MinWidth := STTOAST_DEFAULT_MINWIDTH;
  ToastMain.MinHeight := STTOAST_DEFAULT_HEIGHT;
  ToastMain.ShowIcon := False;
  ToastMain.ShowCloseHint := False;
  ToastMain.CloseHintText := StToastCloseHint;
  ToastMain.ClickToClose := False;
  ToastMain.PauseOnHover := False;
  ToastMain.StayOnTop := False;
  ToastMain.AllowDuplicate := True;
  ToastMain.SoundEnabled := False;
  ToastMain.Paused := False;
  ToastMain.ShowProgress := False;
  ToastMain.ProgressColor := clWhite;
  ToastMain.ShowCloseButton := False;
  ToastMain.UseCustomBackground := False;
  ToastMain.TextColor := clWhite;
  ToastMain.InfoColor := TColor(RGB(45, 118, 210));
  ToastMain.SuccessColor := TColor(RGB(34, 158, 96));
  ToastMain.WarningColor := TColor(RGB(224, 146, 24));
  ToastMain.ErrorColor := TColor(RGB(214, 62, 62));
  ToastMain.BackgroundColor := clBlue;
  ToastMain.Font.Name := 'Tahoma';
  ToastMain.Font.Size := 11;
  ToastMain.Font.Style := [fsBold];
  ToastMain.Font.Color := clWhite;
end;

procedure TStControlsDemoDFMForm.SyncToastControls;
var
  OldLoading: Boolean;
begin
  OldLoading := FLoading;
  FLoading := True;
  try
  CboToastKind.ItemIndex := Ord(ToastMain.Kind);
  CboToastAnim.ItemIndex := Ord(ToastMain.Animation);
  CboToastPosition.ItemIndex := Ord(ToastMain.Position);

  EdToastDuration.Text := IntToStr(ToastMain.Duration);
  EdToastFade.Text := IntToStr(ToastMain.FadeDuration);
  EdToastMaxCount.Text := IntToStr(ToastMain.MaxCount);
  EdToastCustomX.Text := IntToStr(ToastMain.CustomX);
  EdToastCustomY.Text := IntToStr(ToastMain.CustomY);
  EdToastMargin.Text := IntToStr(ToastMain.Margin);
  EdToastSpacing.Text := IntToStr(ToastMain.Spacing);
  EdToastWidth.Text := IntToStr(ToastMain.Width);
  EdToastMinWidth.Text := IntToStr(ToastMain.MinWidth);
  EdToastMinHeight.Text := IntToStr(ToastMain.MinHeight);
  EdToastOpacity.Text := IntToStr(ToastMain.Opacity);
  EdToastBorderRadius.Text := IntToStr(ToastMain.BorderRadius);

  ChkToastAllowDuplicate.Checked := ToastMain.AllowDuplicate;
  ChkToastSound.Checked := ToastMain.SoundEnabled;
  ChkToastPaused.Checked := ToastMain.Paused;
  ChkToastPauseOnHover.Checked := ToastMain.PauseOnHover;
  ChkToastClickToClose.Checked := ToastMain.ClickToClose;
  ChkToastStayOnTop.Checked := ToastMain.StayOnTop;
  ChkToastShowIcon.Checked := ToastMain.ShowIcon;
  ChkToastShowProgress.Checked := ToastMain.ShowProgress;
  ChkToastShowCloseButton.Checked := ToastMain.ShowCloseButton;
  ChkToastShowCloseHint.Checked := ToastMain.ShowCloseHint;
  ChkToastUseCustomBg.Checked := ToastMain.UseCustomBackground;

  EdToastCloseHint.Text := ToastMain.CloseHintText;
  finally
    FLoading := OldLoading;
  end;
end;

function TStControlsDemoDFMForm.ToastIntPropName(ATag: Integer): string;
begin
  case ATag of
    ED_DURATION:  Result := 'Duration';
    ED_FADE:      Result := 'FadeDuration';
    ED_MAXCOUNT:  Result := 'MaxCount';
    ED_CUSTOMX:   Result := 'CustomX';
    ED_CUSTOMY:   Result := 'CustomY';
    ED_MARGIN:    Result := 'Margin';
    ED_SPACING:   Result := 'Spacing';
    ED_WIDTH:     Result := 'Width';
    ED_MINWIDTH:  Result := 'MinWidth';
    ED_MINHEIGHT: Result := 'MinHeight';
    ED_OPACITY:   Result := 'Opacity';
    ED_RADIUS:    Result := 'BorderRadius';
  else
    Result := 'Unknown';
  end;
end;

function TStControlsDemoDFMForm.GetToastIntProp(ATag: Integer): Integer;
begin
  case ATag of
    ED_DURATION:  Result := ToastMain.Duration;
    ED_FADE:      Result := ToastMain.FadeDuration;
    ED_MAXCOUNT:  Result := ToastMain.MaxCount;
    ED_CUSTOMX:   Result := ToastMain.CustomX;
    ED_CUSTOMY:   Result := ToastMain.CustomY;
    ED_MARGIN:    Result := ToastMain.Margin;
    ED_SPACING:   Result := ToastMain.Spacing;
    ED_WIDTH:     Result := ToastMain.Width;
    ED_MINWIDTH:  Result := ToastMain.MinWidth;
    ED_MINHEIGHT: Result := ToastMain.MinHeight;
    ED_OPACITY:   Result := ToastMain.Opacity;
    ED_RADIUS:    Result := ToastMain.BorderRadius;
  else
    Result := 0;
  end;
end;

function TStControlsDemoDFMForm.SetToastIntProp(ATag, AValue: Integer;
  var AApplied: Integer): Boolean;
begin
  Result := True;
  case ATag of
    ED_DURATION:
      begin
        AApplied := ClampInt(AValue, 0, 60000);
        ToastMain.Duration := AApplied;
      end;
    ED_FADE:
      begin
        AApplied := ClampInt(AValue, 0, 5000);
        ToastMain.FadeDuration := AApplied;
      end;
    ED_MAXCOUNT:
      begin
        AApplied := ClampInt(AValue, 0, 20);
        ToastMain.MaxCount := AApplied;
      end;
    ED_CUSTOMX:
      begin
        AApplied := ClampInt(AValue, 0, 3000);
        ToastMain.CustomX := AApplied;
      end;
    ED_CUSTOMY:
      begin
        AApplied := ClampInt(AValue, 0, 3000);
        ToastMain.CustomY := AApplied;
      end;
    ED_MARGIN:
      begin
        AApplied := ClampInt(AValue, 0, 300);
        ToastMain.Margin := AApplied;
      end;
    ED_SPACING:
      begin
        AApplied := ClampInt(AValue, 0, 100);
        ToastMain.Spacing := AApplied;
      end;
    ED_WIDTH:
      begin
        AApplied := ClampInt(AValue, 160, 1200);
        ToastMain.Width := AApplied;
      end;
    ED_MINWIDTH:
      begin
        AApplied := ClampInt(AValue, 120, 1200);
        ToastMain.MinWidth := AApplied;
      end;
    ED_MINHEIGHT:
      begin
        AApplied := ClampInt(AValue, 30, 600);
        ToastMain.MinHeight := AApplied;
      end;
    ED_OPACITY:
      begin
        AApplied := ClampInt(AValue, 0, 255);
        ToastMain.Opacity := Byte(AApplied);
      end;
    ED_RADIUS:
      begin
        AApplied := ClampInt(AValue, 0, 100);
        ToastMain.BorderRadius := AApplied;
      end;
  else
    AApplied := AValue;
    Result := False;
  end;
end;

procedure TStControlsDemoDFMForm.ApplyToastIntEdit(AEdit: TEdit);
var
  V, OldV, Applied: Integer;
  PName: string;
begin
  if FLoading then Exit;
  PName := ToastIntPropName(AEdit.Tag);
  if not TryParseInt(AEdit.Text, V) then
  begin
    AEdit.Text := IntToStr(GetToastIntProp(AEdit.Tag));
    LogEvent('ToastMain.' + PName + ': invalid integer, value restored');
    Exit;
  end;
  OldV := GetToastIntProp(AEdit.Tag);
  if not SetToastIntProp(AEdit.Tag, V, Applied) then Exit;
  AEdit.Text := IntToStr(Applied);
  if Applied <> OldV then
    LogEvent(Format('ToastMain.%s := %d', [PName, Applied]))
  else if V <> Applied then
    LogEvent(Format('ToastMain.%s := %d (clamped from %d)',
      [PName, Applied, V]))
  else
    LogEvent(Format('ToastMain.%s unchanged (%d)', [PName, Applied]));
  UpdateAllStatus;
end;

procedure TStControlsDemoDFMForm.ToastIntEditExit(Sender: TObject);
begin
  ApplyToastIntEdit(TEdit(Sender));
end;

procedure TStControlsDemoDFMForm.ToastIntEditKeyPress(Sender: TObject;
  var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    ApplyToastIntEdit(TEdit(Sender));
  end;
end;

procedure TStControlsDemoDFMForm.TrackToast(AId: Integer;
  const ADesc: string);
begin
  FLastToastId := AId;
  LogEvent(Format('%s -> ID=%d', [ADesc, AId]));
  UpdateAllStatus;
end;

const
  ToastKindNames: array[0..4] of string =
    ('tkNone', 'tkInfo', 'tkSuccess', 'tkWarning', 'tkError');
  ToastAnimNames: array[0..5] of string =
    ('taNone', 'taFade', 'taSlideUp', 'taSlideDown', 'taSlideLeft',
     'taSlideRight');
  ToastPosNames: array[0..8] of string =
    ('tpActiveCenterBottom', 'tpTopLeft', 'tpTopCenter', 'tpTopRight',
     'tpBottomLeft', 'tpBottomCenter', 'tpBottomRight', 'tpScreenCenter',
     'tpCustom');

{ ---------------------------------------------------------------------------
  Options, combos and the command dispatcher (all events assigned in code)
  --------------------------------------------------------------------------- }

procedure TStControlsDemoDFMForm.OptClick(Sender: TObject);
var
  C: TCheckBox;
begin
  C := Sender as TCheckBox;
  case C.Tag of
    { TStDateEdit }
    301:
      begin
        StDateMain.ReadOnly := C.Checked;
        LogEvent('StDateMain.ReadOnly := ' + BoolText(StDateMain.ReadOnly));
      end;
    302:
      begin
        StDateMain.ShowClear := C.Checked;
        LogEvent('StDateMain.ShowClear := ' + BoolText(StDateMain.ShowClear));
      end;
    303:
      begin
        StDateMain.ShowClearAll := C.Checked;
        LogEvent('StDateMain.ShowClearAll := ' +
          BoolText(StDateMain.ShowClearAll));
      end;

    { TStWeekEdit }
    311:
      begin
        StWeekMain.ReadOnly := C.Checked;
        LogEvent('StWeekMain.ReadOnly := ' + BoolText(StWeekMain.ReadOnly));
      end;
    312:
      begin
        StWeekMain.ShowClear := C.Checked;
        LogEvent('StWeekMain.ShowClear := ' + BoolText(StWeekMain.ShowClear));
      end;

    { TStTimeEdit }
    321:
      begin
        StTimeMain.ReadOnly := C.Checked;
        LogEvent('StTimeMain.ReadOnly := ' + BoolText(StTimeMain.ReadOnly));
      end;
    322:
      begin
        StTimeMain.ShowClear := C.Checked;
        LogEvent('StTimeMain.ShowClear := ' + BoolText(StTimeMain.ShowClear));
      end;
    323:
      begin
        StTimeMain.ShowClearAll := C.Checked;
        LogEvent('StTimeMain.ShowClearAll := ' +
          BoolText(StTimeMain.ShowClearAll));
      end;

    { TInlineEdit }
    331:
      begin
        InlineEditDemo.ReadOnly := C.Checked;
        LogEvent('InlineEditDemo.ReadOnly := ' +
          BoolText(InlineEditDemo.ReadOnly));
      end;
    332:
      begin
        InlineEditDemo.ShowContextMenu := C.Checked;
        LogEvent('InlineEditDemo.ShowContextMenu := ' +
          BoolText(InlineEditDemo.ShowContextMenu));
      end;

    { TStToast on ToastMain }
    341:
      begin
        ToastMain.AllowDuplicate := C.Checked;
        LogEvent('ToastMain.AllowDuplicate := ' +
          BoolText(ToastMain.AllowDuplicate));
      end;
    342:
      begin
        ToastMain.SoundEnabled := C.Checked;
        LogEvent('ToastMain.SoundEnabled := ' +
          BoolText(ToastMain.SoundEnabled));
      end;
    343:
      begin
        ToastMain.Paused := C.Checked;
        LogEvent('ToastMain.Paused := ' + BoolText(ToastMain.Paused));
      end;
    344:
      begin
        ToastMain.PauseOnHover := C.Checked;
        LogEvent('ToastMain.PauseOnHover := ' +
          BoolText(ToastMain.PauseOnHover));
      end;
    345:
      begin
        ToastMain.ClickToClose := C.Checked;
        LogEvent('ToastMain.ClickToClose := ' +
          BoolText(ToastMain.ClickToClose));
      end;
    346:
      begin
        ToastMain.StayOnTop := C.Checked;
        LogEvent('ToastMain.StayOnTop := ' + BoolText(ToastMain.StayOnTop));
      end;
    347:
      begin
        ToastMain.ShowIcon := C.Checked;
        LogEvent('ToastMain.ShowIcon := ' + BoolText(ToastMain.ShowIcon));
      end;
    348:
      begin
        ToastMain.ShowProgress := C.Checked;
        LogEvent('ToastMain.ShowProgress := ' +
          BoolText(ToastMain.ShowProgress));
      end;
    349:
      begin
        ToastMain.ShowCloseButton := C.Checked;
        LogEvent('ToastMain.ShowCloseButton := ' +
          BoolText(ToastMain.ShowCloseButton));
      end;
    350:
      begin
        ToastMain.ShowCloseHint := C.Checked;
        LogEvent('ToastMain.ShowCloseHint := ' +
          BoolText(ToastMain.ShowCloseHint));
      end;
    351:
      begin
        ToastMain.UseCustomBackground := C.Checked;
        LogEvent('ToastMain.UseCustomBackground := ' +
          BoolText(ToastMain.UseCustomBackground));
      end;
  end;
  UpdateAllStatus;
end;

procedure TStControlsDemoDFMForm.CboChange(Sender: TObject);
var
  C: TComboBox;
  Idx: Integer;
begin
  if FLoading then Exit;
  C := Sender as TComboBox;
  Idx := C.ItemIndex;
  case C.Tag of
    401:
      begin
        case Idx of
          1: InlineEditDemo.Alignment := taCenter;
          2: InlineEditDemo.Alignment := taRightJustify;
        else
          InlineEditDemo.Alignment := taLeftJustify;
        end;
        LogEvent('InlineEditDemo.Alignment := ' +
          AlignmentText(InlineEditDemo.Alignment));
      end;
    402:
      begin
        if (Idx >= 0) and (Idx <= 4) then
        begin
          ToastMain.Kind := TStToastKind(Idx);
          LogEvent('ToastMain.Kind := ' + ToastKindNames[Idx]);
        end;
      end;
    403:
      begin
        if (Idx >= 0) and (Idx <= 5) then
        begin
          ToastMain.Animation := TStToastAnimation(Idx);
          LogEvent('ToastMain.Animation := ' + ToastAnimNames[Idx]);
        end;
      end;
    404:
      begin
        if (Idx >= 0) and (Idx <= 8) then
        begin
          ToastMain.Position := TStToastPosition(Idx);
          LogEvent('ToastMain.Position := ' + ToastPosNames[Idx]);
        end;
      end;
  end;
  UpdateAllStatus;
end;

procedure TStControlsDemoDFMForm.CmdClick(Sender: TObject);
var
  T, I, Id: Integer;
  S: string;
  Bmp: TBitmap;
  R: TRect;
  IE: TInlineEdit;
begin
  T := (Sender as TControl).Tag;
  case T of
    { ---- log ---- }
    100:
      begin
        MemoLog.Lines.Clear;
        LogEvent(SDemoLogCleared);
      end;

    { ---- TStDateEdit: properties / collections / methods ---- }
    110:
      begin
        S := EdDateValue.Text;
        StDateMain.SetValue(S);
        EdDateValue.Text := StDateMain.Value;
        LogEvent('StDateMain.SetValue("' + S + '") -> Value=' +
          StDateMain.Value);
      end;
    111:
      begin
        StDateMain.SetValue('2024-02-29');
        EdDateValue.Text := StDateMain.Value;
        LogEvent('StDateMain.SetValue("2024-02-29") -> Value=' +
          StDateMain.Value);
      end;
    112:
      begin
        StDateMain.SetValue('2023-02-29');
        EdDateValue.Text := StDateMain.Value;
        LogEvent('StDateMain.SetValue("2023-02-29") -> Value=' +
          StDateMain.Value + ' (invalid date clears the value)');
      end;
    113:
      begin
        StDateMain.SetValue('20240131');
        EdDateValue.Text := StDateMain.Value;
        LogEvent('StDateMain.SetValue("20240131") -> Value=' +
          StDateMain.Value);
      end;
    114:
      begin
        StDateMain.AsDate := EncodeDate(2024, 3, 15);
        EdDateValue.Text := StDateMain.Value;
        LogEvent('StDateMain.AsDate := EncodeDate(2024, 3, 15) -> Value=' +
          StDateMain.Value);
      end;
    115:
      begin
        StDateMain.AsDate := 0;
        EdDateValue.Text := StDateMain.Value;
        LogEvent('StDateMain.AsDate := 0 -> Value=' + StDateMain.Value);
      end;
    116:
      begin
        if StDateMain.YearMenuItems.Count > 0 then
        begin
          StDateMain.YearMenuItems.Clear;
          LogEvent('StDateMain.YearMenuItems.Clear -> built-in list');
        end
        else
        begin
          StDateMain.YearMenuItems.Add.Value := 2024;
          StDateMain.YearMenuItems.Add.Value := 2025;
          StDateMain.YearMenuItems.Add.Value := 2026;
          StDateMain.YearMenuItems.Add.Value := 2027;
          LogEvent('StDateMain.YearMenuItems.Add: 2024, 2025, 2026, 2027');
        end;
      end;
    117:
      begin
        if StDateMain.MonthMenuItems.Count > 0 then
        begin
          StDateMain.MonthMenuItems.Clear;
          LogEvent('StDateMain.MonthMenuItems.Clear -> built-in list');
        end
        else
        begin
          StDateMain.MonthMenuItems.Add.Value := 1;
          StDateMain.MonthMenuItems.Add.Value := 6;
          StDateMain.MonthMenuItems.Add.Value := 12;
          LogEvent('StDateMain.MonthMenuItems.Add: 1, 6, 12');
        end;
      end;
    118:
      begin
        if StDateMain.DayMenuItems.Count > 0 then
        begin
          StDateMain.DayMenuItems.Clear;
          LogEvent('StDateMain.DayMenuItems.Clear -> built-in list');
        end
        else
        begin
          StDateMain.DayMenuItems.Add.Value := 1;
          StDateMain.DayMenuItems.Add.Value := 15;
          StDateMain.DayMenuItems.Add.Value := 28;
          StDateMain.DayMenuItems.Add.Value := 31;
          LogEvent('StDateMain.DayMenuItems.Add: 1, 15, 28, 31');
        end;
      end;
    119:
      begin
        StDateMain.SetToday;
        EdDateValue.Text := StDateMain.Value;
        LogEvent('StDateMain.SetToday -> Value=' + StDateMain.Value);
      end;
    120:
      begin
        StDateMain.Clear;
        EdDateValue.Text := StDateMain.Value;
        LogEvent('StDateMain.Clear -> Value=' + StDateMain.Value);
      end;
    121:
      begin
        StDateMain.StepSegment(1);
        EdDateValue.Text := StDateMain.Value;
        LogEvent('StDateMain.StepSegment(+1) -> Value=' + StDateMain.Value);
      end;
    122:
      begin
        StDateMain.StepSegment(-1);
        EdDateValue.Text := StDateMain.Value;
        LogEvent('StDateMain.StepSegment(-1) -> Value=' + StDateMain.Value);
      end;
    123:
      LogEvent(Format('StDateMain.DayMenuCount = %d (Value=%s)',
        [StDateMain.DayMenuCount, StDateMain.Value]));

    { ---- TStDateEdit Test* methods ---- }
    125:
      begin
        StDateMain.TestActivate;
        LogEvent('TestActivate -> Editing=' + BoolText(StDateMain.Editing));
      end;
    126:
      begin
        StDateMain.TestActivate;
        StDateMain.TestSetCaret(0);
        LogEvent(Format('TestSetCaret(0) -> CaretSlot=%d',
          [StDateMain.CaretSlot]));
      end;
    127:
      begin
        StDateMain.TestActivate;
        StDateMain.TestSelectChar(0);
        LogEvent(Format('TestSelectChar(0) -> SelStart=%d SelLength=%d',
          [StDateMain.SelStart, StDateMain.SelLength]));
      end;
    128:
      begin
        StDateMain.TestActivate;
        StDateMain.TestKey('9');
        LogEvent('TestKey("9") -> Value=' + StDateMain.Value);
      end;
    129:
      begin
        StDateMain.TestActivate;
        StDateMain.TestVirtualKey(VK_RIGHT);
        LogEvent(Format('TestVirtualKey(VK_RIGHT) -> CaretSlot=%d',
          [StDateMain.CaretSlot]));
      end;
    130:
      begin
        StDateMain.TestPreset('y', 2024);
        LogEvent('TestPreset("y", 2024) -> Value=' + StDateMain.Value);
      end;
    131:
      begin
        StDateMain.TestLeave;
        LogEvent('TestLeave -> Editing=' + BoolText(StDateMain.Editing));
      end;
    132:
      begin
        StDateMain.TestActivate;
        StDateMain.TestKey('9');
        S := StDateMain.Value;
        StDateMain.TestRevert;
        LogEvent(Format('TestRevert -> changed=%s restored=%s Editing=%s',
          [S, StDateMain.Value, BoolText(StDateMain.Editing)]));
      end;
    133:
      LogEvent('TestHintAt(0) = ' + StDateMain.TestHintAt(0));
    134:
      LogEvent('TestSegmentAt(0) = ' +
        CharText(StDateMain.TestSegmentAt(0)));
    135:
      LogEvent(Format('TestSlotFromPoint(10, 10) = %d',
        [StDateMain.TestSlotFromPoint(10, 10)]));
    136:
      begin
        StDateMain.TestActivate;
        StDateMain.TestRealKey(VK_UP, []);
        LogEvent('TestRealKey(VK_UP, []) -> Value=' + StDateMain.Value);
      end;
    137:
      begin
        StDateMain.TestMouseClick(10, 10, mbLeft);
        LogEvent('TestMouseClick(10, 10, mbLeft) -> Editing=' +
          BoolText(StDateMain.Editing));
      end;
    138:
      begin
        Bmp := TBitmap.Create;
        try
          Bmp.Width := 260;
          Bmp.Height := 78;
          Bmp.Canvas.Brush.Color := clWhite;
          Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
          StDateMain.TestPaintTo(Bmp.Canvas);
        finally
          Bmp.Free;
        end;
        LogEvent('TestPaintTo(Bitmap.Canvas) completed');
      end;
    139: RunDateTests;

    { ---- TStWeekEdit ---- }
    140:
      begin
        S := EdWeekValue.Text;
        StWeekMain.SetValue(S);
        EdWeekValue.Text := StWeekMain.Value;
        LogEvent('StWeekMain.SetValue("' + S + '") -> Value=' +
          StWeekMain.Value);
      end;
    141:
      begin
        StWeekMain.SetValue(SDemoWeekNameMonday);
        EdWeekValue.Text := StWeekMain.Value;
        LogEvent('StWeekMain.SetValue("' + SDemoWeekNameMonday +
          '") -> Value=' + StWeekMain.Value);
      end;
    142:
      begin
        StWeekMain.SetValue(SDemoWeekNameSunday);
        EdWeekValue.Text := StWeekMain.Value;
        LogEvent('StWeekMain.SetValue("' + SDemoWeekNameSunday +
          '") -> Value=' + StWeekMain.Value);
      end;
    143:
      begin
        StWeekMain.DayOfWeek := 6;
        EdWeekValue.Text := StWeekMain.Value;
        LogEvent('StWeekMain.DayOfWeek := 6 -> Value=' + StWeekMain.Value);
      end;
    144:
      begin
        StWeekMain.DayOfWeek := 0;
        EdWeekValue.Text := StWeekMain.Value;
        LogEvent('StWeekMain.DayOfWeek := 0 -> Value=' + StWeekMain.Value);
      end;
    145:
      begin
        S := '';
        for I := 0 to 7 do
          S := S + IntToStr(I) + '=' + DayCharOf(I) + ' ';
        LogEvent('DayCharOf(0..7): ' + S);
        LogEvent(Format('ParseWeekDay("3")=%d ParseWeekDay(DayCharOf(3))=%d ParseWeekDay("")=%d',
          [ParseWeekDay('3'), ParseWeekDay(DayCharOf(3)),
           ParseWeekDay('')]));
      end;
    146:
      begin
        if StWeekMain.WeekMenuItems.Count > 0 then
        begin
          StWeekMain.WeekMenuItems.Clear;
          LogEvent('StWeekMain.WeekMenuItems.Clear -> built-in list');
        end
        else
        begin
          for I := 1 to 5 do
            StWeekMain.WeekMenuItems.Add.Value := I;
          LogEvent('StWeekMain.WeekMenuItems.Add: 1..5 (Mon..Fri)');
        end;
      end;
    147:
      begin
        StWeekMain.Clear;
        EdWeekValue.Text := StWeekMain.Value;
        LogEvent('StWeekMain.Clear -> Value=' + StWeekMain.Value);
      end;
    148: RunWeekTests;

    { ---- TStWeekEdit Test* methods ---- }
    149:
      begin
        StWeekMain.TestActivate;
        LogEvent('TestActivate -> Editing=' + BoolText(StWeekMain.Editing));
      end;
    150:
      begin
        StWeekMain.TestActivate;
        StWeekMain.TestKey('6');
        LogEvent('TestKey("6") -> Value=' + StWeekMain.Value);
      end;
    151:
      begin
        StWeekMain.TestActivate;
        StWeekMain.TestVirtualKey(VK_DOWN);
        LogEvent('TestVirtualKey(VK_DOWN) -> Value=' + StWeekMain.Value);
      end;
    152:
      begin
        StWeekMain.TestPreset(5);
        LogEvent('TestPreset(5) -> DayOfWeek=' +
          IntToStr(StWeekMain.DayOfWeek));
      end;
    153:
      begin
        StWeekMain.TestLeave;
        LogEvent('TestLeave -> Editing=' + BoolText(StWeekMain.Editing));
      end;
    154:
      begin
        StWeekMain.TestActivate;
        StWeekMain.TestKey('1');
        S := StWeekMain.Value;
        StWeekMain.TestRevert;
        LogEvent(Format('TestRevert -> changed=%s restored=%s Editing=%s',
          [S, StWeekMain.Value, BoolText(StWeekMain.Editing)]));
      end;
    155:
      begin
        StWeekMain.TestMouseClick(10, 10, mbLeft);
        LogEvent('TestMouseClick(10, 10, mbLeft) -> Editing=' +
          BoolText(StWeekMain.Editing));
      end;
    156:
      begin
        Bmp := TBitmap.Create;
        try
          Bmp.Width := 200;
          Bmp.Height := 78;
          Bmp.Canvas.Brush.Color := clWhite;
          Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
          StWeekMain.TestPaintTo(Bmp.Canvas);
        finally
          Bmp.Free;
        end;
        LogEvent('TestPaintTo(Bitmap.Canvas) completed');
      end;
    157:
      LogEvent('TestHintOf(0) = ' + StWeekMain.TestHintOf(0));
    158:
      LogEvent(Format('TestSlotFromPoint(10, 10) = %d',
        [StWeekMain.TestSlotFromPoint(10, 10)]));
    159:
      LogEvent('TestSegmentAt(0) = ' +
        CharText(StWeekMain.TestSegmentAt(0)));

    { ---- TStTimeEdit ---- }
    160:
      begin
        S := EdTimeValue.Text;
        StTimeMain.SetValue(S);
        EdTimeValue.Text := StTimeMain.Value;
        LogEvent('StTimeMain.SetValue("' + S + '") -> Value=' +
          StTimeMain.Value);
      end;
    161:
      begin
        StTimeMain.SetValue('08:30:00,250');
        EdTimeValue.Text := StTimeMain.Value;
        LogEvent('StTimeMain.SetValue("08:30:00,250") -> Value=' +
          StTimeMain.Value);
      end;
    162:
      begin
        StTimeMain.SetValue('235959999');
        EdTimeValue.Text := StTimeMain.Value;
        LogEvent('StTimeMain.SetValue("235959999") -> Value=' +
          StTimeMain.Value);
      end;
    163:
      begin
        StTimeMain.AsMilliseconds := 3723004;
        EdTimeValue.Text := StTimeMain.Value;
        LogEvent('StTimeMain.AsMilliseconds := 3723004 -> Value=' +
          StTimeMain.Value);
      end;
    164:
      begin
        StTimeMain.AsTime := 0.5;
        EdTimeValue.Text := StTimeMain.Value;
        LogEvent('StTimeMain.AsTime := 0.5 -> Value=' + StTimeMain.Value);
      end;
    165:
      begin
        StTimeMain.AsTime := 0;
        EdTimeValue.Text := StTimeMain.Value;
        LogEvent('StTimeMain.AsTime := 0 -> Value=' + StTimeMain.Value);
      end;
    166:
      begin
        if StTimeMain.HourMenuItems.Count > 0 then
        begin
          StTimeMain.HourMenuItems.Clear;
          LogEvent('StTimeMain.HourMenuItems.Clear -> built-in list');
        end
        else
        begin
          StTimeMain.HourMenuItems.Add.Value := 9;
          StTimeMain.HourMenuItems.Add.Value := 12;
          StTimeMain.HourMenuItems.Add.Value := 18;
          LogEvent('StTimeMain.HourMenuItems.Add: 9, 12, 18');
        end;
      end;
    167:
      begin
        if StTimeMain.MinuteMenuItems.Count > 0 then
        begin
          StTimeMain.MinuteMenuItems.Clear;
          LogEvent('StTimeMain.MinuteMenuItems.Clear -> built-in list');
        end
        else
        begin
          StTimeMain.MinuteMenuItems.Add.Value := 0;
          StTimeMain.MinuteMenuItems.Add.Value := 15;
          StTimeMain.MinuteMenuItems.Add.Value := 30;
          StTimeMain.MinuteMenuItems.Add.Value := 45;
          LogEvent('StTimeMain.MinuteMenuItems.Add: 0, 15, 30, 45');
        end;
      end;
    168:
      begin
        if StTimeMain.SecondMenuItems.Count > 0 then
        begin
          StTimeMain.SecondMenuItems.Clear;
          LogEvent('StTimeMain.SecondMenuItems.Clear -> built-in list');
        end
        else
        begin
          StTimeMain.SecondMenuItems.Add.Value := 0;
          StTimeMain.SecondMenuItems.Add.Value := 30;
          LogEvent('StTimeMain.SecondMenuItems.Add: 0, 30');
        end;
      end;
    169:
      begin
        if StTimeMain.MillisecondMenuItems.Count > 0 then
        begin
          StTimeMain.MillisecondMenuItems.Clear;
          LogEvent('StTimeMain.MillisecondMenuItems.Clear -> built-in list');
        end
        else
        begin
          StTimeMain.MillisecondMenuItems.Add.Value := 0;
          StTimeMain.MillisecondMenuItems.Add.Value := 250;
          StTimeMain.MillisecondMenuItems.Add.Value := 500;
          StTimeMain.MillisecondMenuItems.Add.Value := 750;
          LogEvent('StTimeMain.MillisecondMenuItems.Add: 0, 250, 500, 750');
        end;
      end;
    170:
      begin
        StTimeMain.SetTime(8, 30, 15, 500);
        EdTimeValue.Text := StTimeMain.Value;
        LogEvent('StTimeMain.SetTime(8, 30, 15, 500) -> Value=' +
          StTimeMain.Value);
      end;
    171:
      begin
        StTimeMain.SetNow;
        EdTimeValue.Text := StTimeMain.Value;
        LogEvent('StTimeMain.SetNow -> Value=' + StTimeMain.Value);
      end;
    172:
      begin
        StTimeMain.Clear;
        EdTimeValue.Text := StTimeMain.Value;
        LogEvent('StTimeMain.Clear -> Value=' + StTimeMain.Value);
      end;
    173:
      begin
        StTimeMain.StepSegment(1);
        EdTimeValue.Text := StTimeMain.Value;
        LogEvent('StTimeMain.StepSegment(+1) -> Value=' + StTimeMain.Value);
      end;
    174:
      begin
        StTimeMain.StepSegment(-1);
        EdTimeValue.Text := StTimeMain.Value;
        LogEvent('StTimeMain.StepSegment(-1) -> Value=' + StTimeMain.Value);
      end;
    190: RunTimeTests;

    { ---- TStTimeEdit Test* methods ---- }
    175:
      begin
        StTimeMain.TestActivate;
        LogEvent('TestActivate -> Editing=' + BoolText(StTimeMain.Editing));
      end;
    176:
      begin
        StTimeMain.TestActivate;
        StTimeMain.TestSetCaret(0);
        LogEvent(Format('TestSetCaret(0) -> CaretSlot=%d',
          [StTimeMain.CaretSlot]));
      end;
    177:
      begin
        StTimeMain.TestActivate;
        StTimeMain.TestSelectChar(0);
        LogEvent(Format('TestSelectChar(0) -> SelStart=%d SelLength=%d',
          [StTimeMain.SelStart, StTimeMain.SelLength]));
      end;
    178:
      begin
        StTimeMain.TestActivate;
        StTimeMain.TestKey('9');
        LogEvent('TestKey("9") -> Value=' + StTimeMain.Value);
      end;
    179:
      begin
        StTimeMain.TestActivate;
        StTimeMain.TestVirtualKey(VK_RIGHT);
        LogEvent(Format('TestVirtualKey(VK_RIGHT) -> CaretSlot=%d',
          [StTimeMain.CaretSlot]));
      end;
    180:
      begin
        StTimeMain.TestPreset('h', 7);
        LogEvent('TestPreset("h", 7) -> Value=' + StTimeMain.Value);
      end;
    181:
      begin
        StTimeMain.TestLeave;
        LogEvent('TestLeave -> Editing=' + BoolText(StTimeMain.Editing));
      end;
    182:
      begin
        StTimeMain.TestActivate;
        StTimeMain.TestKey('9');
        S := StTimeMain.Value;
        StTimeMain.TestRevert;
        LogEvent(Format('TestRevert -> changed=%s restored=%s Editing=%s',
          [S, StTimeMain.Value, BoolText(StTimeMain.Editing)]));
      end;
    183:
      LogEvent('TestHintAt(0) = ' + StTimeMain.TestHintAt(0));
    184:
      LogEvent('TestSegmentAt(0) = ' +
        CharText(StTimeMain.TestSegmentAt(0)));
    185:
      LogEvent(Format('TestCharFromPoint(10, 10) = %d',
        [StTimeMain.TestCharFromPoint(10, 10)]));
    186:
      LogEvent(Format('TestCharIndexFromPoint(10) = %d',
        [StTimeMain.TestCharIndexFromPoint(10)]));
    187:
      begin
        StTimeMain.TestActivate;
        StTimeMain.TestRealKey(VK_UP, []);
        LogEvent('TestRealKey(VK_UP, []) -> Value=' + StTimeMain.Value);
      end;
    188:
      begin
        StTimeMain.TestMouseClick(10, 10, mbLeft);
        LogEvent('TestMouseClick(10, 10, mbLeft) -> Editing=' +
          BoolText(StTimeMain.Editing));
      end;
    189:
      begin
        Bmp := TBitmap.Create;
        try
          Bmp.Width := 300;
          Bmp.Height := 78;
          Bmp.Canvas.Brush.Color := clWhite;
          Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
          StTimeMain.TestPaintTo(Bmp.Canvas);
        finally
          Bmp.Free;
        end;
        LogEvent('TestPaintTo(Bitmap.Canvas) completed');
      end;

    { ---- TInlineEdit ---- }
    191:
      begin
        InlineEditDemo.Text := EdInlineText.Text;
        LogEvent('InlineEditDemo.Text := "' + InlineEditDemo.Text + '"');
      end;
    192:
      begin
        if InlineEditDemo.Editing then InlineEditDemo.CancelEdit;
        InlineEditDemo.Text := InlineEditDemo.Name;
        EdInlineText.Text := InlineEditDemo.Text;
        LogEvent('InlineEditDemo.Text := Name -> ' + InlineEditDemo.Text);
      end;
    193:
      begin
        if InlineEditDemo.Editing then InlineEditDemo.CancelEdit;
        { A DFM-bound field follows the component Name by RTTI
          (TComponent.SetReference): renaming InlineEditDemo clears the
          form field. Capture the instance, mute OnChange while the field
          is empty, then bind the field back to the same instance. }
        IE := InlineEditDemo;
        IE.OnChange := nil;
        try
          if IE.Name = 'InlineEditDemo' then
            IE.Name := 'InlineEditRenamed'
          else
            IE.Name := 'InlineEditDemo';
        finally
          InlineEditDemo := IE;
          IE.OnChange := InlineChange;
        end;
        EdInlineText.Text := IE.Text;
        LogEvent(Format('InlineEditDemo.Name := %s -> Text=%s FollowsName=%s',
          [IE.Name, IE.Text, BoolText(IE.Text = IE.Name)]));
      end;
    194:
      begin
        InlineEditDemo.EditColor := NextColor(InlineEditDemo.EditColor,
          DemoEditPalette);
        LogEvent('InlineEditDemo.EditColor := ' +
          ColorHex(InlineEditDemo.EditColor));
      end;
    195:
      begin
        InlineEditDemo.EditBorderColor := NextColor(
          InlineEditDemo.EditBorderColor, DemoBorderPalette);
        LogEvent('InlineEditDemo.EditBorderColor := ' +
          ColorHex(InlineEditDemo.EditBorderColor));
      end;
    196:
      begin
        InlineEditDemo.BeginEdit;
        LogEvent('InlineEditDemo.BeginEdit -> Editing=' +
          BoolText(InlineEditDemo.Editing));
      end;
    197:
      begin
        InlineEditDemo.CancelEdit;
        EdInlineText.Text := InlineEditDemo.Text;
        LogEvent('InlineEditDemo.CancelEdit -> Editing=' +
          BoolText(InlineEditDemo.Editing) + ' Text=' + InlineEditDemo.Text);
      end;
    198:
      begin
        InlineEditDemo.CommitText(EdInlineText.Text);
        EdInlineText.Text := InlineEditDemo.Text;
        LogEvent('InlineEditDemo.CommitText("' + InlineEditDemo.Text +
          '") -> Editing=' + BoolText(InlineEditDemo.Editing));
      end;
    199:
      begin
        InlineEditDemo.TestMouseClick(20, 10, mbLeft);
        LogEvent('TestMouseClick(20, 10, mbLeft) -> Editing=' +
          BoolText(InlineEditDemo.Editing));
      end;
    200:
      begin
        Bmp := TBitmap.Create;
        try
          Bmp.Width := 340;
          Bmp.Height := 40;
          Bmp.Canvas.Brush.Color := clWhite;
          Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
          InlineEditDemo.TestPaintTo(Bmp.Canvas);
        finally
          Bmp.Free;
        end;
        LogEvent('TestPaintTo(Bitmap.Canvas) completed');
      end;
    201:
      begin
        if InlineEditDemo.Editing then InlineEditDemo.CancelEdit;
        InlineEditDemo.TestRightClick(20, 10);
        LogEvent('TestRightClick(20, 10) -> OnLabelContext fired');
      end;
    274:
      begin
        InlineEditDemo.InsertDate;
        LogEvent('InlineEditDemo.InsertDate -> Text=' +
          InlineEditDemo.EditingText);
      end;
    275:
      begin
        InlineEditDemo.InsertTime;
        LogEvent('InlineEditDemo.InsertTime -> Text=' +
          InlineEditDemo.EditingText);
      end;
    276:
      begin
        InlineEditDemo.SelectAll;
        LogEvent('InlineEditDemo.SelectAll -> Editing=' +
          BoolText(InlineEditDemo.Editing) + ' Text=' +
          InlineEditDemo.EditingText);
      end;
    277:
      begin
        InlineEditDemo.CopyToClipboard;
        LogEvent('InlineEditDemo.CopyToClipboard -> Editing=' +
          BoolText(InlineEditDemo.Editing));
      end;
    278:
      begin
        InlineEditDemo.Clear;
        LogEvent('InlineEditDemo.Clear -> Text="' + InlineEditDemo.Text + '"');
      end;
    279:
      begin
        if FInlineCustomAdded then
        begin
          for I := InlineEditDemo.MenuItems.Count - 1 downto 0 do
            if (InlineEditDemo.MenuItems[I].Command = mcCustom) and
               (InlineEditDemo.MenuItems[I].Caption = SDemoInlineCustomCaption) then
            begin
              InlineEditDemo.MenuItems.Delete(I);
              FInlineCustomAdded := False;
              LogEvent('InlineEditDemo.MenuItems: removed custom item');
              Break;
            end;
        end
        else
        begin
          with InlineEditDemo.MenuItems.Insert(0) do
          begin
            Command := mcCustom;
            Caption := SDemoInlineCustomCaption;
            InsertText := '[' + FormatDateTime('yyyy-mm-dd hh:nn', Now) + '] ';
          end;
          FInlineCustomAdded := True;
          LogEvent('InlineEditDemo.MenuItems: inserted custom item at 0');
        end;
        LogEvent('InlineEditDemo.MenuItems.Count=' +
          IntToStr(InlineEditDemo.MenuItems.Count));
      end;
    280:
      begin
        if FSilentMode then
          InlineEditDemo.BuildContextMenu(InlineEditDemo.Menu)
        else
          InlineEditDemo.PopupContextMenu;
        LogEvent(Format('InlineEditDemo.PopupContextMenu -> built items=%d',
          [InlineEditDemo.Menu.Items.Count]));
      end;
    281:
      begin
        InlineEditDemo.BuildContextMenu(InlineEditDemo.Menu);
        LogEvent(Format('InlineEditDemo.BuildContextMenu -> items=%d first="%s"',
          [InlineEditDemo.Menu.Items.Count, InlineEditDemo.Menu.Items[0].Caption]));
      end;
    282:
      begin
        InlineEditDemo.ResetMenuItems;
        FInlineCustomAdded := False;
        LogEvent('InlineEditDemo.ResetMenuItems -> Count=' +
          IntToStr(InlineEditDemo.MenuItems.Count));
      end;

    { ---- TStToast methods (ToastMain) ---- }
    210: TrackToast(ToastMain.Show(SMsgSaved), 'ToastMain.Show');
    211: TrackToast(ToastMain.ShowEx(SMsgSaved, tkSuccess, 2500),
           'ToastMain.ShowEx(msg, tkSuccess, 2500)');
    212: TrackToast(ToastMain.ShowWithTitle(SMsgUploadTitle, SMsgUploadBody),
           'ToastMain.ShowWithTitle');
    213: TrackToast(ToastMain.ShowAt(SMsgShowAt, Point(80, 80)),
           'ToastMain.ShowAt(msg, Point(80, 80))');
    214: TrackToast(ToastMain.ShowAt(SMsgShowAtTitle, SMsgShowAtBody,
           Point(80, 160), tkWarning, 3000),
           'ToastMain.ShowAt(title, msg, Point(80, 160), tkWarning, 3000)');
    215: TrackToast(ToastMain.Info(SMsgInfo), 'ToastMain.Info(msg)');
    216: TrackToast(ToastMain.Info(SMsgInfoTitle, SMsgInfoBody),
           'ToastMain.Info(title, msg)');
    217: TrackToast(ToastMain.Success(SMsgSaved), 'ToastMain.Success(msg)');
    218: TrackToast(ToastMain.Success(SMsgUploadTitle, SMsgUploadBody),
           'ToastMain.Success(title, msg)');
    219: TrackToast(ToastMain.Warning(SMsgWarning), 'ToastMain.Warning(msg)');
    220: TrackToast(ToastMain.Warning(SMsgWarningTitle, SMsgWarningBody),
           'ToastMain.Warning(title, msg)');
    221: TrackToast(ToastMain.Error(SMsgError), 'ToastMain.Error(msg)');
    222: TrackToast(ToastMain.Error(SMsgErrorTitle, SMsgErrorBody),
           'ToastMain.Error(title, msg)');
    223: TrackToast(ToastMain.Persistent(SMsgPersistent),
           'ToastMain.Persistent(msg)');
    224: TrackToast(ToastMain.Persistent(SMsgPersistentTitle,
           SMsgPersistentBody), 'ToastMain.Persistent(title, msg)');
    225:
      begin
        LogEvent(Format('ToastMain.Close(%d)', [FLastToastId]));
        ToastMain.Close(FLastToastId);
        UpdateAllStatus;
      end;
    226:
      begin
        ToastMain.CloseAll;
        LogEvent('ToastMain.CloseAll');
        UpdateAllStatus;
      end;
    227:
      LogEvent(Format('ToastMain.IsActive(%d) = %s',
        [FLastToastId, BoolText(ToastMain.IsActive(FLastToastId))]));
    228:
      begin
        R := ToastMain.ToastBounds(FLastToastId);
        LogEvent(Format('ToastMain.ToastBounds(%d) = (%d,%d,%d,%d)',
          [FLastToastId, R.Left, R.Top, R.Right, R.Bottom]));
      end;
    229:
      LogEvent(Format('ToastMain.Count = %d', [ToastMain.Count]));
    230:
      begin
        Id := ToastAlt.ShowEx(SMsgSaved, tkSuccess, 2200);
        LogEvent(Format('ToastAlt.ShowEx -> ID=%d ToastAlt.Count=%d',
          [Id, ToastAlt.Count]));
        UpdateAllStatus;
      end;
    231:
      begin
        ToastMain.Kind := tkSuccess;
        ToastMain.Position := tpTopRight;
        ToastMain.Animation := taSlideUp;
        ToastMain.Duration := 3000;
        ToastMain.FadeDuration := 220;
        ToastMain.MaxCount := 4;
        ToastMain.Width := 380;
        ToastMain.MinWidth := 200;
        ToastMain.MinHeight := 48;
        ToastMain.BorderRadius := 12;
        ToastMain.Opacity := 240;
        ToastMain.ShowIcon := True;
        ToastMain.ShowProgress := True;
        ToastMain.ShowCloseButton := True;
        ToastMain.ShowCloseHint := False;
        ToastMain.ClickToClose := True;
        ToastMain.PauseOnHover := True;
        ToastMain.StayOnTop := False;
        ToastMain.AllowDuplicate := True;
        ToastMain.SoundEnabled := False;
        ToastMain.Paused := False;
        ToastMain.UseCustomBackground := False;
        ToastMain.TextColor := clWhite;
        SyncToastControls;
        LogEvent('Preset Success: Kind/Position/Animation/Duration/MaxCount/Width/...');
        TrackToast(ToastMain.Success(SMsgUploadTitle, SMsgUploadBody, 3000),
          'Preset Success -> ToastMain.Success');
      end;
    232:
      begin
        ToastMain.Kind := tkError;
        ToastMain.Position := tpScreenCenter;
        ToastMain.Animation := taSlideDown;
        ToastMain.Duration := 4000;
        ToastMain.FadeDuration := 260;
        ToastMain.MaxCount := 3;
        ToastMain.Width := 420;
        ToastMain.MinWidth := 240;
        ToastMain.MinHeight := 56;
        ToastMain.BorderRadius := 16;
        ToastMain.Opacity := 255;
        ToastMain.ShowIcon := True;
        ToastMain.ShowProgress := False;
        ToastMain.ShowCloseButton := True;
        ToastMain.ShowCloseHint := True;
        ToastMain.ClickToClose := True;
        ToastMain.PauseOnHover := True;
        ToastMain.StayOnTop := True;
        ToastMain.AllowDuplicate := True;
        ToastMain.SoundEnabled := False;
        ToastMain.Paused := False;
        ToastMain.UseCustomBackground := True;
        ToastMain.BackgroundColor := TColor(RGB(140, 36, 36));
        ToastMain.TextColor := clWhite;
        SyncToastControls;
        LogEvent('Preset Error: centered, SlideDown, custom background ...');
        TrackToast(ToastMain.Error(SMsgErrorTitle, SMsgErrorBody, 4000),
          'Preset Error -> ToastMain.Error');
      end;
    233:
      begin
        ToastMain.Kind := tkInfo;
        ToastMain.Position := tpBottomRight;
        ToastMain.Animation := taSlideLeft;
        ToastMain.Duration := 1800;
        ToastMain.FadeDuration := 180;
        ToastMain.MaxCount := 2;
        ToastMain.Width := 300;
        ToastMain.MinWidth := 150;
        ToastMain.MinHeight := 42;
        ToastMain.BorderRadius := 18;
        ToastMain.Opacity := 220;
        ToastMain.ShowIcon := False;
        ToastMain.ShowProgress := False;
        ToastMain.ShowCloseButton := False;
        ToastMain.ShowCloseHint := False;
        ToastMain.ClickToClose := True;
        ToastMain.PauseOnHover := False;
        ToastMain.StayOnTop := False;
        ToastMain.AllowDuplicate := True;
        ToastMain.SoundEnabled := False;
        ToastMain.Paused := False;
        ToastMain.UseCustomBackground := False;
        ToastMain.CloseHintText := StToastCloseHint;
        SyncToastControls;
        LogEvent('Preset Compact: small card, SlideLeft, MaxCount=2 ...');
        TrackToast(ToastMain.ShowEx(SMsgSaved, tkInfo, 1800),
          'Preset Compact -> ToastMain.ShowEx');
      end;

    { ---- TStToast properties (color / font / reset) ---- }
    240:
      begin
        ToastMain.CloseHintText := EdToastCloseHint.Text;
        LogEvent('ToastMain.CloseHintText := "' +
          ToastMain.CloseHintText + '"');
      end;
    241:
      begin
        ToastMain.ProgressColor := NextColor(ToastMain.ProgressColor,
          DemoProgressPalette);
        LogEvent('ToastMain.ProgressColor := ' +
          ColorHex(ToastMain.ProgressColor));
      end;
    242:
      begin
        ToastMain.TextColor := NextColor(ToastMain.TextColor,
          DemoTextPalette);
        LogEvent('ToastMain.TextColor := ' + ColorHex(ToastMain.TextColor));
      end;
    243:
      begin
        ToastMain.InfoColor := NextColor(ToastMain.InfoColor,
          DemoBackgroundPalette);
        LogEvent('ToastMain.InfoColor := ' + ColorHex(ToastMain.InfoColor));
      end;
    244:
      begin
        ToastMain.SuccessColor := NextColor(ToastMain.SuccessColor,
          DemoBackgroundPalette);
        LogEvent('ToastMain.SuccessColor := ' +
          ColorHex(ToastMain.SuccessColor));
      end;
    245:
      begin
        ToastMain.WarningColor := NextColor(ToastMain.WarningColor,
          DemoBackgroundPalette);
        LogEvent('ToastMain.WarningColor := ' +
          ColorHex(ToastMain.WarningColor));
      end;
    246:
      begin
        ToastMain.ErrorColor := NextColor(ToastMain.ErrorColor,
          DemoBackgroundPalette);
        LogEvent('ToastMain.ErrorColor := ' +
          ColorHex(ToastMain.ErrorColor));
      end;
    247:
      begin
        ToastMain.BackgroundColor := NextColor(ToastMain.BackgroundColor,
          DemoBackgroundPalette);
        LogEvent('ToastMain.BackgroundColor := ' +
          ColorHex(ToastMain.BackgroundColor));
      end;
    248:
      begin
        Inc(FFontStep);
        if FFontStep > 3 then FFontStep := 0;
        case FFontStep of
          0:
            begin
              ToastMain.Font.Name := 'Tahoma';
              ToastMain.Font.Size := 11;
              ToastMain.Font.Style := [fsBold];
            end;
          1:
            begin
              ToastMain.Font.Name := 'Tahoma';
              ToastMain.Font.Size := 9;
              ToastMain.Font.Style := [];
            end;
          2:
            begin
              ToastMain.Font.Name := 'Tahoma';
              ToastMain.Font.Size := 13;
              ToastMain.Font.Style := [fsBold];
            end;
          3:
            begin
              ToastMain.Font.Name := 'Microsoft YaHei UI';
              ToastMain.Font.Size := 12;
              ToastMain.Font.Style := [fsBold];
            end;
        end;
        LogEvent(Format('ToastMain.Font := %s %d (Bold=%s)',
          [ToastMain.Font.Name, ToastMain.Font.Size,
           BoolText(fsBold in ToastMain.Font.Style)]));
      end;
    249:
      begin
        SetToastDefaults;
        FFontStep := 0;
        SyncToastControls;
        LogEvent('ToastMain properties reset to documented defaults');
        UpdateAllStatus;
      end;

    { ---- Global StToast / Toast* functions ---- }
    260:
      begin
        ToastManager.Position := tpBottomRight;
        ToastManager.Duration := 3000;
        ToastManager.Kind := tkInfo;
        ToastManager.ShowIcon := True;
        ToastManager.ShowProgress := True;
        ToastManager.ShowCloseButton := True;
        ToastManager.PauseOnHover := True;
        LogEvent('Global StToast configured (TopRight not needed: BottomRight, ' +
          '3000ms, Info, icons) ToastManager = StToast -> ' +
          BoolText(ToastManager = StToast));
      end;
    261:
      begin
        ToastShow(SMsgGlobalShow, tkInfo, 2500);
        LogEvent('ToastShow(SMsgGlobalShow, tkInfo, 2500)');
      end;
    262:
      begin
        Id := ToastShowTitle(SMsgGlobalTitle, SMsgGlobalBody, tkSuccess, 3000);
        FLastGlobalToastId := Id;
        LogEvent(Format('ToastShowTitle -> ID=%d', [Id]));
      end;
    263:
      begin
        ToastInfo(SMsgGlobalInfo, 2500);
        LogEvent('ToastInfo(SMsgGlobalInfo, 2500)');
      end;
    264:
      begin
        ToastSuccess(SMsgGlobalSuccess, 2500);
        LogEvent('ToastSuccess(SMsgGlobalSuccess, 2500)');
      end;
    265:
      begin
        ToastWarning(SMsgGlobalWarning, 2500);
        LogEvent('ToastWarning(SMsgGlobalWarning, 2500)');
      end;
    266:
      begin
        ToastError(SMsgGlobalError, 2500);
        LogEvent('ToastError(SMsgGlobalError, 2500)');
      end;
    267:
      begin
        Id := ToastInfoTitle(SMsgGlobalInfoTitle, SMsgGlobalBodyShort, 3000);
        FLastGlobalToastId := Id;
        LogEvent(Format('ToastInfoTitle -> ID=%d', [Id]));
      end;
    268:
      begin
        Id := ToastSuccessTitle(SMsgGlobalSuccessTitle, SMsgGlobalBodyShort,
          3000);
        FLastGlobalToastId := Id;
        LogEvent(Format('ToastSuccessTitle -> ID=%d', [Id]));
      end;
    269:
      begin
        Id := ToastWarningTitle(SMsgGlobalWarningTitle, SMsgGlobalBodyShort,
          3000);
        FLastGlobalToastId := Id;
        LogEvent(Format('ToastWarningTitle -> ID=%d', [Id]));
      end;
    270:
      begin
        Id := ToastErrorTitle(SMsgGlobalErrorTitle, SMsgGlobalBodyShort, 3000);
        FLastGlobalToastId := Id;
        LogEvent(Format('ToastErrorTitle -> ID=%d', [Id]));
      end;
    271:
      begin
        ToastPersistent(SMsgGlobalPersistent, tkWarning);
        LogEvent('ToastPersistent(SMsgGlobalPersistent, tkWarning)');
      end;
    272:
      begin
        LogEvent(Format('ToastClose(%d)', [FLastGlobalToastId]));
        ToastClose(FLastGlobalToastId);
      end;
    273:
      begin
        ToastClear;
        LogEvent(Format('ToastClear -> global Count=%d', [ToastManager.Count]));
      end;
  end;

  { Keep the value editors in sync with the components }
  case T of
    110..139: EdDateValue.Text := StDateMain.Value;
    140..159: EdWeekValue.Text := StWeekMain.Value;
    160..190: EdTimeValue.Text := StTimeMain.Value;
    191..201, 274..282: EdInlineText.Text := InlineEditDemo.Text;
  end;
  UpdateAllStatus;
end;

{ ---------------------------------------------------------------------------
  Component events
  --------------------------------------------------------------------------- }

procedure TStControlsDemoDFMForm.DateChange(Sender: TObject);
begin
  LogEvent(Format('StDateMain.OnChange: Value=%s DisplayText=%s',
    [StDateMain.Value, StDateMain.DisplayText]));
  UpdateAllStatus;
end;

procedure TStControlsDemoDFMForm.DateMenuPopup(Sender: TObject;
  Menu: TPopupMenu; X, Y: Integer; var Handled: Boolean);
begin
  LogEvent(Format('StDateMain.OnSegmentMenuPopup: items=%d at (%d,%d) Handled=%s',
    [Menu.Items.Count, X, Y, BoolText(Handled)]));
end;

procedure TStControlsDemoDFMForm.WeekChange(Sender: TObject);
begin
  LogEvent(Format('StWeekMain.OnChange: DayOfWeek=%d Value=%s DayName=%s',
    [StWeekMain.DayOfWeek, StWeekMain.Value, StWeekMain.DayName]));
  UpdateAllStatus;
end;

procedure TStControlsDemoDFMForm.WeekMenuPopup(Sender: TObject;
  Menu: TPopupMenu; X, Y: Integer; var Handled: Boolean);
begin
  LogEvent(Format('StWeekMain.OnSegmentMenuPopup: items=%d at (%d,%d) Handled=%s',
    [Menu.Items.Count, X, Y, BoolText(Handled)]));
end;

procedure TStControlsDemoDFMForm.TimeChange(Sender: TObject);
begin
  LogEvent(Format('StTimeMain.OnChange: Value=%s DisplayText=%s AsMilliseconds=%s',
    [StTimeMain.Value, StTimeMain.DisplayText,
     IntToStr(StTimeMain.AsMilliseconds)]));
  UpdateAllStatus;
end;

procedure TStControlsDemoDFMForm.TimeMenuPopup(Sender: TObject;
  Menu: TPopupMenu; X, Y: Integer; var Handled: Boolean);
begin
  LogEvent(Format('StTimeMain.OnSegmentMenuPopup: items=%d at (%d,%d) Handled=%s',
    [Menu.Items.Count, X, Y, BoolText(Handled)]));
end;

procedure TStControlsDemoDFMForm.InlineChange(Sender: TObject);
begin
  if Sender is TInlineEdit then
    LogEvent(Format('InlineEditDemo.OnChange: Name=%s Text=%s',
      [TInlineEdit(Sender).Name, TInlineEdit(Sender).Text]))
  else
    LogEvent('InlineEditDemo.OnChange');
  UpdateAllStatus;
end;

procedure TStControlsDemoDFMForm.InlineCommit(Sender: TObject;
  const NewText: string);
begin
  LogEvent('InlineEditDemo.OnCommit: NewText=' + NewText);
end;

procedure TStControlsDemoDFMForm.InlineMenuItemClick(Sender: TObject;
  Index: Integer; var Handled: Boolean);
begin
  LogEvent(Format('InlineEditDemo.OnMenuItemClick: Index=%d Cmd=%d Caption="%s" Editing=%s',
    [Index, Ord(InlineEditDemo.MenuItems[Index].Command),
     InlineEditDemo.MenuItems[Index].Caption,
     BoolText(InlineEditDemo.Editing)]));
  Handled := False;
end;


procedure TStControlsDemoDFMForm.ToastShowEvent(Sender: TObject;
  AToastId: Integer);
var
  T: TStToast;
begin
  T := Sender as TStToast;
  LogEvent(Format('%s.OnToastShow: ID=%d Count=%d',
    [T.Name, AToastId, T.Count]));
  UpdateAllStatus;
end;

procedure TStControlsDemoDFMForm.ToastClickEvent(Sender: TObject;
  AToastId: Integer; AButton: TMouseButton);
begin
  if AButton = mbRight then
    LogEvent(Format('%s.OnToastClick: ID=%d Button=mbRight',
      [(Sender as TComponent).Name, AToastId]))
  else
    LogEvent(Format('%s.OnToastClick: ID=%d Button=mbLeft',
      [(Sender as TComponent).Name, AToastId]));
end;

procedure TStControlsDemoDFMForm.ToastCloseEvent(Sender: TObject;
  AToastId: Integer);
var
  T: TStToast;
begin
  T := Sender as TStToast;
  LogEvent(Format('%s.OnToastClose: ID=%d Count=%d',
    [T.Name, AToastId, T.Count]));
  UpdateAllStatus;
end;

procedure TStControlsDemoDFMForm.UiTimerTick(Sender: TObject);
begin
  if not FSilentMode then UpdateAllStatus;
end;

{ ---------------------------------------------------------------------------
  "Run all Test*" button handlers
  --------------------------------------------------------------------------- }

procedure TStControlsDemoDFMForm.RunDateTests;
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
    StDateMain.SetValue('2024-06-15');
    StDateMain.TestActivate;
    StDateMain.TestKey('2');
    StDateMain.TestVirtualKey(VK_RIGHT);
    StDateMain.TestPreset('y', 2024);
    StDateMain.TestPreset('m', 12);
    StDateMain.TestPreset('d', 31);
    LogEvent('TestPreset -> Value=' + StDateMain.Value);
    StDateMain.TestSetCaret(0);
    StDateMain.TestSelectChar(0);
    LogEvent(Format('TestHintAt(0)=%s TestSegmentAt(0)=%s TestSlotFromPoint(10,10)=%d',
      [StDateMain.TestHintAt(0), CharText(StDateMain.TestSegmentAt(0)),
       StDateMain.TestSlotFromPoint(10, 10)]));
    StDateMain.TestRealKey(VK_UP, []);
    StDateMain.TestMouseClick(10, 10, mbLeft);
    StDateMain.TestPaintTo(Bmp.Canvas);
    StDateMain.TestLeave;
    Saved := StDateMain.Value;
    StDateMain.TestActivate;
    StDateMain.TestKey('9');
    StDateMain.TestRevert;
    LogEvent(Format('Test* completed: Saved=%s AfterRevert=%s',
      [Saved, StDateMain.Value]));
  finally
    Bmp.Free;
  end;
  StDateMain.SetValue('2026-12-28');
  EdDateValue.Text := StDateMain.Value;
end;

procedure TStControlsDemoDFMForm.RunWeekTests;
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
    StWeekMain.SetValue('2');
    StWeekMain.TestActivate;
    StWeekMain.TestKey('6');
    StWeekMain.TestVirtualKey(VK_DOWN);
    StWeekMain.TestPreset(5);
    LogEvent(Format('TestPreset(5) -> Value=%s Hint=%s Segment=%s Slot=%d',
      [StWeekMain.Value, StWeekMain.TestHintOf(0),
       CharText(StWeekMain.TestSegmentAt(0)),
       StWeekMain.TestSlotFromPoint(10, 10)]));
    StWeekMain.TestMouseClick(10, 10, mbLeft);
    StWeekMain.TestPaintTo(Bmp.Canvas);
    StWeekMain.TestLeave;
    Saved := StWeekMain.Value;
    StWeekMain.TestActivate;
    StWeekMain.TestKey('1');
    StWeekMain.TestRevert;
    LogEvent(Format('Test* completed: Saved=%s AfterRevert=%s',
      [Saved, StWeekMain.Value]));
  finally
    Bmp.Free;
  end;
  StWeekMain.SetValue('3');
  EdWeekValue.Text := StWeekMain.Value;
end;

procedure TStControlsDemoDFMForm.RunTimeTests;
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
    StTimeMain.SetTime(1, 2, 3, 4);
    StTimeMain.TestActivate;
    StTimeMain.TestKey('0');
    StTimeMain.TestSetCaret(0);
    StTimeMain.TestSelectChar(0);
    StTimeMain.TestVirtualKey(VK_RIGHT);
    StTimeMain.TestPreset('h', 7);
    StTimeMain.TestPreset('m', 8);
    StTimeMain.TestPreset('s', 9);
    StTimeMain.TestPreset('x', 100);
    LogEvent('TestPreset -> Value=' + StTimeMain.Value);
    LogEvent(Format('TestHintAt(0)=%s TestSegmentAt(0)=%s CharFromPoint=%d CharIndexFromPoint=%d',
      [StTimeMain.TestHintAt(0), CharText(StTimeMain.TestSegmentAt(0)),
       StTimeMain.TestCharFromPoint(10, 10),
       StTimeMain.TestCharIndexFromPoint(10)]));
    StTimeMain.TestRealKey(VK_UP, []);
    StTimeMain.TestMouseClick(10, 10, mbLeft);
    StTimeMain.TestPaintTo(Bmp.Canvas);
    StTimeMain.TestLeave;
    Saved := StTimeMain.Value;
    StTimeMain.TestActivate;
    StTimeMain.TestKey('9');
    StTimeMain.TestRevert;
    LogEvent(Format('Test* completed: Saved=%s AfterRevert=%s',
      [Saved, StTimeMain.Value]));
  finally
    Bmp.Free;
  end;
  StTimeMain.SetValue('22:30:00,000');
  EdTimeValue.Text := StTimeMain.Value;
end;

{ ---------------------------------------------------------------------------
  Logging, status and common events
  --------------------------------------------------------------------------- }

procedure TStControlsDemoDFMForm.LogEvent(const AMsg: string);
begin
  if FSilentMode then Exit;
  MemoLog.Lines.Add(FormatDateTime('hh:nn:ss', Now) + '  ' + AMsg);
  if MemoLog.Lines.Count > 500 then
  begin
    MemoLog.Lines.BeginUpdate;
    try
      while MemoLog.Lines.Count > 400 do
        MemoLog.Lines.Delete(0);
    finally
      MemoLog.Lines.EndUpdate;
    end;
  end;
  MemoLog.SelStart := Length(MemoLog.Text);
  MemoLog.SelLength := 0;
  MemoLog.Perform(EM_SCROLLCARET, 0, 0);
end;

procedure TStControlsDemoDFMForm.UpdateAllStatus;
begin
  LblDateStatus.Caption := DateStatusText;
  LblWeekStatus.Caption := WeekStatusText;
  LblTimeStatus.Caption := TimeStatusText;
  LblInlineStatus.Caption := InlineStatusText;
  LblToastStatus.Caption := ToastStatusText;
end;

function TStControlsDemoDFMForm.DateStatusText: string;
var
  D: TDateTime;
  DS: string;
begin
  D := StDateMain.AsDate;
  if D > 0 then
    DS := FormatDateTime('yyyy-mm-dd', D)
  else
    DS := '0';
  Result :=
    'DisplayText : ' + StDateMain.DisplayText + #13#10 +
    'Value       : ' + StDateMain.Value + #13#10 +
    'AsDate      : ' + DS + #13#10 +
    'Year        : ' + IntToStr(StDateMain.Year) + #13#10 +
    'Month       : ' + IntToStr(StDateMain.Month) + #13#10 +
    'Day         : ' + IntToStr(StDateMain.Day) + #13#10 +
    'IsEmpty     : ' + BoolText(StDateMain.IsEmpty) + #13#10 +
    'IsComplete  : ' + BoolText(StDateMain.IsComplete) + #13#10 +
    'CaretSlot   : ' + IntToStr(StDateMain.CaretSlot) + #13#10 +
    'Editing     : ' + BoolText(StDateMain.Editing) + #13#10 +
    'SelStart/SelLength : ' + IntToStr(StDateMain.SelStart) + ' / ' +
      IntToStr(StDateMain.SelLength) + #13#10 +
    'ReadOnly    : ' + BoolText(StDateMain.ReadOnly);
end;

function TStControlsDemoDFMForm.WeekStatusText: string;
begin
  Result :=
    'DisplayText : ' + StWeekMain.DisplayText + #13#10 +
    'Value       : ' + StWeekMain.Value + #13#10 +
    'DayOfWeek   : ' + IntToStr(StWeekMain.DayOfWeek) + #13#10 +
    'DayName     : ' + StWeekMain.DayName + #13#10 +
    'Editing     : ' + BoolText(StWeekMain.Editing) + #13#10 +
    'SelStart    : ' + IntToStr(StWeekMain.SelStart) + #13#10 +
    'SelLength   : ' + IntToStr(StWeekMain.SelLength) + #13#10 +
    'ReadOnly    : ' + BoolText(StWeekMain.ReadOnly);
end;

function TStControlsDemoDFMForm.TimeStatusText: string;
begin
  Result :=
    'DisplayText : ' + StTimeMain.DisplayText + #13#10 +
    'Value       : ' + StTimeMain.Value + #13#10 +
    'Hour/Min/Sec/Ms : ' + IntToStr(StTimeMain.Hour) + ' / ' +
      IntToStr(StTimeMain.Minute) + ' / ' + IntToStr(StTimeMain.Second) +
      ' / ' + IntToStr(StTimeMain.Millisecond) + #13#10 +
    'AsMilliseconds : ' + IntToStr(StTimeMain.AsMilliseconds) + #13#10 +
    'AsTime      : ' + FormatFloat('0.00000000', StTimeMain.AsTime) + #13#10 +
    'CaretSlot   : ' + IntToStr(StTimeMain.CaretSlot) + #13#10 +
    'Editing     : ' + BoolText(StTimeMain.Editing) + #13#10 +
    'SelStart/SelLength : ' + IntToStr(StTimeMain.SelStart) + ' / ' +
      IntToStr(StTimeMain.SelLength) + #13#10 +
    'ReadOnly    : ' + BoolText(StTimeMain.ReadOnly);
end;

function TStControlsDemoDFMForm.InlineStatusText: string;
begin
  Result :=
    'Name        : ' + InlineEditDemo.Name + #13#10 +
    'Text        : ' + InlineEditDemo.Text + #13#10 +
    'Editing     : ' + BoolText(InlineEditDemo.Editing) + #13#10 +
    'ReadOnly    : ' + BoolText(InlineEditDemo.ReadOnly) + #13#10 +
    'Alignment   : ' + AlignmentText(InlineEditDemo.Alignment) + #13#10 +
    'EditColor   : ' + ColorHex(InlineEditDemo.EditColor) + #13#10 +
    'EditBorder  : ' + ColorHex(InlineEditDemo.EditBorderColor) + #13#10 +
    'ShowMenu    : ' + BoolText(InlineEditDemo.ShowContextMenu) + #13#10 +
    'MenuItems   : ' + IntToStr(InlineEditDemo.MenuItems.Count);
end;

function TStControlsDemoDFMForm.ToastStatusText: string;
var
  R: TRect;
begin
  R := ToastMain.ToastBounds(0);
  if FLastToastId > 0 then
    R := ToastMain.ToastBounds(FLastToastId);
  Result :=
    'Count       : ' + IntToStr(ToastMain.Count) + #13#10 +
    'Last ID     : ' + IntToStr(FLastToastId) + #13#10 +
    'IsActive    : ' + BoolText(ToastMain.IsActive(FLastToastId)) + #13#10 +
    'Bounds      : (' + IntToStr(R.Left) + ',' + IntToStr(R.Top) + ',' +
      IntToStr(R.Right) + ',' + IntToStr(R.Bottom) + ')' + #13#10 +
    'AltCount    : ' + IntToStr(ToastAlt.Count) + #13#10 +
    'GlobalID    : ' + IntToStr(FLastGlobalToastId) + #13#10 +
    'GlobalActive: ' + BoolText(ToastManager.IsActive(FLastGlobalToastId)) + #13#10 +
    'StToast=ToastManager: ' + BoolText(ToastManager = StToast) + #13#10 +
    'Paused      : ' + BoolText(ToastMain.Paused) + #13#10 +
    'Duration    : ' + IntToStr(ToastMain.Duration) + ' ms' + #13#10 +
    'CloseHint   : ' + ToastMain.CloseHintText;
end;

procedure TStControlsDemoDFMForm.CommonClick(Sender: TObject);
begin
  LogEvent('OnClick: ' + (Sender as TControl).Name);
end;

procedure TStControlsDemoDFMForm.CommonDblClick(Sender: TObject);
begin
  LogEvent('OnDblClick: ' + (Sender as TControl).Name);
end;

procedure TStControlsDemoDFMForm.CommonEnter(Sender: TObject);
begin
  LogEvent('OnEnter: ' + (Sender as TControl).Name);
end;

procedure TStControlsDemoDFMForm.CommonExit(Sender: TObject);
begin
  LogEvent('OnExit: ' + (Sender as TControl).Name);
end;

{$IF RTLVersion >= 18.0}
procedure TStControlsDemoDFMForm.CommonMouseEnter(Sender: TObject);
begin
  LogEvent('OnMouseEnter: ' + (Sender as TControl).Name);
end;

procedure TStControlsDemoDFMForm.CommonMouseLeave(Sender: TObject);
begin
  LogEvent('OnMouseLeave: ' + (Sender as TControl).Name);
end;
{$IFEND}

{ ---------------------------------------------------------------------------
  Self test (StControlsDemoDFM.exe --selftest [report-file])
  --------------------------------------------------------------------------- }

function TStControlsDemoDFMForm.RunSelfTest(const AReportFile: string): Boolean;
var
  Lines: TStringList;
  Failures, Checks: Integer;
  OldSilent: Boolean;
  FileName: string;
  Bmp: TBitmap;
  Id, Id2, AId, BId: Integer;
  R: TRect;
  S: string;
  I: Integer;
  IE: TInlineEdit;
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
    Check(ToastMain.IsActive(ToastId), Format('%s IsActive(%d)', [Name, ToastId]));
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
      { ---------------- DFM-owned components ---------------- }
      Note('--- DFM components ---');
      Check(StDateMain.Owner = Self, 'StDateMain.Owner = Form (DFM)');
      Check(StWeekMain.Owner = Self, 'StWeekMain.Owner = Form (DFM)');
      Check(StTimeMain.Owner = Self, 'StTimeMain.Owner = Form (DFM)');
      Check(InlineEditDemo.Owner = Self, 'InlineEditDemo.Owner = Form (DFM)');
      Check(ToastMain.Owner = Self, 'ToastMain.Owner = Form (DFM)');
      Check(ToastAlt.Owner = Self, 'ToastAlt.Owner = Form (DFM)');
      Check(StDateSecond.Owner = Self, 'StDateSecond.Owner = Form (DFM)');
      Check(InlineSecond.Owner = Self, 'InlineSecond.Owner = Form (DFM)');
      Check(FindComponent('StDateMain') = StDateMain,
        'FindComponent(StDateMain)');
      Check(FindComponent('ToastMain') = ToastMain,
        'FindComponent(ToastMain)');

      { ---------------- TStDateEdit ---------------- }
      Note('--- TStDateEdit ---');
      StDateMain.ReadOnly := False;
      StDateMain.ShowClear := True;
      StDateMain.ShowClearAll := True;
      StDateMain.SetValue('2024-02-29');
      Check(StDateMain.IsComplete, 'Date 2024-02-29 IsComplete');
      CheckInt(StDateMain.Year, 2024, 'Date.Year');
      CheckInt(StDateMain.Month, 2, 'Date.Month');
      CheckInt(StDateMain.Day, 29, 'Date.Day');
      CheckStr(StDateMain.DisplayText, '2024-02-29', 'Date.DisplayText');
      Check(StDateMain.AsDate = EncodeDate(2024, 2, 29), 'Date.AsDate read');
      StDateMain.AsDate := EncodeDate(2025, 1, 31);
      CheckStr(StDateMain.Value, '2025-01-31', 'Date.AsDate write');
      StDateMain.SetValue('2023-02-29');
      Check(StDateMain.IsEmpty, 'Date invalid 2023-02-29 -> empty');
      Check(not StDateMain.IsComplete, 'Date invalid IsComplete=False');
      Check(StDateMain.AsDate = 0, 'Date empty AsDate=0');
      StDateMain.SetValue('20240131');
      CheckStr(StDateMain.Value, '2024-01-31', 'Date SetValue 8 digits');
      StDateMain.SetValue('2024/03/15');
      CheckStr(StDateMain.Value, '2024-03-15', 'Date SetValue slash');
      StDateMain.Clear;
      Check(StDateMain.IsEmpty, 'Date.Clear IsEmpty');
      StDateMain.SetToday;
      Check(StDateMain.IsComplete, 'Date.SetToday IsComplete');
      StDateMain.SetValue('2024-12-31');
      StDateMain.TestActivate;
      StDateMain.StepSegment(1);
      CheckInt(StDateMain.Year, 2025, 'Date.StepSegment(+1) year');
      StDateMain.StepSegment(-1);
      CheckInt(StDateMain.Year, 2024, 'Date.StepSegment(-1) year');
      StDateMain.TestLeave;
      StDateMain.SetValue('2024-02-15');
      CheckInt(StDateMain.DayMenuCount, 29, 'Date.DayMenuCount leap Feb');
      StDateMain.SetValue('2023-02-15');
      CheckInt(StDateMain.DayMenuCount, 28, 'Date.DayMenuCount non-leap Feb');
      StDateMain.Clear;
      CheckInt(StDateMain.DayMenuCount, 31, 'Date.DayMenuCount empty month');
      StDateMain.YearMenuItems.Clear;
      StDateMain.YearMenuItems.Add.Value := 2024;
      StDateMain.YearMenuItems.Add.Value := 2027;
      CheckInt(StDateMain.YearMenuItems.Count, 2, 'Date.YearMenuItems add');
      StDateMain.YearMenuItems.Clear;
      CheckInt(StDateMain.YearMenuItems.Count, 0, 'Date.YearMenuItems clear');
      StDateMain.MonthMenuItems.Clear;
      StDateMain.MonthMenuItems.Add.Value := 6;
      CheckInt(StDateMain.MonthMenuItems.Count, 1, 'Date.MonthMenuItems add');
      StDateMain.MonthMenuItems.Clear;
      StDateMain.DayMenuItems.Clear;
      StDateMain.DayMenuItems.Add.Value := 15;
      CheckInt(StDateMain.DayMenuItems.Count, 1, 'Date.DayMenuItems add');
      StDateMain.DayMenuItems.Clear;

      Bmp := TBitmap.Create;
      try
        Bmp.Width := 260;
        Bmp.Height := 78;
        Bmp.Canvas.Brush.Color := clWhite;
        Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
        StDateMain.SetValue('2024-06-15');
        StDateMain.TestActivate;
        StDateMain.TestKey('2');
        StDateMain.TestVirtualKey(VK_RIGHT);
        StDateMain.TestPreset('y', 2024);
        StDateMain.TestPreset('m', 12);
        StDateMain.TestPreset('d', 31);
        CheckStr(StDateMain.Value, '2024-12-31', 'Date.TestPreset');
        StDateMain.TestSetCaret(0);
        StDateMain.TestSelectChar(0);
        Check(StDateMain.TestSlotFromPoint(10, 10) >= 0,
          'Date.TestSlotFromPoint');
        Check(Length(StDateMain.TestHintAt(0)) > 0, 'Date.TestHintAt');
        Check(Length(CharText(StDateMain.TestSegmentAt(0))) > 0,
          'Date.TestSegmentAt');
        StDateMain.TestRealKey(VK_UP, []);
        StDateMain.TestMouseClick(10, 10, mbLeft);
        StDateMain.TestPaintTo(Bmp.Canvas);
        StDateMain.TestLeave;
        S := StDateMain.Value;
        StDateMain.TestActivate;
        StDateMain.TestKey('9');
        StDateMain.TestRevert;
        CheckStr(StDateMain.Value, S, 'Date.TestRevert restores value');
        Check(not StDateMain.Editing, 'Date.TestRevert leaves edit');
      finally
        Bmp.Free;
      end;
      StDateMain.SetValue('2026-12-28');
      EdDateValue.Text := StDateMain.Value;

      { ---------------- TStWeekEdit ---------------- }
      Note('--- TStWeekEdit ---');
      StWeekMain.ReadOnly := False;
      StWeekMain.ShowClear := True;
      StWeekMain.DayOfWeek := 9;
      CheckInt(StWeekMain.DayOfWeek, 7, 'Week.DayOfWeek clamp high');
      StWeekMain.DayOfWeek := -3;
      CheckInt(StWeekMain.DayOfWeek, 0, 'Week.DayOfWeek clamp low');
      StWeekMain.SetValue(SDemoWeekNameWednesday);
      CheckInt(StWeekMain.DayOfWeek, 3, 'Week.SetValue name');
      CheckStr(StWeekMain.Value, '3', 'Week.Value');
      Check(StWeekMain.DayName <> '', 'Week.DayName non-empty');
      StWeekMain.SetValue(SDemoWeekNameSunday);
      CheckInt(StWeekMain.DayOfWeek, 7, 'Week.SetValue Sunday');
      StWeekMain.DayOfWeek := 6;
      CheckStr(StWeekMain.Value, '6', 'Week.DayOfWeek write');
      StWeekMain.Clear;
      CheckInt(StWeekMain.DayOfWeek, 0, 'Week.Clear');
      CheckInt(ParseWeekDay('3'), 3, 'ParseWeekDay("3")');
      CheckInt(ParseWeekDay(DayCharOf(3)), 3, 'ParseWeekDay(DayCharOf(3))');
      CheckInt(ParseWeekDay(''), -1, 'ParseWeekDay("")');
      Check(DayCharOf(1) <> '', 'DayCharOf(1) non-empty');
      StWeekMain.WeekMenuItems.Clear;
      for I := 1 to 5 do
        StWeekMain.WeekMenuItems.Add.Value := I;
      CheckInt(StWeekMain.WeekMenuItems.Count, 5, 'Week.WeekMenuItems add');
      StWeekMain.WeekMenuItems.Clear;
      CheckInt(StWeekMain.WeekMenuItems.Count, 0, 'Week.WeekMenuItems clear');

      Bmp := TBitmap.Create;
      try
        Bmp.Width := 190;
        Bmp.Height := 78;
        Bmp.Canvas.Brush.Color := clWhite;
        Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
        StWeekMain.SetValue('2');
        StWeekMain.TestActivate;
        StWeekMain.TestKey('6');
        StWeekMain.TestVirtualKey(VK_DOWN);
        StWeekMain.TestPreset(5);
        CheckInt(StWeekMain.DayOfWeek, 5, 'Week.TestPreset');
        Check(StWeekMain.TestHintOf(0) <> '', 'Week.TestHintOf');
        Check(CharText(StWeekMain.TestSegmentAt(0)) <> '',
          'Week.TestSegmentAt');
        Check(StWeekMain.TestSlotFromPoint(10, 10) >= 0,
          'Week.TestSlotFromPoint');
        StWeekMain.TestMouseClick(10, 10, mbLeft);
        StWeekMain.TestPaintTo(Bmp.Canvas);
        StWeekMain.TestLeave;
        S := StWeekMain.Value;
        StWeekMain.TestActivate;
        StWeekMain.TestKey('1');
        StWeekMain.TestRevert;
        CheckStr(StWeekMain.Value, S, 'Week.TestRevert restores value');
        Check(not StWeekMain.Editing, 'Week.TestRevert leaves edit');
      finally
        Bmp.Free;
      end;
      StWeekMain.SetValue('3');
      EdWeekValue.Text := StWeekMain.Value;

      { ---------------- TStTimeEdit ---------------- }
      Note('--- TStTimeEdit ---');
      StTimeMain.ReadOnly := False;
      StTimeMain.ShowClear := True;
      StTimeMain.ShowClearAll := True;
      StTimeMain.SetValue('08:30:00,250');
      CheckStr(StTimeMain.Value, '08:30:00,250', 'Time.SetValue');
      CheckInt(StTimeMain.Hour, 8, 'Time.Hour');
      CheckInt(StTimeMain.Minute, 30, 'Time.Minute');
      CheckInt(StTimeMain.Second, 0, 'Time.Second');
      CheckInt(StTimeMain.Millisecond, 250, 'Time.Millisecond');
      StTimeMain.SetTime(99, -1, 88, 2000);
      CheckStr(StTimeMain.Value, '23:00:59,999', 'Time.SetTime low clamp');
      StTimeMain.SetTime(99, 99, 88, 2000);
      CheckStr(StTimeMain.Value, '23:59:59,999', 'Time.SetTime high clamp');
      StTimeMain.Clear;
      CheckStr(StTimeMain.Value, '00:00:00,000', 'Time.Clear');
      StTimeMain.SetValue('24:00:00,000');
      CheckStr(StTimeMain.Value, '00:00:00,000', 'Time invalid resets to zero');
      StTimeMain.SetValue('235959999');
      CheckStr(StTimeMain.Value, '23:59:59,999', 'Time SetValue 9 digits');
      StTimeMain.AsMilliseconds := 3723004;
      CheckStr(StTimeMain.Value, '01:02:03,004', 'Time.AsMilliseconds write');
      CheckInt(StTimeMain.AsMilliseconds, 3723004, 'Time.AsMilliseconds read');
      StTimeMain.AsMilliseconds := -5;
      CheckStr(StTimeMain.Value, '00:00:00,000', 'Time.AsMilliseconds negative');
      StTimeMain.AsTime := 0.5;
      CheckStr(StTimeMain.Value, '12:00:00,000', 'Time.AsTime 0.5');
      StTimeMain.AsTime := 1.25;
      CheckStr(StTimeMain.Value, '06:00:00,000', 'Time.AsTime 1.25');
      StTimeMain.AsTime := -0.5;
      CheckStr(StTimeMain.Value, '00:00:00,000', 'Time.AsTime negative');
      StTimeMain.SetNow;
      Check((StTimeMain.Hour >= 0) and (StTimeMain.Hour <= 23),
        'Time.SetNow hour');
      StTimeMain.SetTime(23, 59, 58, 500);
      StTimeMain.TestActivate;
      StTimeMain.StepSegment(1);
      CheckInt(StTimeMain.Hour, 0, 'Time.StepSegment(+1) wraps hour');
      StTimeMain.TestLeave;
      StTimeMain.HourMenuItems.Clear;
      StTimeMain.HourMenuItems.Add.Value := 9;
      StTimeMain.HourMenuItems.Add.Value := 18;
      CheckInt(StTimeMain.HourMenuItems.Count, 2, 'Time.HourMenuItems add');
      StTimeMain.HourMenuItems.Clear;
      StTimeMain.MinuteMenuItems.Add.Value := 15;
      CheckInt(StTimeMain.MinuteMenuItems.Count, 1, 'Time.MinuteMenuItems add');
      StTimeMain.MinuteMenuItems.Clear;
      StTimeMain.SecondMenuItems.Add.Value := 30;
      CheckInt(StTimeMain.SecondMenuItems.Count, 1, 'Time.SecondMenuItems add');
      StTimeMain.SecondMenuItems.Clear;
      StTimeMain.MillisecondMenuItems.Add.Value := 500;
      CheckInt(StTimeMain.MillisecondMenuItems.Count, 1,
        'Time.MillisecondMenuItems add');
      StTimeMain.MillisecondMenuItems.Clear;

      Bmp := TBitmap.Create;
      try
        Bmp.Width := 300;
        Bmp.Height := 78;
        Bmp.Canvas.Brush.Color := clWhite;
        Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
        StTimeMain.SetTime(1, 2, 3, 4);
        StTimeMain.TestActivate;
        StTimeMain.TestKey('0');
        StTimeMain.TestSetCaret(0);
        StTimeMain.TestSelectChar(0);
        StTimeMain.TestVirtualKey(VK_RIGHT);
        StTimeMain.TestPreset('h', 7);
        StTimeMain.TestPreset('m', 8);
        StTimeMain.TestPreset('s', 9);
        StTimeMain.TestPreset('x', 100);
        CheckStr(StTimeMain.Value, '07:08:09,100', 'Time.TestPreset');
        Check(Length(StTimeMain.TestHintAt(0)) > 0, 'Time.TestHintAt');
        Check(CharText(StTimeMain.TestSegmentAt(0)) <> '',
          'Time.TestSegmentAt');
        StTimeMain.TestCharFromPoint(10, 10);
        StTimeMain.TestCharIndexFromPoint(10);
        StTimeMain.TestRealKey(VK_UP, []);
        StTimeMain.TestMouseClick(10, 10, mbLeft);
        StTimeMain.TestPaintTo(Bmp.Canvas);
        StTimeMain.TestLeave;
        S := StTimeMain.Value;
        StTimeMain.TestActivate;
        StTimeMain.TestKey('9');
        StTimeMain.TestRevert;
        CheckStr(StTimeMain.Value, S, 'Time.TestRevert restores value');
        Check(not StTimeMain.Editing, 'Time.TestRevert leaves edit');
      finally
        Bmp.Free;
      end;
      StTimeMain.SetValue('22:30:00,000');
      EdTimeValue.Text := StTimeMain.Value;

      { ---------------- TInlineEdit ---------------- }
      Note('--- TInlineEdit ---');
      { Renaming a DFM-bound component unbinds the published form field
        (TComponent.SetReference), so work through a local reference while
        the Name is being changed, then bind the field back. }
      IE := InlineEditDemo;
      IE.OnChange := nil;
      try
        IE.ReadOnly := False;
        IE.Name := 'InlineEditDemo';
        IE.Text := 'InlineEditDemo';
        CheckStr(IE.Text, 'InlineEditDemo', 'Inline initial text');
        IE.Name := 'InlineEditRenamed';
        CheckStr(IE.Text, 'InlineEditRenamed', 'Inline follows Name');
        IE.Text := 'Custom Text';
        IE.Name := 'InlineEditOther';
        CheckStr(IE.Text, 'Custom Text', 'Inline independent text');
        IE.Text := IE.Name;
        CheckStr(IE.Text, 'InlineEditOther', 'Inline restores follow');
        IE.Name := 'InlineEditDemo';
        CheckStr(IE.Text, 'InlineEditDemo', 'Inline follows again');
        IE.ReadOnly := True;
        IE.BeginEdit;
        Check(not IE.Editing, 'Inline.ReadOnly blocks BeginEdit');
        IE.ReadOnly := False;
        IE.Alignment := taCenter;
        Check(IE.Alignment = taCenter, 'Inline.Alignment taCenter');
        IE.Alignment := taRightJustify;
        Check(IE.Alignment = taRightJustify, 'Inline.Alignment right');
        IE.Alignment := taLeftJustify;
        Check(IE.Alignment = taLeftJustify, 'Inline.Alignment left');
        IE.EditColor := clYellow;
        IE.EditBorderColor := clRed;
        Check(IE.EditColor = clYellow, 'Inline.EditColor');
        Check(IE.EditBorderColor = clRed, 'Inline.EditBorderColor');
        IE.CommitText('Committed Text');
        CheckStr(IE.Text, 'Committed Text', 'Inline.CommitText');
        Check(not IE.Editing, 'Inline.CommitText leaves edit');
        IE.BeginEdit;
        Check(IE.Editing, 'Inline.BeginEdit enters edit');
        IE.CancelEdit;
        Check(not IE.Editing, 'Inline.CancelEdit leaves edit');
        CheckStr(IE.Text, 'Committed Text', 'Inline.CancelEdit keeps text');
        Bmp := TBitmap.Create;
        try
          Bmp.Width := 340;
          Bmp.Height := 40;
          Bmp.Canvas.Brush.Color := clWhite;
          Bmp.Canvas.FillRect(Rect(0, 0, Bmp.Width, Bmp.Height));
          IE.TestPaintTo(Bmp.Canvas);
        finally
          Bmp.Free;
        end;
        IE.TestMouseClick(20, 10, mbLeft);
        Check(IE.Editing, 'Inline.TestMouseClick enters edit');
        IE.CancelEdit;
        IE.TestRightClick(20, 10);
        Check(not IE.Editing, 'Inline.TestRightClick label state');
        { Built-in context menu }
        IE.ResetMenuItems;
        CheckInt(IE.MenuItems.Count, 13, 'Inline default MenuItems count');
        Check(IE.MenuItems[0].Command = mcUndo, 'Inline default item 0 Undo');
        Check(IE.MenuItems[6].Command = mcSeparator, 'Inline default item 6 sep');
        Check(IE.MenuItems[10].Command = mcInsertDirectories,
          'Inline default item 10 directories');
        Check(IE.MenuItems[12].Command = mcClear, 'Inline default item 12 Clear');
        Check(IE.DirectoryItems.Count > 0, 'Inline default DirectoryItems');
        IE.BuildContextMenu(IE.Menu);
        CheckInt(IE.Menu.Items.Count, 13, 'Inline BuildContextMenu count');
        IE.ShowContextMenu := False;
        Check(not IE.ShowContextMenu, 'Inline.ShowContextMenu false');
        IE.ShowContextMenu := True;
        Check(IE.ShowContextMenu, 'Inline.ShowContextMenu true');

        IE.Text := 'Hello';
        IE.InsertText(' World');
        CheckStr(IE.EditingText, 'Hello World', 'Inline.InsertText appends');
        IE.CancelEdit;
        IE.Text := '';
        IE.InsertDate;
        CheckStr(IE.EditingText, FormatDateTime('yyyy-mm-dd', Now),
          'Inline.InsertDate');
        IE.CancelEdit;
        IE.Text := 'MenuExec';
        IE.ExecuteMenuItem(7);
        CheckStr(IE.EditingText, 'MenuExec' + FormatDateTime('yyyy-mm-dd', Now),
          'Inline.ExecuteMenuItem InsertDate');
        IE.CancelEdit;
        It := IE.MenuItems.Insert(0);
        It.Command := mcCustom;
        It.Caption := 'Mark';
        It.InsertText := '[] ';
        CheckInt(IE.MenuItems.Count, 14, 'Inline MenuItems insert custom');
        IE.Text := 'X';
        IE.ExecuteMenuItem(0);
        CheckStr(IE.EditingText, 'X[] ', 'Inline custom item insert');
        IE.CancelEdit;
        IE.ResetMenuItems;
        CheckInt(IE.MenuItems.Count, 13, 'Inline.ResetMenuItems count');
        IE.ResetDirectoryItems;
        Check(IE.DirectoryItems.Count > 0, 'Inline.ResetDirectoryItems');
        IE.Text := 'CopyMe';
        IE.CopyToClipboard;
        CheckStr(Clipboard.AsText, 'CopyMe', 'Inline.CopyToClipboard label state');
        IE.Clear;
        CheckStr(IE.Text, '', 'Inline.Clear label state');
        IE.Text := 'InlineEditDemo';

        IE.Name := 'InlineEditDemo';
        IE.Text := 'InlineEditDemo';
        IE.Alignment := taLeftJustify;
        IE.EditColor := clWindow;
        IE.EditBorderColor := clHighlight;
        IE.ShowContextMenu := True;
      finally
        InlineEditDemo := IE;
        IE.OnChange := InlineChange;
      end;
      CboInlineAlign.ItemIndex := 0;
      ChkInlineShowMenu.Checked := InlineEditDemo.ShowContextMenu;
      EdInlineText.Text := InlineEditDemo.Text;

      { ---------------- TStToast properties ---------------- }
      Note('--- TStToast properties ---');
      SetToastDefaults;
      SyncToastControls;
      Check(ToastMain.Kind = tkInfo, 'Toast default Kind');
      CheckInt(ToastMain.Duration, STTOAST_DEFAULT_DURATION,
        'Toast default Duration');
      ToastMain.Kind := tkWarning;
      Check(ToastMain.Kind = tkWarning, 'Toast.Kind write');
      ToastMain.Duration := 3500;
      CheckInt(ToastMain.Duration, 3500, 'Toast.Duration write');
      ToastMain.FadeDuration := 300;
      CheckInt(ToastMain.FadeDuration, 300, 'Toast.FadeDuration write');
      ToastMain.Animation := taSlideUp;
      Check(ToastMain.Animation = taSlideUp, 'Toast.Animation write');
      ToastMain.Position := tpBottomRight;
      Check(ToastMain.Position = tpBottomRight, 'Toast.Position write');
      ToastMain.CustomX := 120;
      CheckInt(ToastMain.CustomX, 120, 'Toast.CustomX write');
      ToastMain.CustomY := 140;
      CheckInt(ToastMain.CustomY, 140, 'Toast.CustomY write');
      ToastMain.Margin := 20;
      CheckInt(ToastMain.Margin, 20, 'Toast.Margin write');
      ToastMain.Spacing := 12;
      CheckInt(ToastMain.Spacing, 12, 'Toast.Spacing write');
      ToastMain.MaxCount := 4;
      CheckInt(ToastMain.MaxCount, 4, 'Toast.MaxCount write');
      ToastMain.Opacity := 200;
      CheckInt(ToastMain.Opacity, 200, 'Toast.Opacity write');
      ToastMain.BorderRadius := 18;
      CheckInt(ToastMain.BorderRadius, 18, 'Toast.BorderRadius write');
      ToastMain.Width := 500;
      CheckInt(ToastMain.Width, 500, 'Toast.Width write');
      ToastMain.MinWidth := 180;
      CheckInt(ToastMain.MinWidth, 180, 'Toast.MinWidth write');
      ToastMain.MinHeight := 64;
      CheckInt(ToastMain.MinHeight, 64, 'Toast.MinHeight write');
      ToastMain.ShowIcon := True;
      Check(ToastMain.ShowIcon, 'Toast.ShowIcon write');
      ToastMain.ShowCloseHint := True;
      Check(ToastMain.ShowCloseHint, 'Toast.ShowCloseHint write');
      ToastMain.CloseHintText := 'Close me';
      CheckStr(ToastMain.CloseHintText, 'Close me', 'Toast.CloseHintText write');
      ToastMain.ClickToClose := True;
      Check(ToastMain.ClickToClose, 'Toast.ClickToClose write');
      ToastMain.PauseOnHover := True;
      Check(ToastMain.PauseOnHover, 'Toast.PauseOnHover write');
      ToastMain.StayOnTop := True;
      Check(ToastMain.StayOnTop, 'Toast.StayOnTop write');
      ToastMain.AllowDuplicate := False;
      Check(not ToastMain.AllowDuplicate, 'Toast.AllowDuplicate write');
      ToastMain.SoundEnabled := True;
      Check(ToastMain.SoundEnabled, 'Toast.SoundEnabled write');
      ToastMain.Paused := True;
      Check(ToastMain.Paused, 'Toast.Paused write true');
      ToastMain.Paused := False;
      Check(not ToastMain.Paused, 'Toast.Paused write false');
      ToastMain.ShowProgress := True;
      Check(ToastMain.ShowProgress, 'Toast.ShowProgress write');
      ToastMain.ProgressColor := clYellow;
      Check(ToastMain.ProgressColor = clYellow, 'Toast.ProgressColor write');
      ToastMain.ShowCloseButton := True;
      Check(ToastMain.ShowCloseButton, 'Toast.ShowCloseButton write');
      ToastMain.UseCustomBackground := True;
      Check(ToastMain.UseCustomBackground, 'Toast.UseCustomBackground write');
      ToastMain.TextColor := clInfoBk;
      Check(ToastMain.TextColor = clInfoBk, 'Toast.TextColor write');
      ToastMain.InfoColor := TColor(RGB(10, 20, 30));
      Check(ToastMain.InfoColor = TColor(RGB(10, 20, 30)),
        'Toast.InfoColor write');
      ToastMain.SuccessColor := TColor(RGB(40, 50, 60));
      Check(ToastMain.SuccessColor = TColor(RGB(40, 50, 60)),
        'Toast.SuccessColor write');
      ToastMain.WarningColor := TColor(RGB(70, 80, 90));
      Check(ToastMain.WarningColor = TColor(RGB(70, 80, 90)),
        'Toast.WarningColor write');
      ToastMain.ErrorColor := TColor(RGB(100, 110, 120));
      Check(ToastMain.ErrorColor = TColor(RGB(100, 110, 120)),
        'Toast.ErrorColor write');
      ToastMain.BackgroundColor := clTeal;
      Check(ToastMain.BackgroundColor = clTeal, 'Toast.BackgroundColor write');
      ToastMain.Font.Name := 'Tahoma';
      ToastMain.Font.Size := 10;
      ToastMain.Font.Style := [fsBold];
      CheckInt(ToastMain.Font.Size, 10, 'Toast.Font write');

      { ---------------- TStToast methods ---------------- }
      Note('--- TStToast methods ---');
      SetToastDefaults;
      SyncToastControls;
      ToastMain.Position := tpBottomRight;
      ToastMain.Duration := 3000;
      ToastMain.MaxCount := 6;
      ToastMain.ShowIcon := True;
      ToastMain.ShowProgress := True;
      ToastMain.ShowCloseButton := True;
      ToastMain.PauseOnHover := True;
      CheckInt(ToastMain.Count, 0, 'Toast initial Count');

      Id := ToastMain.Show('SelfTest Show');
      FLastToastId := Id;
      CheckToast(Id, 'Toast.Show');
      R := ToastMain.ToastBounds(Id);
      Check((R.Right > R.Left) and (R.Bottom > R.Top),
        'Toast.ToastBounds non-empty');
      Check(not ToastMain.IsActive(999999), 'Toast.IsActive unknown ID');
      R := ToastMain.ToastBounds(999999);
      Check((R.Left = 0) and (R.Top = 0) and (R.Right = 0) and (R.Bottom = 0),
        'Toast.ToastBounds unknown ID = zero');

      Id := ToastMain.ShowEx('SelfTest ShowEx', tkSuccess, 2500);
      CheckToast(Id, 'Toast.ShowEx');
      Id := ToastMain.ShowWithTitle('SelfTest title', 'SelfTest body|line 2');
      CheckToast(Id, 'Toast.ShowWithTitle');
      Id := ToastMain.ShowAt('SelfTest ShowAt', Point(60, 60));
      CheckToast(Id, 'Toast.ShowAt(msg)');
      Id := ToastMain.ShowAt('SelfTest ShowAt title', 'SelfTest ShowAt body',
        Point(60, 140), tkWarning, 3000);
      CheckToast(Id, 'Toast.ShowAt(title,msg)');
      Id := ToastMain.Info('SelfTest Info');
      CheckToast(Id, 'Toast.Info(msg)');
      Id := ToastMain.Info('SelfTest Info title', 'SelfTest Info body');
      CheckToast(Id, 'Toast.Info(title,msg)');
      Id := ToastMain.Success('SelfTest Success');
      CheckToast(Id, 'Toast.Success(msg)');
      Id := ToastMain.Success('SelfTest Success title', 'SelfTest Success body');
      CheckToast(Id, 'Toast.Success(title,msg)');
      Id := ToastMain.Warning('SelfTest Warning');
      CheckToast(Id, 'Toast.Warning(msg)');
      Id := ToastMain.Warning('SelfTest Warning title', 'SelfTest Warning body');
      CheckToast(Id, 'Toast.Warning(title,msg)');
      Id := ToastMain.Error('SelfTest Error');
      CheckToast(Id, 'Toast.Error(msg)');
      Id := ToastMain.Error('SelfTest Error title', 'SelfTest Error body');
      CheckToast(Id, 'Toast.Error(title,msg)');
      Id := ToastMain.Persistent('SelfTest Persistent');
      CheckToast(Id, 'Toast.Persistent(msg)');
      Id := ToastMain.Persistent('SelfTest Persistent title', 'SelfTest body');
      CheckToast(Id, 'Toast.Persistent(title,msg)');
      Check(ToastMain.Count <= 6, 'Toast.MaxCount respected');

      ToastMain.CloseAll;
      CheckInt(ToastMain.Count, 0, 'Toast.CloseAll -> Count 0');
      ToastMain.MaxCount := 10;
      ToastMain.AllowDuplicate := False;
      AId := ToastMain.Success('SelfTest duplicate', 3000);
      BId := ToastMain.Success('SelfTest duplicate', 3000);
      Check(AId = BId, 'Toast.AllowDuplicate=False reuses ID');
      CheckInt(ToastMain.Count, 1, 'Toast.AllowDuplicate=False keeps one');
      ToastMain.AllowDuplicate := True;
      ToastMain.Close(AId);
      Check(not ToastMain.IsActive(AId), 'Toast.Close removes toast');

      ToastMain.MaxCount := 2;
      for I := 1 to 4 do
        ToastMain.Info('SelfTest MaxCount ' + IntToStr(I));
      Check(ToastMain.Count <= 2, 'Toast.MaxCount evicts oldest');
      ToastMain.MaxCount := 5;
      ToastMain.CloseAll;
      CheckInt(ToastMain.Count, 0, 'Toast.CloseAll second pass');

      ToastMain.Paused := True;
      Id := ToastMain.Warning('SelfTest Paused');
      CheckToast(Id, 'Toast.Paused show');
      ToastMain.Paused := False;
      ToastMain.CloseAll;

      { ---------------- Second DFM TStToast instance ---------------- }
      Note('--- Second TStToast instance (ToastAlt) ---');
      ToastAlt.CloseAll;
      CheckInt(ToastAlt.Count, 0, 'ToastAlt initial Count');
      Id := ToastAlt.ShowEx('SelfTest Alt', tkSuccess, 2500);
      Check(Id > 0, Format('ToastAlt.ShowEx returns ID=%d', [Id]));
      Check(ToastAlt.IsActive(Id), 'ToastAlt.ShowEx IsActive');
      CheckInt(ToastMain.Count, 0, 'ToastMain unaffected by ToastAlt');
      ToastAlt.CloseAll;
      CheckInt(ToastAlt.Count, 0, 'ToastAlt.CloseAll -> Count 0');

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
