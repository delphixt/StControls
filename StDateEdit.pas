unit StDateEdit;

{ TStDateEdit - masked date input control (yyyy-mm-dd).
  The component is drawn entirely by VCL (no third-party dependencies) and
  shares its look and keyboard/mouse behaviour with TStTimeEdit. }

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
  TStDateContextPopupEvent = procedure(Sender: TObject; Menu: TPopupMenu;
    X, Y: Integer; var Handled: Boolean) of object;

  TStDateEdit = class(TCustomControl)
  private
    FDigits: string;                 // 8 digits: YYYYMMDD
    FActive: Integer;                // active digit slot 0..7
    FSelAll, FEditing, FCaretVisible: Boolean;
    FReadOnly: Boolean;              // ReadOnly: user input cannot change the value
    FSavedDigits: string;
    FPopup: TPopupMenu;
    FOnSegmentMenuPopup: TStDateContextPopupEvent;
    FYearItems, FMonthItems, FDayItems: TStIntMenuItems;
    FShowClear, FShowClearAll: Boolean;
    FCaretTimer: TTimer;
    FHotSeg: Char;                   // 'y' = year, 'm' = month, 'd' = day, #0 = none
    FBound: array[0..10] of Integer; // 11 character boundaries
    FTextTop, FCharH, FLabelTop: Integer;
    FOnChange: TNotifyEvent;         // fired whenever the value really changes
    FLastValue: string;              // last value reported to OnChange
    function  GetDisplayText: string;
    function  GetValue: string;
    function  GetSelStart: Integer;
    function  GetSelLength: Integer;
    function  GetYear: Integer;
    function  GetMonth: Integer;
    function  GetDay: Integer;
    function  GetAsDate: TDateTime;
    procedure SetAsDate(AValue: TDateTime);
    function  GetIsEmpty: Boolean;
    function  GetIsComplete: Boolean;
    procedure Render;
    procedure FocusIfPossible;
    procedure Layout(ACanvas: TCanvas; const S: string);
    procedure DrawTo(ACanvas: TCanvas);
    function  IsValid: Boolean;
    function  SlotOfBoundary(B: Integer): Integer;
    function  SlotAtX(X: Integer): Integer;
    function  CharIndexAtX(X: Integer): Integer;
    function  SegmentOfChar(C: Integer): Char;
    function  SegmentOfSlot(Slot: Integer): Char;
    function  HintOfSegment(Seg: Char): string;
    procedure SetSlot(Slot: Integer);
    procedure SetReadOnly(Value: Boolean);
    procedure SetYearItems(Value: TStIntMenuItems);
    procedure SetMonthItems(Value: TStIntMenuItems);
    procedure SetDayItems(Value: TStIntMenuItems);
    function  IsYearItemsStored: Boolean;
    function  IsMonthItemsStored: Boolean;
    function  IsDayItemsStored: Boolean;
    procedure SetCaret(B: Integer);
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
    procedure   SetToday;
    procedure   StepSegment(Delta: Integer);
    function    DayMenuCount: Integer;

    property DisplayText: string read GetDisplayText;
    property AsDate: TDateTime read GetAsDate write SetAsDate;
    property IsEmpty: Boolean read GetIsEmpty;
    property IsComplete: Boolean read GetIsComplete;
    property Year: Integer read GetYear;
    property Month: Integer read GetMonth;
    property Day: Integer read GetDay;
    property CaretSlot: Integer read FActive;
    property Editing: Boolean read FEditing;
    property SelStart: Integer read GetSelStart;
    property SelLength: Integer read GetSelLength;

  published
    { Design-time date value, format 'yyyy-mm-dd' (also 'yyyy/mm/dd' or 8 digits) }
    property Value: string read GetValue write SetValue;
    property ReadOnly: Boolean read FReadOnly write SetReadOnly default False;
    { Context menu options: show "clear" / "clear all" entries }
    property ShowClear: Boolean read FShowClear write FShowClear default True;
    property ShowClearAll: Boolean read FShowClearAll write FShowClearAll default True;
    { Custom integer presets per segment. Leave a list empty to use the
      built-in dynamic list; a non-empty list replaces it. }
    property YearMenuItems: TStIntMenuItems read FYearItems write SetYearItems
      stored IsYearItemsStored;
    property MonthMenuItems: TStIntMenuItems read FMonthItems write SetMonthItems
      stored IsMonthItemsStored;
    property DayMenuItems: TStIntMenuItems read FDayItems write SetDayItems
      stored IsDayItemsStored;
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
    property OnSegmentMenuPopup: TStDateContextPopupEvent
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
    function    TestSlotFromPoint(X, Y: Integer): Integer;
    procedure   TestRealKey(VK: Word; Shift: TShiftState);
    procedure   TestMouseClick(X, Y: Integer; Button: TMouseButton);
    procedure   TestPaintTo(ACanvas: TCanvas);
  end;

implementation

const
  DateDigitPos: array[0..7] of Integer = (0, 1, 2, 3, 5, 6, 8, 9);
  DateMaskTpl = '0000-00-00';
  DateMaskLen = 10;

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

  MENU_TAG_BASE = 10000;           // menu Tag = Ord(Seg) * 10000 + value
  YEARS_BACK    = 10;              // year menu: current year - 10
  YEARS_AHEAD   = 5;               // year menu: current year + 5

function IsLeapYear(Y: Integer): Boolean;
begin
  // year 0000 means "not entered yet" and is treated as a non-leap year
  Result := (Y > 0) and (Y mod 4 = 0) and
            ((Y mod 100 <> 0) or (Y mod 400 = 0));
end;

function DaysInMonth(Y, M: Integer): Integer;
begin
  case M of
    1, 3, 5, 7, 8, 10, 12: Result := 31;
    4, 6, 9, 11:           Result := 30;
    2:                     if IsLeapYear(Y) then Result := 29
                                            else Result := 28;
  else
    // month not entered (00): cannot tell, list 31 days
    Result := 31;
  end;
end;

function PadInt(V, W: Integer): string;
begin
  Result := IntToStr(V);
  while Length(Result) < W do Result := '0' + Result;
end;

function CurrentYear: Integer;
var
  Y, M, D: Word;
begin
  DecodeDate(Now, Y, M, D);
  Result := Y;
end;

constructor TStDateEdit.Create(AOwner: TComponent);
var
  Bmp: TBitmap;
begin
  inherited Create(AOwner);
  FDigits := '00000000';             // initial 0000-00-00: nothing entered yet
  FLastValue := '0000-00-00';
  FActive := 0;
  FReadOnly := False;
  FShowClear := True;
  FShowClearAll := True;
  FHotSeg := #0;
  FCaretVisible := True;
  ControlStyle := ControlStyle + [csOpaque, csCaptureMouse, csClickEvents,
                                  csDoubleClicks];
  TabStop := True;
  Width := 260;
  Height := 78;
  Font.Name := 'Consolas';
  Font.Size := 22;
  Font.Style := [];
  FPopup := TPopupMenu.Create(Self);
  FYearItems := TStIntMenuItems.Create(Self, 1, 9999, CurrentYear);
  FMonthItems := TStIntMenuItems.Create(Self, 1, 12, 1);
  FDayItems := TStIntMenuItems.Create(Self, 1, 31, 1);
  FCaretTimer := TTimer.Create(Self);
  FCaretTimer.Interval := 530;
  FCaretTimer.Enabled := False;
  FCaretTimer.OnTimer := CaretTick;

  // Measure once so hit testing works before the first paint
  Bmp := TBitmap.Create;
  try
    Layout(Bmp.Canvas, GetDisplayText);
  finally
    Bmp.Free;
  end;
end;

destructor TStDateEdit.Destroy;
begin
  FCaretTimer.Enabled := False;
  FYearItems.Free;
  FMonthItems.Free;
  FDayItems.Free;
  FPopup.Free;
  inherited Destroy;
end;

procedure TStDateEdit.SetYearItems(Value: TStIntMenuItems);
begin
  FYearItems.Assign(Value);
end;

procedure TStDateEdit.SetMonthItems(Value: TStIntMenuItems);
begin
  FMonthItems.Assign(Value);
end;

procedure TStDateEdit.SetDayItems(Value: TStIntMenuItems);
begin
  FDayItems.Assign(Value);
end;

function TStDateEdit.IsYearItemsStored: Boolean;
begin
  Result := FYearItems.Count > 0;
end;

function TStDateEdit.IsMonthItemsStored: Boolean;
begin
  Result := FMonthItems.Count > 0;
end;

function TStDateEdit.IsDayItemsStored: Boolean;
begin
  Result := FDayItems.Count > 0;
end;

procedure TStDateEdit.CaretTick(Sender: TObject);
begin
  if not (FEditing and Focused) then Exit;
  FCaretVisible := not FCaretVisible;
  Invalidate;
end;

function TStDateEdit.GetDisplayText: string;
var
  i: Integer;
begin
  Result := DateMaskTpl;
  for i := 0 to 7 do
    Result[DateDigitPos[i] + 1] := FDigits[i + 1];
end;

function TStDateEdit.GetValue: string;
begin
  Result := GetDisplayText;
end;

function TStDateEdit.GetSelStart: Integer;
begin
  if FSelAll then Result := 0 else Result := DateDigitPos[FActive];
end;

function TStDateEdit.GetSelLength: Integer;
begin
  if FSelAll then Result := DateMaskLen else Result := 0;
end;

function TStDateEdit.GetYear: Integer;
begin
  Result := StrToIntDef(Copy(FDigits, 1, 4), 0);
end;

function TStDateEdit.GetMonth: Integer;
begin
  Result := StrToIntDef(Copy(FDigits, 5, 2), 0);
end;

function TStDateEdit.GetDay: Integer;
begin
  Result := StrToIntDef(Copy(FDigits, 7, 2), 0);
end;

procedure TStDateEdit.Render;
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

procedure TStDateEdit.FocusIfPossible;
begin
  if (not Focused) and Showing and CanFocus then SetFocus;
end;

procedure TStDateEdit.SetValue(const S: string);
var
  i: Integer;
  raw: string;
begin
  if (Length(S) = 10) and ((S[5] = '-') or (S[5] = '/')) and
     ((S[8] = '-') or (S[8] = '/')) then
    raw := Copy(S, 1, 4) + Copy(S, 6, 2) + Copy(S, 9, 2)
  else if Length(S) = 8 then
    raw := S
  else
    Exit;
  for i := 1 to 8 do
    if not ((raw[i] >= '0') and (raw[i] <= '9')) then Exit;
  FDigits := raw;
  if not IsValid then FDigits := '00000000';
  Render;
end;

procedure TStDateEdit.SetReadOnly(Value: Boolean);
begin
  if FReadOnly <> Value then
  begin
    FReadOnly := Value;
    if FReadOnly and FEditing then LeaveEdit;
    Render;
  end;
end;

function TStDateEdit.IsValid: Boolean;
var
  Y, M, D: Integer;
begin
  Y := StrToIntDef(Copy(FDigits, 1, 4), 9999);
  M := StrToIntDef(Copy(FDigits, 5, 2), 99);
  D := StrToIntDef(Copy(FDigits, 7, 2), 99);
  // month/day may be 00 (not entered); otherwise 1..12 and 1..days in month
  Result := (M <= 12) and (D <= DaysInMonth(Y, M));
end;

function TStDateEdit.GetAsDate: TDateTime;
begin
  if (Year >= 1) and (Month >= 1) and (Month <= 12) and (Day >= 1) and IsValid then
    Result := EncodeDate(Year, Month, Day)
  else
    Result := 0;
end;

procedure TStDateEdit.SetAsDate(AValue: TDateTime);
var
  Y, M, D: Word;
begin
  if AValue <= 0 then
  begin
    DeleteAll;
    Exit;
  end;
  DecodeDate(AValue, Y, M, D);
  if (Y < 1) or (Y > 9999) then
  begin
    DeleteAll;
    Exit;
  end;
  SetValue(PadInt(Y, 4) + '-' + PadInt(M, 2) + '-' + PadInt(D, 2));
end;

function TStDateEdit.GetIsEmpty: Boolean;
begin
  Result := (Year = 0) and (Month = 0) and (Day = 0);
end;

function TStDateEdit.GetIsComplete: Boolean;
begin
  Result := (Year >= 1) and (Month >= 1) and (Month <= 12) and (Day >= 1) and
    IsValid;
end;

procedure TStDateEdit.Clear;
begin
  DeleteAll;
end;

procedure TStDateEdit.SetToday;
begin
  SetAsDate(Date);
end;

procedure TStDateEdit.StepSegment(Delta: Integer);
var
  Y, M, D, MaxD: Integer;
begin
  if FSelAll then
  begin
    FSelAll := False;
    FActive := 0;
  end;
  Y := Year;
  M := Month;
  D := Day;
  case SegmentOfSlot(FActive) of
    'y':
      begin
        if Y = 0 then
          Y := CurrentYear
        else
        begin
          Inc(Y, Delta);
          if Y < 1 then Y := 1;
          if Y > 9999 then Y := 9999;
        end;
      end;
    'm':
      begin
        if M = 0 then
        begin
          if Delta > 0 then M := 1 else M := 12;
        end
        else
          M := ((M - 1 + Delta) mod 12 + 12) mod 12 + 1;
      end;
    'd':
      begin
        MaxD := DaysInMonth(Y, M);
        if D = 0 then
        begin
          if Delta > 0 then D := 1 else D := MaxD;
        end
        else
          D := ((D - 1 + Delta) mod MaxD + MaxD) mod MaxD + 1;
      end;
  end;
  // changing year/month can make the day overflow -> clamp to month end
  MaxD := DaysInMonth(Y, M);
  if (M >= 1) and (M <= 12) and (D > MaxD) then D := MaxD;
  FDigits := PadInt(Y, 4) + PadInt(M, 2) + PadInt(D, 2);
  FSelAll := False;
  FCaretVisible := True;
  Render;
end;

function TStDateEdit.DayMenuCount: Integer;
begin
  // days listed in the day menu: 31 without month, real count with a month
  Result := DaysInMonth(GetYear, GetMonth);
end;

function TStDateEdit.SlotOfBoundary(B: Integer): Integer;
var
  L, i: Integer;
begin
  if B <= 0 then begin Result := 0; Exit; end;
  if B > DateMaskLen then B := DateMaskLen;
  L := B - 1;
  for i := 0 to 7 do
    if DateDigitPos[i] = L then begin Result := i; Exit; end;
  for i := 0 to 7 do
    if DateDigitPos[i] >= B then begin Result := i; Exit; end;
  Result := 7;
end;

function TStDateEdit.SlotAtX(X: Integer): Integer;
var
  C, i: Integer;
begin
  if X < FBound[0] then begin Result := 0; Exit; end;
  if X >= FBound[DateMaskLen] then begin Result := 7; Exit; end;
  C := CharIndexAtX(X);
  for i := 0 to 7 do
    if DateDigitPos[i] = C then begin Result := i; Exit; end;
  // on a '-' separator: belong to the nearer digit slot
  for i := 0 to 7 do
    if DateDigitPos[i] > C then
    begin
      if X - FBound[C] < FBound[C + 1] - X then
        Result := i - 1
      else
        Result := i;
      Exit;
    end;
  Result := 7;
end;

function TStDateEdit.CharIndexAtX(X: Integer): Integer;
var
  i: Integer;
begin
  Result := -1;
  for i := 0 to DateMaskLen - 1 do
    if (X >= FBound[i]) and (X < FBound[i + 1]) then
    begin
      Result := i;
      Exit;
    end;
  if X >= FBound[DateMaskLen] then Result := DateMaskLen - 1;
end;

function TStDateEdit.SegmentOfChar(C: Integer): Char;
begin
  case C of
    0..3:  Result := 'y';
    5, 6:  Result := 'm';
    8, 9:  Result := 'd';
  else
    Result := #0;
  end;
end;

function TStDateEdit.SegmentOfSlot(Slot: Integer): Char;
begin
  case Slot of
    0..3:  Result := 'y';
    4, 5:  Result := 'm';
    6, 7:  Result := 'd';
  else
    Result := #0;
  end;
end;

function TStDateEdit.HintOfSegment(Seg: Char): string;
begin
  case Seg of
    'y': Result := StYear;
    'm': Result := StMonth;
    'd': Result := StDay;
  else
    Result := '';
  end;
end;

procedure TStDateEdit.SetSlot(Slot: Integer);
begin
  if Slot < 0 then Slot := 0;
  if Slot > 7 then Slot := 7;
  FSelAll := False;
  FActive := Slot;
  FCaretVisible := True;
  Render;
end;

procedure TStDateEdit.SetCaret(B: Integer);
begin
  SetSlot(SlotOfBoundary(B));
end;

procedure TStDateEdit.TypeDigit(Ch: Char);
var
  old: string;
  p: Integer;
begin
  if FSelAll then
  begin
    FDigits := '00000000';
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
  if FActive < 7 then Inc(FActive);
  FCaretVisible := True;
  Render;
end;

procedure TStDateEdit.DeleteAll;
begin
  FDigits := '00000000';
  FSelAll := False;
  FActive := 0;
  Render;
end;

procedure TStDateEdit.ApplyPreset(Seg: Char; Value: Integer);
var
  Y, M, D, MaxD: Integer;
begin
  case Seg of
    'y':
      begin
        if (Value < 0) or (Value > 9999) then Exit;
        FDigits := PadInt(Value, 4) + Copy(FDigits, 5, 4);
      end;
    'm':
      begin
        if (Value < 0) or (Value > 12) then Exit;
        FDigits := Copy(FDigits, 1, 4) + PadInt(Value, 2) + Copy(FDigits, 7, 2);
      end;
    'd':
      begin
        if Value < 0 then Exit;
        if Value > DaysInMonth(GetYear, GetMonth) then Exit;
        FDigits := Copy(FDigits, 1, 6) + PadInt(Value, 2);
      end;
  else
    Exit;
  end;

  // After changing year/month, clamp the day to the last day of that month
  // (e.g. 2026-01-31 + February -> 2026-02-28; leap year 2024 -> 2024-02-29)
  Y := GetYear;
  M := GetMonth;
  D := GetDay;
  if (M > 0) and (M <= 12) then
  begin
    MaxD := DaysInMonth(Y, M);
    if D > MaxD then
      FDigits := Copy(FDigits, 1, 6) + PadInt(MaxD, 2);
  end;

  FSelAll := False;
  Render;
end;

procedure TStDateEdit.ActivateEdit;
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

procedure TStDateEdit.LeaveEdit;
begin
  FEditing := False;
  FSelAll := False;
  FSavedDigits := FDigits;
  Render;
end;

procedure TStDateEdit.RevertEdit;
begin
  FDigits := FSavedDigits;
  LeaveEdit;
end;

procedure TStDateEdit.Paint;
begin
  DrawTo(Canvas);
end;

procedure TStDateEdit.Layout(ACanvas: TCanvas; const S: string);
var
  i: Integer;
begin
  ACanvas.Font := Font;
  FCharH := ACanvas.TextHeight('0Ag');
  FTextTop := 8;
  FLabelTop := Height - 20;
  for i := 0 to DateMaskLen do
    FBound[i] := 16 + ACanvas.TextWidth(Copy(S, 1, i));
end;

procedure TStDateEdit.DrawTo(ACanvas: TCanvas);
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
      'y': begin Seg0 := 0; Seg1 := 4; end;
      'm': begin Seg0 := 5; Seg1 := 7; end;
    else
      Seg0 := 8; Seg1 := 10;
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
  for i := 0 to DateMaskLen - 1 do
  begin
    Seg := SegmentOfChar(i);
    X := FBound[i];
    R := Rect(X, FTextTop, FBound[i + 1], FTextTop + FCharH);
    ACanvas.Brush.Style := bsSolid;
    if FSelAll and (FEditing or Focused) then
      ACanvas.Brush.Color := CL_SEL_BG
    else if FEditing and (not FSelAll) and (DateDigitPos[FActive] = i) then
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
    else if FEditing and (not FSelAll) and (DateDigitPos[FActive] = i) then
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
    X := FBound[DateDigitPos[FActive]];
    ACanvas.MoveTo(X, FTextTop + 1);
    ACanvas.LineTo(X, FTextTop + FCharH - 1);
  end;

  // bottom labels: year / month / day
  OldFontName := Font.Name;
  OldFontSize := Font.Size;
  ACanvas.Font.Name := 'Microsoft YaHei UI';
  ACanvas.Font.Size := 8;
  ACanvas.Font.Style := [];
  ACanvas.Brush.Style := bsClear;
  ACanvas.Font.Color := CL_LABEL;
  Lbl := StYear; Cx := (FBound[0] + FBound[4]) div 2;
  ACanvas.TextOut(Cx - ACanvas.TextWidth(Lbl) div 2, FLabelTop, Lbl);
  Lbl := StMonth; Cx := (FBound[5] + FBound[7]) div 2;
  ACanvas.TextOut(Cx - ACanvas.TextWidth(Lbl) div 2, FLabelTop, Lbl);
  Lbl := StDay; Cx := (FBound[8] + FBound[10]) div 2;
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

procedure TStDateEdit.WMGetDlgCode(var M: TWMGetDlgCode);
begin
  M.Result := DLGC_WANTARROWS or DLGC_WANTCHARS;
end;

procedure TStDateEdit.KeyPress(var Key: Char);
begin
  Key := #0;
end;

procedure TStDateEdit.KeyDown(var Key: Word; Shift: TShiftState);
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
      else begin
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
    VK_HOME:
      begin
        SetSlot(0);
      end;
    VK_END:
      begin
        SetSlot(7);
      end;
    VK_LEFT:
      begin
        if FActive > 0 then Dec(FActive);
        FCaretVisible := True;
        Render;
      end;
    VK_RIGHT:
      begin
        if FActive < 7 then Inc(FActive);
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

procedure TStDateEdit.DoEnter;
begin
  inherited DoEnter;
  FCaretVisible := True;
  FCaretTimer.Enabled := not FReadOnly;
  Invalidate;
end;

procedure TStDateEdit.DoExit;
begin
  FCaretTimer.Enabled := False;
  LeaveEdit;
  inherited DoExit;
end;

procedure TStDateEdit.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  if Button = mbLeft then
  begin
    FocusIfPossible;
    if FReadOnly then Exit;
    if not FEditing then ActivateEdit
    else SetSlot(SlotAtX(X));
    Exit;
  end;
  if Button = mbRight then
  begin
    if not FReadOnly then ShowSegmentMenu(X, Y);
    Exit;
  end;
  inherited MouseDown(Button, Shift, X, Y);
end;

procedure TStDateEdit.MouseUp(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited MouseUp(Button, Shift, X, Y);
end;

procedure TStDateEdit.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  Seg: Char;
begin
  Seg := SegmentOfSlot(SlotAtX(X));
  if Seg <> FHotSeg then
  begin
    FHotSeg := Seg;
    Hint := HintOfSegment(Seg);
    Invalidate;
  end;
  inherited MouseMove(Shift, X, Y);
end;

procedure TStDateEdit.WMContextMenu(var M: TMessage);
begin
  M.Result := 1;
end;

procedure TStDateEdit.ShowSegmentMenu(X, Y: Integer);
var
  Seg: Char;
  i, MaxDay, CurYear, FirstYear: Integer;
  It: TMenuItem;
  P: TPoint;
  Handled: Boolean;

  procedure AddItem(const ACaption: string; AValue: Integer; ABold: Boolean);
  var
    Item: TMenuItem;
  begin
    Item := TMenuItem.Create(FPopup);
    Item.Caption := ACaption;
    Item.Tag := Ord(Seg) * MENU_TAG_BASE + AValue;
    Item.OnClick := PresetClick;
    Item.Default := ABold;
    FPopup.Items.Add(Item);
  end;

  procedure AddCustom(AList: TStIntMenuItems; AMax, ACurrent: Integer);
  var
    J, V: Integer;
  begin
    for J := 0 to AList.Count - 1 do
    begin
      V := AList.Items[J].Value;
      if (V >= 1) and (V <= AMax) then
        AddItem(IntToStr(V), V, (ACurrent > 0) and (V = ACurrent));
    end;
  end;

begin
  Seg := SegmentOfSlot(SlotAtX(X));
  FPopup.Items.Clear;

  case Seg of
    'y':
      begin
        // custom year list, or recent years (current - 10 .. current + 5)
        if FYearItems.Count > 0 then
          AddCustom(FYearItems, 9999, Year)
        else
        begin
          CurYear := CurrentYear;
          FirstYear := CurYear - YEARS_BACK;
          if FirstYear < 0 then FirstYear := 0;
          for i := FirstYear to CurYear + YEARS_AHEAD do
            AddItem(IntToStr(i), i, i = CurYear);
        end;
      end;
    'm':
      begin
        // custom month list, or always 1..12
        if FMonthItems.Count > 0 then
          AddCustom(FMonthItems, 12, Month)
        else
          for i := 1 to 12 do
            AddItem(IntToStr(i), i, False);
      end;
    'd':
      begin
        // custom day list, or the real days of the entered month
        MaxDay := DayMenuCount;
        if FDayItems.Count > 0 then
          AddCustom(FDayItems, MaxDay, Day)
        else
          for i := 1 to MaxDay do
            AddItem(IntToStr(i), i, False);
      end;
  end;

  if FShowClear or FShowClearAll then
  begin
    It := TMenuItem.Create(FPopup);
    It.Caption := '-';
    FPopup.Items.Add(It);

    if FShowClear then
      AddItem(StMenuClear, 0, False);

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

procedure TStDateEdit.PresetClick(Sender: TObject);
var
  T: Integer;
begin
  T := (Sender as TMenuItem).Tag;
  if T = -2 then DeleteAll
  else ApplyPreset(Char(T div MENU_TAG_BASE), T mod MENU_TAG_BASE);
end;

procedure TStDateEdit.TestActivate;
begin
  ActivateEdit;
end;

procedure TStDateEdit.TestSetCaret(B: Integer);
begin
  SetCaret(B);
end;

procedure TStDateEdit.TestSelectChar(C: Integer);
begin
  SetSlot(SlotOfBoundary(C + 1));
end;

procedure TStDateEdit.TestKey(Ch: Char);
begin
  if (Ch >= '0') and (Ch <= '9') then TypeDigit(Ch);
end;

procedure TStDateEdit.TestVirtualKey(VK: Word);
var
  K: Word;
begin
  K := VK;
  KeyDown(K, []);
end;

procedure TStDateEdit.TestPreset(Seg: Char; Value: Integer);
begin
  ApplyPreset(Seg, Value);
end;

procedure TStDateEdit.TestLeave;
begin
  LeaveEdit;
end;

procedure TStDateEdit.TestRevert;
begin
  RevertEdit;
end;

function TStDateEdit.TestHintAt(C: Integer): string;
begin
  Result := HintOfSegment(SegmentOfChar(C));
end;

function TStDateEdit.TestSegmentAt(C: Integer): Char;
begin
  Result := SegmentOfChar(C);
end;

function TStDateEdit.TestSlotFromPoint(X, Y: Integer): Integer;
begin
  Result := SlotAtX(X);
end;

procedure TStDateEdit.TestRealKey(VK: Word; Shift: TShiftState);
var
  K: Word;
begin
  K := VK;
  KeyDown(K, Shift);
end;

procedure TStDateEdit.TestMouseClick(X, Y: Integer; Button: TMouseButton);
begin
  MouseDown(Button, [], X, Y);
  MouseUp(Button, [], X, Y);
end;

procedure TStDateEdit.TestPaintTo(ACanvas: TCanvas);
begin
  DrawTo(ACanvas);
end;

end.
