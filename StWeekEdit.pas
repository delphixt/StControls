unit StWeekEdit;

{ TStWeekEdit - masked weekday input control (Monday..Sunday in Chinese).
  Drawn entirely by VCL (no third-party dependencies). Look, keyboard
  handling and right-click menus follow TStDateEdit / TStTimeEdit.

  Display: weekday prefix + placeholder when empty, or prefix + day
  character (Mon..Sun) once selected.
  DayOfWeek: 0 = empty, 1 = Monday .. 7 = Sunday. }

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
  TStWeekContextPopupEvent = procedure(Sender: TObject; Menu: TPopupMenu;
    X, Y: Integer; var Handled: Boolean) of object;

  TStWeekEdit = class(TCustomControl)
  private
    FDay: Integer;                   // 0 = empty, 1 = Monday .. 7 = Sunday
    FSelAll, FEditing, FCaretVisible: Boolean;
    FReadOnly: Boolean;              // ReadOnly: user input cannot change the value
    FSavedDay: Integer;
    FPopup: TPopupMenu;
    FOnSegmentMenuPopup: TStWeekContextPopupEvent;
    FWeekItems: TStIntMenuItems;
    FShowClear: Boolean;
    FCaretTimer: TTimer;
    FHotSeg: Char;                   // 'w' = weekday text, #0 = none
    FBound: array[0..3] of Integer;  // text boundaries (0, 2, 3 are used)
    FTextTop, FCharH, FLabelTop: Integer;
    FOnChange: TNotifyEvent;         // fired whenever the value really changes
    FLastValue: string;              // last value reported to OnChange
    function  GetDisplayText: string;
    function  GetValue: string;
    function  GetSelStart: Integer;
    function  GetSelLength: Integer;
    function  GetDayName: string;
    procedure Render;
    procedure FocusIfPossible;
    procedure Layout(ACanvas: TCanvas);
    procedure DrawTo(ACanvas: TCanvas);
    function  SlotAtX(X: Integer): Integer;
    function  HintOfSegment(Seg: Char): string;
    procedure TypeDigit(Ch: Char);
    procedure ClearDay;
    procedure ApplyPreset(Value: Integer);
    procedure StepDay(Delta: Integer);
    procedure SetReadOnly(Value: Boolean);
    procedure SetDayOfWeek(AValue: Integer);
    procedure SetWeekItems(Value: TStIntMenuItems);
    function  IsWeekItemsStored: Boolean;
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

    property DisplayText: string read GetDisplayText;
    property DayOfWeek: Integer read FDay write SetDayOfWeek; // 0 empty, 1 Monday .. 7 Sunday
    property DayName: string read GetDayName;   // '' when empty
    property Editing: Boolean read FEditing;
    property SelStart: Integer read GetSelStart;
    property SelLength: Integer read GetSelLength;

  published
    { Design-time value: '0'..'7' (0 = empty, 1 = Monday .. 7 = Sunday).
      SetValue also accepts '' / the placeholder / full weekday names
      (with prefix) or the single day character. }
    property Value: string read GetValue write SetValue;
    property ReadOnly: Boolean read FReadOnly write SetReadOnly default False;
    { Context menu option: show the "clear" entry }
    property ShowClear: Boolean read FShowClear write FShowClear default True;
    { Custom weekday presets (1 = Monday .. 7 = Sunday). Leave empty to use
      the built-in Monday..Sunday list; a non-empty list replaces it. }
    property WeekMenuItems: TStIntMenuItems read FWeekItems write SetWeekItems
      stored IsWeekItemsStored;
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
    property OnSegmentMenuPopup: TStWeekContextPopupEvent
      read FOnSegmentMenuPopup write FOnSegmentMenuPopup;

    procedure   TestActivate;
    procedure   TestKey(Ch: Char);
    procedure   TestVirtualKey(VK: Word);
    procedure   TestPreset(Value: Integer);
    procedure   TestLeave;
    procedure   TestRevert;
    procedure   TestMouseClick(X, Y: Integer; Button: TMouseButton);
    procedure   TestPaintTo(ACanvas: TCanvas);
    function    TestHintOf(C: Integer): string;
    function    TestSegmentAt(C: Integer): Char;
    function    TestSlotFromPoint(X, Y: Integer): Integer;
  end;

{ Convert between DayOfWeek (0..7) and the localized display text.
  DayCharOf(0) returns the empty placeholder; ParseWeekDay returns -1 when
  the text cannot be recognized. }
function DayCharOf(Day: Integer): string;
function ParseWeekDay(const S: string): Integer;

implementation

const
  CL_BG        : TColor = $00FFFFFF;
  CL_BG_HOT    : TColor = $00FFF6E9;
  CL_SEL_BG    : TColor = $00ED6F2F;
  CL_SEL_FG    : TColor = $00FFFFFF;
  CL_ACT_BG    : TColor = $00FFE8D7;
  CL_ACT_FG    : TColor = $00B33A12;
  CL_TEXT      : TColor = $0037291F;
  CL_LABEL     : TColor = $0094877B;
  CL_BORDER    : TColor = $00ED6F2F;
  CL_IDLE_BDR  : TColor = $00E9DED8;
  CL_BADGE_BG  : TColor = $00FFF0E8;

  MENU_TAG_BASE = 10000;

function DayCharOf(Day: Integer): string;
begin
  case Day of
    1: Result := StDayMon;
    2: Result := StDayTue;
    3: Result := StDayWed;
    4: Result := StDayThu;
    5: Result := StDayFri;
    6: Result := StDaySat;
    7: Result := StDaySun;
  else
    Result := StWeekEmpty;
  end;
end;

function ParseWeekDay(const S: string): Integer;
var
  T: string;
  L: Integer;
begin
  Result := -1;
  T := Trim(S);
  if T = '' then Exit;

  if T = StWeekEmpty then
  begin
    Result := 0;
    Exit;
  end;

  if Length(T) = 1 then
  begin
    if (T[1] >= '0') and (T[1] <= '7') then
    begin
      Result := Ord(T[1]) - Ord('0');
      Exit;
    end;
  end;

  // Strip the optional prefix (full or short form)
  L := Length(StWeekPrefix);
  if (Length(T) > L) and (Copy(T, 1, L) = StWeekPrefix) then
    T := Copy(T, L + 1, MaxInt)
  else
  begin
    L := Length(StWeekShort);
    if (Length(T) > L) and (Copy(T, 1, L) = StWeekShort) then
      T := Copy(T, L + 1, MaxInt);
  end;

  if T = StDayMon then Result := 1
  else if T = StDayTue then Result := 2
  else if T = StDayWed then Result := 3
  else if T = StDayThu then Result := 4
  else if T = StDayFri then Result := 5
  else if T = StDaySat then Result := 6
  else if (T = StDaySun) or (T = StDaySky) then Result := 7;
end;

constructor TStWeekEdit.Create(AOwner: TComponent);
var
  Bmp: TBitmap;
begin
  inherited Create(AOwner);
  FDay := 0;
  FLastValue := '0';
  FReadOnly := False;
  FShowClear := True;
  FHotSeg := #0;
  FCaretVisible := True;
  ControlStyle := ControlStyle + [csOpaque, csCaptureMouse, csClickEvents,
                                  csDoubleClicks];
  TabStop := True;
  Width := 190;
  Height := 78;
  Font.Name := 'Microsoft YaHei UI';
  Font.Size := 22;
  Font.Style := [];
  FPopup := TPopupMenu.Create(Self);
  FWeekItems := TStIntMenuItems.Create(Self, 1, 7, 1);
  FCaretTimer := TTimer.Create(Self);
  FCaretTimer.Interval := 530;
  FCaretTimer.Enabled := False;
  FCaretTimer.OnTimer := CaretTick;

  // Measure once so hit testing works before the first paint
  Bmp := TBitmap.Create;
  try
    Layout(Bmp.Canvas);
  finally
    Bmp.Free;
  end;
end;

destructor TStWeekEdit.Destroy;
begin
  FCaretTimer.Enabled := False;
  FWeekItems.Free;
  FPopup.Free;
  inherited Destroy;
end;

procedure TStWeekEdit.SetWeekItems(Value: TStIntMenuItems);
begin
  FWeekItems.Assign(Value);
end;

function TStWeekEdit.IsWeekItemsStored: Boolean;
begin
  Result := FWeekItems.Count > 0;
end;

procedure TStWeekEdit.CaretTick(Sender: TObject);
begin
  if not (FEditing and Focused) then Exit;
  FCaretVisible := not FCaretVisible;
  Invalidate;
end;

function TStWeekEdit.GetDisplayText: string;
begin
  Result := StWeekPrefix + DayCharOf(FDay);
end;

function TStWeekEdit.GetValue: string;
begin
  Result := IntToStr(FDay);
end;

function TStWeekEdit.GetDayName: string;
begin
  if FDay in [1..7] then
    Result := StWeekPrefix + DayCharOf(FDay)
  else
    Result := '';
end;

function TStWeekEdit.GetSelStart: Integer;
begin
  if FSelAll then Result := 0 else Result := 2;
end;

function TStWeekEdit.GetSelLength: Integer;
begin
  if FSelAll then Result := 3 else Result := 0;
end;

procedure TStWeekEdit.Render;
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

procedure TStWeekEdit.FocusIfPossible;
begin
  if (not Focused) and Showing and CanFocus then SetFocus;
end;

procedure TStWeekEdit.SetValue(const S: string);
var
  D: Integer;
  T: string;
begin
  T := Trim(S);
  if T = '' then
  begin
    Clear;
    Exit;
  end;
  D := ParseWeekDay(T);
  if D >= 0 then
  begin
    FDay := D;
    FSelAll := False;
    Render;
  end;
end;

procedure TStWeekEdit.Clear;
begin
  FDay := 0;
  FSelAll := False;
  FCaretVisible := True;
  Render;
end;

procedure TStWeekEdit.SetDayOfWeek(AValue: Integer);
begin
  if AValue < 0 then AValue := 0
  else if AValue > 7 then AValue := 7;
  if FDay <> AValue then
  begin
    FDay := AValue;
    FSelAll := False;
    FCaretVisible := True;
    Render;
  end;
end;

procedure TStWeekEdit.SetReadOnly(Value: Boolean);
begin
  if FReadOnly <> Value then
  begin
    FReadOnly := Value;
    if FReadOnly and FEditing then LeaveEdit;
    Render;
  end;
end;

procedure TStWeekEdit.TypeDigit(Ch: Char);
begin
  if (Ch < '0') or (Ch > '7') then Exit;
  FSelAll := False;
  if Ch = '0' then
    FDay := 0
  else
    FDay := Ord(Ch) - Ord('0');
  FCaretVisible := True;
  Render;
end;

procedure TStWeekEdit.ClearDay;
begin
  FDay := 0;
  FSelAll := False;
  FCaretVisible := True;
  Render;
end;

procedure TStWeekEdit.ApplyPreset(Value: Integer);
begin
  if (Value < 0) or (Value > 7) then Exit;
  FDay := Value;
  FSelAll := False;
  FCaretVisible := True;
  Render;
end;

procedure TStWeekEdit.StepDay(Delta: Integer);
begin
  if FDay = 0 then
  begin
    if Delta >= 0 then FDay := 1 else FDay := 7;
  end
  else
    FDay := ((FDay - 1 + Delta + 7) mod 7) + 1;
  FSelAll := False;
  FCaretVisible := True;
  Render;
end;

procedure TStWeekEdit.ActivateEdit;
begin
  if FReadOnly then Exit;
  FEditing := True;
  FSelAll := True;
  FCaretVisible := True;
  FSavedDay := FDay;
  FocusIfPossible;
  Render;
end;

procedure TStWeekEdit.LeaveEdit;
begin
  FEditing := False;
  FSelAll := False;
  FSavedDay := FDay;
  Render;
end;

procedure TStWeekEdit.RevertEdit;
begin
  FDay := FSavedDay;
  LeaveEdit;
end;

function TStWeekEdit.SlotAtX(X: Integer): Integer;
begin
  // one segment only
  Result := 0;
end;

function TStWeekEdit.HintOfSegment(Seg: Char): string;
begin
  if Seg = 'w' then Result := StWeekPrefix
  else Result := '';
end;

procedure TStWeekEdit.Paint;
begin
  DrawTo(Canvas);
end;

procedure TStWeekEdit.Layout(ACanvas: TCanvas);
begin
  ACanvas.Font := Font;
  FCharH := ACanvas.TextHeight('0Ag');
  FTextTop := 8;
  FLabelTop := Height - 20;
  FBound[0] := 16;
  FBound[1] := FBound[0];
  FBound[2] := FBound[0] + ACanvas.TextWidth(StWeekPrefix);
  FBound[3] := FBound[2] + ACanvas.TextWidth(DayCharOf(FDay));
end;

procedure TStWeekEdit.DrawTo(ACanvas: TCanvas);
var
  Prefix, DayText, Lbl, Badge: string;
  X, Cx: Integer;
  R: TRect;
  Sel, Active: Boolean;
begin
  Prefix := StWeekPrefix;
  DayText := DayCharOf(FDay);
  Layout(ACanvas);

  // background
  ACanvas.Brush.Style := bsSolid;
  ACanvas.Brush.Color := CL_BG;
  ACanvas.FillRect(Rect(0, 0, Width, Height));

  // hovered highlight
  if (FHotSeg <> #0) and not FSelAll then
  begin
    ACanvas.Brush.Color := CL_BG_HOT;
    ACanvas.FillRect(Rect(FBound[0] - 2, 4, FBound[3] + 2,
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

  ACanvas.Font := Font;
  ACanvas.Brush.Style := bsClear;
  Sel := FSelAll and (FEditing or Focused);

  if Sel then
  begin
    // whole text selected
    ACanvas.Brush.Style := bsSolid;
    ACanvas.Brush.Color := CL_SEL_BG;
    ACanvas.FillRect(Rect(FBound[0], 4, FBound[3] + 2, FTextTop + FCharH + 4));
    ACanvas.Brush.Style := bsClear;
    ACanvas.Font.Color := CL_SEL_FG;
    ACanvas.TextOut(FBound[0], FTextTop, Prefix);
    ACanvas.TextOut(FBound[2], FTextTop, DayText);
  end
  else
  begin
    // fixed weekday prefix
    ACanvas.Font.Color := CL_TEXT;
    ACanvas.TextOut(FBound[0], FTextTop, Prefix);

    // weekday character (highlighted while editing)
    Active := FEditing;
    if Active then
    begin
      ACanvas.Brush.Style := bsSolid;
      ACanvas.Brush.Color := CL_ACT_BG;
      ACanvas.FillRect(Rect(FBound[2], FTextTop, FBound[3], FTextTop + FCharH));
      ACanvas.Brush.Style := bsClear;
      ACanvas.Font.Color := CL_ACT_FG;
    end
    else
      ACanvas.Font.Color := CL_TEXT;
    ACanvas.TextOut(FBound[2], FTextTop, DayText);

    // caret before the weekday character
    if Active and Focused and FCaretVisible then
    begin
      ACanvas.Pen.Color := CL_ACT_FG;
      ACanvas.Pen.Width := 2;
      X := FBound[2];
      ACanvas.MoveTo(X, FTextTop + 1);
      ACanvas.LineTo(X, FTextTop + FCharH - 1);
    end;
  end;

  // bottom label (segment name)
  ACanvas.Font.Name := 'Microsoft YaHei UI';
  ACanvas.Font.Size := 8;
  ACanvas.Font.Style := [];
  ACanvas.Brush.Style := bsClear;
  ACanvas.Font.Color := CL_LABEL;
  Lbl := StWeekPrefix;
  Cx := (FBound[0] + FBound[3]) div 2;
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

  ACanvas.Font := Font;
end;

procedure TStWeekEdit.WMGetDlgCode(var M: TWMGetDlgCode);
begin
  M.Result := DLGC_WANTARROWS or DLGC_WANTCHARS;
end;

procedure TStWeekEdit.KeyPress(var Key: Char);
begin
  Key := #0;
end;

procedure TStWeekEdit.KeyDown(var Key: Word; Shift: TShiftState);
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

  // main keyboard digits: 0 clears, 1..7 = Monday..Sunday
  if (K >= Ord('0')) and (K <= Ord('7')) and (not Ctrl) then
  begin
    TypeDigit(Chr(K));
    Key := 0;
    Exit;
  end;

  // numeric keypad digits
  if (K >= $60) and (K <= $67) and (not Ctrl) then
  begin
    TypeDigit(Chr(Ord('0') + K - $60));
    Key := 0;
    Exit;
  end;

  case K of
    VK_DELETE, VK_BACK:
      begin
        ClearDay;
      end;
    VK_UP:
      begin
        StepDay(1);
      end;
    VK_DOWN:
      begin
        StepDay(-1);
      end;
    VK_LEFT, VK_RIGHT, VK_HOME, VK_END:
      begin
        if FSelAll then
        begin
          FSelAll := False;
          FCaretVisible := True;
          Render;
        end;
      end;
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
          ClearDay;
        end;
      Ord('V'):
        begin
          FSelAll := False;
          SetValue(Clipboard.AsText);
        end;
    end;

  Key := 0;
end;

procedure TStWeekEdit.DoEnter;
begin
  inherited DoEnter;
  FCaretVisible := True;
  FCaretTimer.Enabled := not FReadOnly;
  Invalidate;
end;

procedure TStWeekEdit.DoExit;
begin
  FCaretTimer.Enabled := False;
  LeaveEdit;
  inherited DoExit;
end;

procedure TStWeekEdit.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  if Button = mbLeft then
  begin
    FocusIfPossible;
    if FReadOnly then Exit;
    if not FEditing then
      ActivateEdit
    else
    begin
      FSelAll := False;
      FCaretVisible := True;
      Render;
    end;
    Exit;
  end;
  if Button = mbRight then
  begin
    if not FReadOnly then ShowSegmentMenu(X, Y);
    Exit;
  end;
  inherited MouseDown(Button, Shift, X, Y);
end;

procedure TStWeekEdit.MouseUp(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited MouseUp(Button, Shift, X, Y);
end;

procedure TStWeekEdit.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  Seg: Char;
begin
  if (X >= FBound[0] - 2) and (X <= FBound[3] + 2) then
    Seg := 'w'
  else
    Seg := #0;
  if Seg <> FHotSeg then
  begin
    FHotSeg := Seg;
    Hint := HintOfSegment(Seg);
    Invalidate;
  end;
  inherited MouseMove(Shift, X, Y);
end;

procedure TStWeekEdit.WMContextMenu(var M: TMessage);
begin
  M.Result := 1;
end;

procedure TStWeekEdit.ShowSegmentMenu(X, Y: Integer);
var
  i, V: Integer;
  It: TMenuItem;
  P: TPoint;
  Handled: Boolean;

  procedure AddDay(ADay: Integer);
  var
    Item: TMenuItem;
  begin
    Item := TMenuItem.Create(FPopup);
    Item.Caption := StWeekPrefix + DayCharOf(ADay);
    Item.Tag := Ord('w') * MENU_TAG_BASE + ADay;
    Item.OnClick := PresetClick;
    if ADay = FDay then Item.Default := True;   // current selection in bold
    FPopup.Items.Add(Item);
  end;

begin
  FPopup.Items.Clear;

  // custom weekday list, or the built-in Monday .. Sunday list
  if FWeekItems.Count > 0 then
  begin
    for i := 0 to FWeekItems.Count - 1 do
    begin
      V := FWeekItems.Items[i].Value;
      if (V >= 1) and (V <= 7) then AddDay(V);
    end;
  end
  else
    for i := 1 to 7 do
      AddDay(i);

  if FShowClear then
  begin
    It := TMenuItem.Create(FPopup);
    It.Caption := '-';
    FPopup.Items.Add(It);

    It := TMenuItem.Create(FPopup);
    It.Caption := StMenuClear;
    It.Tag := Ord('w') * MENU_TAG_BASE;
    It.OnClick := PresetClick;
    FPopup.Items.Add(It);
  end;

  Handled := False;
  if Assigned(FOnSegmentMenuPopup) then
    FOnSegmentMenuPopup(Self, FPopup, X, Y, Handled);
  if Handled then Exit;

  P := ClientToScreen(Point(X, Y));
  FPopup.Popup(P.X, P.Y);
end;

procedure TStWeekEdit.PresetClick(Sender: TObject);
var
  T: Integer;
begin
  T := (Sender as TMenuItem).Tag;
  if T = -2 then ClearDay
  else ApplyPreset(T mod MENU_TAG_BASE);
end;

procedure TStWeekEdit.TestActivate;
begin
  ActivateEdit;
end;

procedure TStWeekEdit.TestKey(Ch: Char);
begin
  if (Ch >= '0') and (Ch <= '7') then TypeDigit(Ch);
end;

procedure TStWeekEdit.TestVirtualKey(VK: Word);
var
  K: Word;
begin
  K := VK;
  KeyDown(K, []);
end;

procedure TStWeekEdit.TestPreset(Value: Integer);
begin
  ApplyPreset(Value);
end;

procedure TStWeekEdit.TestLeave;
begin
  LeaveEdit;
end;

procedure TStWeekEdit.TestRevert;
begin
  RevertEdit;
end;

procedure TStWeekEdit.TestMouseClick(X, Y: Integer; Button: TMouseButton);
begin
  MouseDown(Button, [], X, Y);
  MouseUp(Button, [], X, Y);
end;

procedure TStWeekEdit.TestPaintTo(ACanvas: TCanvas);
begin
  DrawTo(ACanvas);
end;

function TStWeekEdit.TestHintOf(C: Integer): string;
begin
  if (C >= 0) and (C <= 2) then
    Result := HintOfSegment('w')
  else
    Result := '';
end;

function TStWeekEdit.TestSegmentAt(C: Integer): Char;
begin
  if (C >= 0) and (C <= 2) then Result := 'w'
  else Result := #0;
end;

function TStWeekEdit.TestSlotFromPoint(X, Y: Integer): Integer;
begin
  Result := SlotAtX(X);
end;

end.
