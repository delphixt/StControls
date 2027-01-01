unit InlineEdit_vcl;

{ TInlineEdit - label that turns into an in-place editor.
  In label state it paints its Text; a left click (or BeginEdit) shows an
  embedded TEdit. Enter or losing focus commits, Esc cancels.

  The control also owns a fully configurable built-in right-click menu
  (label state and edit state). Its entries live in the published MenuItems
  collection; the default preset offers undo/cut/copy/paste/delete/select all,
  date/time insertion, common folders (DirectoryItems), clear and separators.
  MenuItems is stored in the DFM only when it differs from this default. }

interface

{$IF RTLVersion >= 23.0}
uses
  Winapi.Windows, Winapi.Messages,
  System.Classes, System.SysUtils, System.Types,
  Vcl.Controls, Vcl.StdCtrls, Vcl.Graphics, Vcl.Forms, Vcl.Menus, Vcl.Clipbrd,
  StConsts;
{$ELSE}
uses
  Windows, Messages,
  Classes, SysUtils, Types,
  Controls, StdCtrls, Graphics, Forms, Menus, Clipbrd,
  StConsts;
{$IFEND}

type
  TInlineEditCommitEvent = procedure(Sender: TObject; const NewText: string) of object;
  TInlineEditLabelContextEvent = procedure(Sender: TObject; X, Y: Integer) of object;
  TInlineEditMenuClickEvent = procedure(Sender: TObject; Index: Integer;
    var Handled: Boolean) of object;

  { Command performed by a built-in right-click menu item.
    mcCustom inserts the item's InsertText at the caret. }
  TInlineEditMenuCommand = (
    mcCustom,
    mcSeparator,
    mcUndo, mcCut, mcCopy, mcPaste, mcDelete, mcSelectAll,
    mcClear,
    mcInsertDate, mcInsertTime, mcInsertDateTime,
    mcInsertDirectories
  );

  TInlineEditMenuItem = class(TCollectionItem)
  private
    FCommand: TInlineEditMenuCommand;
    FCaption: string;
    FInsertText: string;
    FVisible: Boolean;
    FEnabled: Boolean;
    procedure SetCommand(Value: TInlineEditMenuCommand);
    procedure SetCaption(const Value: string);
    procedure SetInsertText(const Value: string);
    procedure SetVisible(Value: Boolean);
    procedure SetEnabled(Value: Boolean);
  protected
    function GetDisplayName: string; override;
  public
    constructor Create(Collection: TCollection); override;
    procedure Assign(Source: TPersistent); override;
  published
    { What the item does. mcCustom inserts InsertText. }
    property Command: TInlineEditMenuCommand read FCommand write SetCommand default mcCustom;
    { Menu text. Leave empty to use the built-in localized caption of Command. }
    property Caption: string read FCaption write SetCaption;
    { Text inserted by mcCustom. Ignored by the other commands. }
    property InsertText: string read FInsertText write SetInsertText;
    property Visible: Boolean read FVisible write SetVisible default True;
    property Enabled: Boolean read FEnabled write SetEnabled default True;
  end;

  TInlineEditMenuItems = class(TOwnedCollection)
  private
    function GetItem(Index: Integer): TInlineEditMenuItem;
    procedure SetItem(Index: Integer; Value: TInlineEditMenuItem);
  public
    constructor Create(AOwner: TPersistent);
    function Add: TInlineEditMenuItem; reintroduce;
    function Insert(Index: Integer): TInlineEditMenuItem; reintroduce;
    property Items[Index: Integer]: TInlineEditMenuItem read GetItem write SetItem; default;
  end;

  TInlineEdit = class(TCustomControl)
  private
    FText: string;
    FEdit: TEdit;
    FEditing: Boolean;
    FReadOnly: Boolean;             // ReadOnly: user cannot start editing
    FAutoText: Boolean;             // Text still follows the component Name
    FOnCommit: TInlineEditCommitEvent;
    FOnLabelContext: TInlineEditLabelContextEvent;
    FOnMenuItemClick: TInlineEditMenuClickEvent;
    FEditColor: TColor;
    FEditBorderColor: TColor;
    FAlignment: TAlignment;
    FOnChange: TNotifyEvent;
    { Built-in right-click menu }
    FShowContextMenu: Boolean;
    FMenuItems: TInlineEditMenuItems;
    FDirectoryItems: TStrings;
    FPopup: TPopupMenu;
    FInsertDateFormat: string;
    FInsertTimeFormat: string;
    procedure EnsureEdit;
    procedure ApplyEditAlignment;
    procedure ShowEditor;
    procedure HideEditor;
    procedure EditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure EditKeyPress(Sender: TObject; var Key: Char);
    procedure EditExit(Sender: TObject);
    procedure DoCommit(const NewText: string);
    procedure SetText(const Value: string);
    procedure SetReadOnly(Value: Boolean);
    procedure SetAlignment(Value: TAlignment);
    procedure DrawTo(ACanvas: TCanvas);
    function  GetEditingText: string;
    function  GetIsEmpty: Boolean;
    procedure SetShowContextMenu(Value: Boolean);
    procedure SetMenuItems(Value: TInlineEditMenuItems);
    procedure SetDirectoryItems(Value: TStrings);
    procedure SetInsertDateFormat(const Value: string);
    procedure SetInsertTimeFormat(const Value: string);
    function  IsMenuItemsStored: Boolean;
    function  IsDirectoryItemsStored: Boolean;
    function  IsDateFormatStored: Boolean;
    function  IsTimeFormatStored: Boolean;
    procedure BuildDefaultDirectories(AList: TStrings);
    procedure EnsurePopup;
    procedure PopupOpening(Sender: TObject);
    procedure MenuItemClick(Sender: TObject);
    procedure DirectoryItemClick(Sender: TObject);
    function  IsItemAvailable(AItem: TInlineEditMenuItem): Boolean;
    procedure SyncEditorPopupMenu;
    procedure WMSetFocus(var M: TWMSetFocus); message WM_SETFOCUS;
    procedure WMContextMenu(var M: TMessage); message WM_CONTEXTMENU;
  protected
    procedure SetName(const NewName: TComponentName); override;
    procedure Paint; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure Resize; override;
    procedure DoEnter; override;
    procedure DoExit; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor  Destroy; override;
    procedure   BeginEdit;               // enter edit state
    procedure   CancelEdit;              // leave edit state without commit
    procedure   CommitText(const S: string);
    { Convenience methods }
    procedure   Clear;                   // clear the text (label state commits '')
    procedure   SelectAll;               // enter edit state (if needed) and select all
    procedure   InsertText(const S: string); // insert at caret / append in label state
    procedure   InsertDate;              // insert current date using InsertDateFormat
    procedure   InsertTime;              // insert current time using InsertTimeFormat
    procedure   InsertDateTime;          // insert date + space + time
    procedure   CopyToClipboard;         // copy selection (edit state) or whole text
    { Built-in context menu }
    procedure   ResetMenuItems;          // restore the default MenuItems preset
    procedure   ResetDirectoryItems;     // restore the default DirectoryItems list
    procedure   BuildContextMenu(AMenu: TPopupMenu); // fill any TPopupMenu
    procedure   PopupContextMenu; overload;
    procedure   PopupContextMenu(X, Y: Integer); overload;
    procedure   ExecuteMenuItem(Index: Integer);
    { Test helpers }
    procedure   TestMouseClick(X, Y: Integer; Button: TMouseButton);
    procedure   TestPaintTo(ACanvas: TCanvas);
    procedure   TestRightClick(X, Y: Integer);
    property    Editing: Boolean read FEditing;
    property    EditingText: string read GetEditingText;
    property    IsEmpty: Boolean read GetIsEmpty;
    property    Menu: TPopupMenu read FPopup;
  published
    property Text: string read FText write SetText;
    property ReadOnly: Boolean read FReadOnly write SetReadOnly default False;
    property Alignment: TAlignment read FAlignment write SetAlignment default taLeftJustify;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnCommit: TInlineEditCommitEvent read FOnCommit write FOnCommit;
    property OnLabelContext: TInlineEditLabelContextEvent read FOnLabelContext write FOnLabelContext;
    property OnMenuItemClick: TInlineEditMenuClickEvent read FOnMenuItemClick write FOnMenuItemClick;
    property EditColor: TColor read FEditColor write FEditColor default clWindow;
    property EditBorderColor: TColor read FEditBorderColor write FEditBorderColor default clHighlight;
    { Context menu options }
    property ShowContextMenu: Boolean read FShowContextMenu write SetShowContextMenu default True;
    property MenuItems: TInlineEditMenuItems read FMenuItems write SetMenuItems
      stored IsMenuItemsStored;
    property DirectoryItems: TStrings read FDirectoryItems write SetDirectoryItems
      stored IsDirectoryItemsStored;
    property InsertDateFormat: string read FInsertDateFormat write SetInsertDateFormat
      stored IsDateFormatStored;
    property InsertTimeFormat: string read FInsertTimeFormat write SetInsertTimeFormat
      stored IsTimeFormatStored;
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
  end;

implementation

const
  DEF_DATE_FORMAT = 'yyyy-mm-dd';
  DEF_TIME_FORMAT = 'hh:nn:ss';
  CF_UNICODETEXT_ST = 13;          // CF_UNICODETEXT (not in old D7 headers)
  EM_CANUNDO_MSG = $00C6;
  EM_UNDO_MSG = $00C7;
  DIR_TAG_BASE = -2;               // menu Tag = DIR_TAG_BASE - index into DirectoryItems

  DefaultMenuCommands: array[0..12] of TInlineEditMenuCommand = (
    mcUndo, mcCut, mcCopy, mcPaste, mcDelete, mcSelectAll,
    mcSeparator,
    mcInsertDate, mcInsertTime, mcInsertDateTime, mcInsertDirectories,
    mcSeparator,
    mcClear
  );

function DefaultMenuCaption(ACommand: TInlineEditMenuCommand): string;
begin
  case ACommand of
    mcUndo:              Result := StMenuUndo;
    mcCut:               Result := StMenuCut;
    mcCopy:              Result := StMenuCopy;
    mcPaste:             Result := StMenuPaste;
    mcDelete:            Result := StMenuDelete;
    mcSelectAll:         Result := StMenuSelectAll;
    mcClear:             Result := StMenuClearText;
    mcInsertDate:        Result := StMenuInsertDate;
    mcInsertTime:        Result := StMenuInsertTime;
    mcInsertDateTime:    Result := StMenuInsertDateTime;
    mcInsertDirectories: Result := StMenuDirectories;
    mcSeparator:         Result := '-';
  else
    Result := '';
  end;
end;

function TrimPath(const S: string): string;
begin
  Result := S;
  while (Length(Result) > 3) and (Result[Length(Result)] = '\') do
    SetLength(Result, Length(Result) - 1);
  if (Length(Result) = 2) and (Result[2] = ':') then
    Result := Result + '\';
end;

function EnvValue(const AName: string): string;
var
  Buf: array[0..1023] of Char;
  N: DWORD;
begin
  N := GetEnvironmentVariable(PChar(AName), @Buf[0],
    SizeOf(Buf) div SizeOf(Char));
  if (N > 0) and (N < DWORD(SizeOf(Buf) div SizeOf(Char))) then
    SetString(Result, PChar(@Buf[0]), N)
  else
    Result := '';
end;

function TempDirectory: string;
var
  Buf: array[0..MAX_PATH] of Char;
  N: DWORD;
begin
  N := GetTempPath(SizeOf(Buf) div SizeOf(Char), @Buf[0]);
  if (N > 0) and (N <= DWORD(SizeOf(Buf) div SizeOf(Char))) then
    SetString(Result, PChar(@Buf[0]), N)
  else
    Result := '';
end;

function WindowsDirectoryPath: string;
var
  Buf: array[0..MAX_PATH] of Char;
  N: UINT;
begin
  N := GetWindowsDirectory(@Buf[0], SizeOf(Buf) div SizeOf(Char));
  if (N > 0) and (N < UINT(SizeOf(Buf) div SizeOf(Char))) then
    SetString(Result, PChar(@Buf[0]), N)
  else
    Result := '';
end;

function ClipboardHasText: Boolean;
begin
  try
    Result := Clipboard.HasFormat(CF_TEXT) or
      Clipboard.HasFormat(CF_UNICODETEXT_ST);
  except
    Result := False;
  end;
end;

function ClipboardGetText: string;
begin
  Result := '';
  try
    if Clipboard.HasFormat(CF_TEXT) or
       Clipboard.HasFormat(CF_UNICODETEXT_ST) then
      Result := Clipboard.AsText;
  except
    Result := '';
  end;
end;

procedure ClipboardSetText(const S: string);
begin
  try
    Clipboard.AsText := S;
  except
  end;
end;

function FormatNowSafe(const AFormat, AFallback: string): string;
var
  Fmt: string;
begin
  Fmt := AFormat;
  if Fmt = '' then Fmt := AFallback;
  try
    Result := FormatDateTime(Fmt, Now);
  except
    Result := FormatDateTime(AFallback, Now);
  end;
end;

{ Split a DirectoryItems line "Caption=Path" (or just "Path") into its parts.
  Blank lines are skipped. }
function SplitDirectoryEntry(const ALine: string; out ACaption,
  APath: string): Boolean;
var
  P: Integer;
  S: string;
begin
  S := Trim(ALine);
  Result := S <> '';
  ACaption := '';
  APath := '';
  if not Result then Exit;
  P := Pos('=', S);
  if P > 0 then
  begin
    ACaption := Trim(Copy(S, 1, P - 1));
    APath := Trim(Copy(S, P + 1, MaxInt));
  end
  else
    APath := S;
  if ACaption = '' then ACaption := APath;
  Result := APath <> '';
end;

{ TInlineEditMenuItem }

constructor TInlineEditMenuItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FCommand := mcCustom;
  FCaption := '';
  FInsertText := '';
  FVisible := True;
  FEnabled := True;
end;

procedure TInlineEditMenuItem.Assign(Source: TPersistent);
begin
  if Source is TInlineEditMenuItem then
  begin
    FCommand := TInlineEditMenuItem(Source).Command;
    FCaption := TInlineEditMenuItem(Source).Caption;
    FInsertText := TInlineEditMenuItem(Source).InsertText;
    FVisible := TInlineEditMenuItem(Source).Visible;
    FEnabled := TInlineEditMenuItem(Source).Enabled;
    Changed(False);
  end
  else
    inherited Assign(Source);
end;

function TInlineEditMenuItem.GetDisplayName: string;
begin
  Result := FCaption;
  if Result = '' then Result := DefaultMenuCaption(FCommand);
  if (Result = '') and (FCommand = mcCustom) then Result := FInsertText;
  if Result = '' then Result := '?';
end;

procedure TInlineEditMenuItem.SetCommand(Value: TInlineEditMenuCommand);
begin
  if FCommand <> Value then
  begin
    FCommand := Value;
    Changed(False);
  end;
end;

procedure TInlineEditMenuItem.SetCaption(const Value: string);
begin
  if FCaption <> Value then
  begin
    FCaption := Value;
    Changed(False);
  end;
end;

procedure TInlineEditMenuItem.SetInsertText(const Value: string);
begin
  if FInsertText <> Value then
  begin
    FInsertText := Value;
    Changed(False);
  end;
end;

procedure TInlineEditMenuItem.SetVisible(Value: Boolean);
begin
  if FVisible <> Value then
  begin
    FVisible := Value;
    Changed(False);
  end;
end;

procedure TInlineEditMenuItem.SetEnabled(Value: Boolean);
begin
  if FEnabled <> Value then
  begin
    FEnabled := Value;
    Changed(False);
  end;
end;

{ TInlineEditMenuItems }

constructor TInlineEditMenuItems.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner, TInlineEditMenuItem);
end;

function TInlineEditMenuItems.Add: TInlineEditMenuItem;
begin
  Result := TInlineEditMenuItem(inherited Add);
end;

function TInlineEditMenuItems.Insert(Index: Integer): TInlineEditMenuItem;
begin
  Result := TInlineEditMenuItem(inherited Insert(Index));
end;

function TInlineEditMenuItems.GetItem(Index: Integer): TInlineEditMenuItem;
begin
  Result := TInlineEditMenuItem(inherited GetItem(Index));
end;

procedure TInlineEditMenuItems.SetItem(Index: Integer; Value: TInlineEditMenuItem);
begin
  inherited SetItem(Index, Value);
end;

{ TInlineEdit }

constructor TInlineEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csOpaque, csCaptureMouse, csClickEvents,
                                  csDoubleClicks];
  FText := '';
  FAutoText := True;              // until Text is set explicitly it mirrors Name
  FEditing := False;
  FReadOnly := False;
  FEdit := nil;
  FEditColor := clWindow;
  FEditBorderColor := clHighlight;
  FAlignment := taLeftJustify;
  FShowContextMenu := True;
  FInsertDateFormat := DEF_DATE_FORMAT;
  FInsertTimeFormat := DEF_TIME_FORMAT;
  FMenuItems := TInlineEditMenuItems.Create(Self);
  FDirectoryItems := TStringList.Create;
  BuildDefaultDirectories(FDirectoryItems);
  ResetMenuItems;
  TabStop := True;
  Width := 180;
  Height := 24;
  ParentColor := True;
end;

destructor TInlineEdit.Destroy;
begin
  // FEdit is owned by Self (its Parent) and freed by the VCL
  FEdit := nil;
  FMenuItems.Free;
  FDirectoryItems.Free;
  FPopup.Free;
  inherited Destroy;
end;

procedure TInlineEdit.BuildDefaultDirectories(AList: TStrings);
var
  Profile, AppDir, DirPath: string;
begin
  Profile := EnvValue('USERPROFILE');
  if Profile <> '' then
  begin
    AList.Add(StDirProfile + '=' + TrimPath(Profile));
    AList.Add(StDirDesktop + '=' + TrimPath(Profile + '\Desktop'));
    AList.Add(StDirDocuments + '=' + TrimPath(Profile + '\Documents'));
    AList.Add(StDirDownloads + '=' + TrimPath(Profile + '\Downloads'));
  end;
  AppDir := ExtractFilePath(ParamStr(0));
  if AppDir <> '' then
    AList.Add(StDirApp + '=' + TrimPath(AppDir));
  DirPath := GetCurrentDir;
  if DirPath <> '' then
    AList.Add(StDirCurrent + '=' + TrimPath(DirPath));
  DirPath := TempDirectory;
  if DirPath <> '' then
    AList.Add(StDirTemp + '=' + TrimPath(DirPath));
  DirPath := WindowsDirectoryPath;
  if DirPath <> '' then
    AList.Add(StDirWindows + '=' + TrimPath(DirPath));
end;

procedure TInlineEdit.ResetMenuItems;
var
  I: Integer;
  It: TInlineEditMenuItem;
begin
  FMenuItems.BeginUpdate;
  try
    FMenuItems.Clear;
    for I := Low(DefaultMenuCommands) to High(DefaultMenuCommands) do
    begin
      It := FMenuItems.Add;
      It.Command := DefaultMenuCommands[I];
    end;
  finally
    FMenuItems.EndUpdate;
  end;
end;

procedure TInlineEdit.ResetDirectoryItems;
begin
  FDirectoryItems.BeginUpdate;
  try
    FDirectoryItems.Clear;
    BuildDefaultDirectories(FDirectoryItems);
  finally
    FDirectoryItems.EndUpdate;
  end;
end;

function TInlineEdit.IsMenuItemsStored: Boolean;
var
  I: Integer;
  It: TInlineEditMenuItem;
begin
  Result := True;
  if FMenuItems.Count <> Length(DefaultMenuCommands) then Exit;
  for I := 0 to FMenuItems.Count - 1 do
  begin
    It := FMenuItems[I];
    if (It.Command <> DefaultMenuCommands[I]) or (It.Caption <> '') or
       (It.InsertText <> '') or (not It.Visible) or (not It.Enabled) then
      Exit;
  end;
  Result := False;
end;

function TInlineEdit.IsDirectoryItemsStored: Boolean;
var
  Def: TStringList;
  I: Integer;
begin
  Result := True;
  Def := TStringList.Create;
  try
    BuildDefaultDirectories(Def);
    if Def.Count <> FDirectoryItems.Count then Exit;
    for I := 0 to Def.Count - 1 do
      if Def[I] <> FDirectoryItems[I] then Exit;
    Result := False;
  finally
    Def.Free;
  end;
end;

function TInlineEdit.IsDateFormatStored: Boolean;
begin
  Result := FInsertDateFormat <> DEF_DATE_FORMAT;
end;

function TInlineEdit.IsTimeFormatStored: Boolean;
begin
  Result := FInsertTimeFormat <> DEF_TIME_FORMAT;
end;

procedure TInlineEdit.SetMenuItems(Value: TInlineEditMenuItems);
begin
  if (Value <> nil) and (Value <> FMenuItems) then
    FMenuItems.Assign(Value);
end;

procedure TInlineEdit.SetDirectoryItems(Value: TStrings);
begin
  if (Value <> nil) and (Value <> FDirectoryItems) then
    FDirectoryItems.Assign(Value);
end;

procedure TInlineEdit.SetInsertDateFormat(const Value: string);
begin
  if Value = '' then
  begin
    if FInsertDateFormat <> DEF_DATE_FORMAT then
      FInsertDateFormat := DEF_DATE_FORMAT;
  end
  else if FInsertDateFormat <> Value then
    FInsertDateFormat := Value;
end;

procedure TInlineEdit.SetInsertTimeFormat(const Value: string);
begin
  if Value = '' then
  begin
    if FInsertTimeFormat <> DEF_TIME_FORMAT then
      FInsertTimeFormat := DEF_TIME_FORMAT;
  end
  else if FInsertTimeFormat <> Value then
    FInsertTimeFormat := Value;
end;

procedure TInlineEdit.SetShowContextMenu(Value: Boolean);
begin
  if FShowContextMenu <> Value then
  begin
    FShowContextMenu := Value;
    if FEdit <> nil then
      SyncEditorPopupMenu;
  end;
end;

procedure TInlineEdit.SetText(const Value: string);
var
  Changed: Boolean;
begin
  Changed := FText <> Value;
  if Changed then
  begin
    FText := Value;
    if not FEditing then Invalidate;
  end;
  // Text equal to the component Name stays in "default" mode (follows renames)
  FAutoText := (Value = Name);
  if Changed and Assigned(FOnChange) then FOnChange(Self);
end;

procedure TInlineEdit.SetName(const NewName: TComponentName);
begin
  inherited SetName(NewName);
  if FAutoText and (FText <> NewName) then
  begin
    FText := NewName;
    if not FEditing then Invalidate;
    if Assigned(FOnChange) then FOnChange(Self);
  end;
end;

procedure TInlineEdit.SetAlignment(Value: TAlignment);
begin
  if FAlignment <> Value then
  begin
    FAlignment := Value;
    if (FEdit <> nil) and FEdit.HandleAllocated then ApplyEditAlignment;
    Invalidate;
  end;
end;

procedure TInlineEdit.SetReadOnly(Value: Boolean);
begin
  if FReadOnly <> Value then
  begin
    FReadOnly := Value;
    if FReadOnly and FEditing then
    begin
      if FEdit <> nil then
        DoCommit(FEdit.Text)
      else
        HideEditor;
    end;
    Invalidate;
  end;
end;

function TInlineEdit.GetEditingText: string;
begin
  if FEditing and (FEdit <> nil) then
    Result := FEdit.Text
  else
    Result := FText;
end;

function TInlineEdit.GetIsEmpty: Boolean;
begin
  Result := FText = '';
end;

procedure TInlineEdit.EnsureEdit;
begin
  if FEdit = nil then
  begin
    FEdit := TEdit.Create(Self);
    FEdit.Parent := Self;
    FEdit.Visible := False;
    FEdit.BorderStyle := bsSingle;
    FEdit.Color := FEditColor;
    FEdit.OnKeyDown := EditKeyDown;
    FEdit.OnKeyPress := EditKeyPress;
    FEdit.OnExit := EditExit;
    ApplyEditAlignment;
  end;
end;

procedure TInlineEdit.SyncEditorPopupMenu;
begin
  if FEdit = nil then Exit;
  if PopupMenu <> nil then
    FEdit.PopupMenu := PopupMenu
  else if FShowContextMenu then
  begin
    EnsurePopup;
    FEdit.PopupMenu := FPopup;
  end
  else
    FEdit.PopupMenu := nil;
end;

procedure TInlineEdit.ApplyEditAlignment;
var
  Style: LongInt;
begin
  if FEdit = nil then Exit;
  // Delphi 7's TEdit has no Alignment property; set the Win32 edit style bits.
  Style := GetWindowLong(FEdit.Handle, GWL_STYLE);
  Style := Style and not (ES_LEFT or ES_CENTER or ES_RIGHT);
  case FAlignment of
    taCenter:       Style := Style or ES_CENTER;
    taRightJustify: Style := Style or ES_RIGHT;
  else
    Style := Style or ES_LEFT;
  end;
  SetWindowLong(FEdit.Handle, GWL_STYLE, Style);
  SetWindowPos(FEdit.Handle, 0, 0, 0, 0, 0,
    SWP_NOMOVE or SWP_NOSIZE or SWP_NOZORDER or SWP_FRAMECHANGED);
  Invalidate;
end;

procedure TInlineEdit.ShowEditor;
begin
  if FReadOnly then Exit;
  EnsureEdit;
  SyncEditorPopupMenu;
  FEdit.Text := FText;
  FEdit.Left := 0;
  FEdit.Top := 0;
  FEdit.Width := Width;
  FEdit.Height := Height;
  FEdit.Visible := True;
  FEdit.BringToFront;
  FEditing := True;
  Invalidate;

  if Showing and CanFocus then
  begin
    FEdit.SetFocus;
    FEdit.SelectAll;
  end;
end;

procedure TInlineEdit.HideEditor;
begin
  // Clear FEditing first: hiding the focused editor fires its OnExit, and
  // EditExit must not commit a second time.
  FEditing := False;
  if FEdit <> nil then
    FEdit.Visible := False;
  Invalidate;
end;

procedure TInlineEdit.DoCommit(const NewText: string);
var
  Changed: Boolean;
begin
  Changed := FText <> NewText;
  FText := NewText;
  FAutoText := (NewText = Name);
  HideEditor;
  if Changed and Assigned(FOnChange) then FOnChange(Self);
  if Assigned(FOnCommit) then FOnCommit(Self, NewText);
end;

procedure TInlineEdit.EditKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_ESCAPE:
      begin
        Key := 0;
        CancelEdit;
      end;
  end;
end;

procedure TInlineEdit.EditKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    DoCommit(FEdit.Text);
  end;
end;

procedure TInlineEdit.EditExit(Sender: TObject);
begin
  if FEditing then
    DoCommit(FEdit.Text);
end;

procedure TInlineEdit.CancelEdit;
begin
  if FEditing then
  begin
    FEditing := False;
    HideEditor;
  end;
end;

procedure TInlineEdit.CommitText(const S: string);
begin
  DoCommit(S);
end;

{ ---------------------------------------------------------------------------
  Convenience methods
  --------------------------------------------------------------------------- }

procedure TInlineEdit.Clear;
begin
  if FReadOnly then Exit;
  if FEditing and (FEdit <> nil) then
    FEdit.Clear               // stays in edit state; Enter/defocus commits ''
  else
    DoCommit('');             // label state: commit an empty text
end;

procedure TInlineEdit.SelectAll;
begin
  if FReadOnly then Exit;
  if not FEditing then
    ShowEditor;               // ShowEditor already selects all when showing
  if FEdit <> nil then
  begin
    FEdit.SelectAll;
    if Showing and FEdit.CanFocus then FEdit.SetFocus;
  end;
end;

procedure TInlineEdit.InsertText(const S: string);
begin
  if FReadOnly then Exit;
  if S = '' then Exit;
  if not FEditing then
  begin
    ShowEditor;               // label state: enter edit mode
    if FEdit <> nil then
    begin
      // append at the end instead of replacing the initial SelectAll
      FEdit.SelStart := Length(FEdit.Text);
      FEdit.SelLength := 0;
    end;
  end;
  if FEdit <> nil then
  begin
    FEdit.SelText := S;
    if Showing and FEdit.CanFocus then FEdit.SetFocus;
  end;
end;

procedure TInlineEdit.InsertDate;
begin
  InsertText(FormatNowSafe(FInsertDateFormat, DEF_DATE_FORMAT));
end;

procedure TInlineEdit.InsertTime;
begin
  InsertText(FormatNowSafe(FInsertTimeFormat, DEF_TIME_FORMAT));
end;

procedure TInlineEdit.InsertDateTime;
begin
  InsertText(FormatNowSafe(FInsertDateFormat, DEF_DATE_FORMAT) + ' ' +
    FormatNowSafe(FInsertTimeFormat, DEF_TIME_FORMAT));
end;

procedure TInlineEdit.CopyToClipboard;
begin
  if FEditing and (FEdit <> nil) then
  begin
    if FEdit.SelLength > 0 then
      FEdit.CopyToClipboard;
  end
  else
    ClipboardSetText(FText);
end;

{ ---------------------------------------------------------------------------
  Built-in right-click menu
  --------------------------------------------------------------------------- }

procedure TInlineEdit.EnsurePopup;
begin
  if FPopup = nil then
  begin
    FPopup := TPopupMenu.Create(Self);
    FPopup.OnPopup := PopupOpening;
  end;
end;

procedure TInlineEdit.PopupOpening(Sender: TObject);
begin
  if Sender is TPopupMenu then
    BuildContextMenu(TPopupMenu(Sender));
end;

procedure TInlineEdit.MenuItemClick(Sender: TObject);
var
  Mi: TMenuItem;
begin
  if Sender is TMenuItem then
  begin
    Mi := TMenuItem(Sender);
    if Mi.Tag >= 0 then
      ExecuteMenuItem(Mi.Tag);
  end;
end;

procedure TInlineEdit.DirectoryItemClick(Sender: TObject);
var
  Mi: TMenuItem;
  Idx: Integer;
  Cap, DirPath: string;
begin
  if not (Sender is TMenuItem) then Exit;
  Mi := TMenuItem(Sender);
  Idx := DIR_TAG_BASE - Mi.Tag;
  if (Idx < 0) or (Idx >= FDirectoryItems.Count) then Exit;
  if SplitDirectoryEntry(FDirectoryItems[Idx], Cap, DirPath) then
    InsertText(DirPath);
end;

procedure TInlineEdit.BuildContextMenu(AMenu: TPopupMenu);
var
  I, J: Integer;
  Item: TInlineEditMenuItem;
  Mi, Sub: TMenuItem;
  Cap, DirCap, DirPath: string;
  HasChildren: Boolean;
begin
  if AMenu = nil then Exit;
  AMenu.Items.Clear;
  for I := 0 to FMenuItems.Count - 1 do
  begin
    Item := FMenuItems[I];
    if not Item.Visible then Continue;

    if Item.Command = mcSeparator then
    begin
      Mi := TMenuItem.Create(AMenu);
      Mi.Caption := '-';
      AMenu.Items.Add(Mi);
      Continue;
    end;

    Cap := Item.Caption;
    if Cap = '' then Cap := DefaultMenuCaption(Item.Command);
    if (Cap = '') and (Item.Command = mcCustom) then Cap := Item.InsertText;
    if Cap = '' then Continue;

    Mi := TMenuItem.Create(AMenu);
    Mi.Caption := Cap;
    Mi.Tag := I;
    Mi.OnClick := MenuItemClick;
    Mi.Enabled := IsItemAvailable(Item);

    if Item.Command = mcInsertDirectories then
    begin
      HasChildren := False;
      for J := 0 to FDirectoryItems.Count - 1 do
        if SplitDirectoryEntry(FDirectoryItems[J], DirCap, DirPath) then
        begin
          Sub := TMenuItem.Create(AMenu);
          Sub.Caption := DirCap;
          Sub.Tag := DIR_TAG_BASE - J;
          Sub.OnClick := DirectoryItemClick;
          Sub.Enabled := not FReadOnly;
          Mi.Add(Sub);
          HasChildren := True;
        end;
      if not HasChildren then
        Mi.Enabled := False;
    end;

    AMenu.Items.Add(Mi);
  end;
end;

procedure TInlineEdit.PopupContextMenu;
begin
  PopupContextMenu(0, Height);
end;

procedure TInlineEdit.PopupContextMenu(X, Y: Integer);
var
  P: TPoint;
  M: TPopupMenu;
begin
  M := PopupMenu;
  if M <> nil then
  begin
    P := ClientToScreen(Point(X, Y));
    M.PopupComponent := Self;
    M.Popup(P.X, P.Y);
    Exit;
  end;
  if not FShowContextMenu then Exit;
  EnsurePopup;
  FPopup.PopupComponent := Self;
  P := ClientToScreen(Point(X, Y));
  FPopup.Popup(P.X, P.Y);
end;

function TInlineEdit.IsItemAvailable(AItem: TInlineEditMenuItem): Boolean;
begin
  Result := False;
  if (AItem = nil) or (not AItem.Enabled) then Exit;
  if AItem.Command = mcSeparator then Exit;

  case AItem.Command of
    mcUndo:
      Result := FEditing and (FEdit <> nil) and
        (SendMessage(FEdit.Handle, EM_CANUNDO_MSG, 0, 0) <> 0);
    mcCut, mcDelete:
      Result := FEditing and (FEdit <> nil) and (not FReadOnly) and
        (FEdit.SelLength > 0);
    mcCopy:
      if FEditing and (FEdit <> nil) then
        Result := FEdit.SelLength > 0
      else
        Result := FText <> '';
    mcPaste:
      Result := (not FReadOnly) and ClipboardHasText;
    mcSelectAll:
      if FEditing and (FEdit <> nil) then
        Result := FEdit.Text <> ''
      else
        Result := (not FReadOnly) and (FText <> '');
    mcClear:
      if FEditing and (FEdit <> nil) then
        Result := (not FReadOnly) and (FEdit.Text <> '')
      else
        Result := (not FReadOnly) and (FText <> '');
    mcCustom:
      Result := (not FReadOnly) and (AItem.InsertText <> '');
    mcInsertDate, mcInsertTime, mcInsertDateTime, mcInsertDirectories:
      Result := not FReadOnly;
  end;
end;

procedure TInlineEdit.ExecuteMenuItem(Index: Integer);
var
  Item: TInlineEditMenuItem;
  Handled: Boolean;
begin
  if (Index < 0) or (Index >= FMenuItems.Count) then Exit;
  Item := FMenuItems[Index];
  if not Item.Visible then Exit;
  if Item.Command = mcSeparator then Exit;
  if not IsItemAvailable(Item) then Exit;

  Handled := False;
  if Assigned(FOnMenuItemClick) then
    FOnMenuItemClick(Self, Index, Handled);
  if Handled then Exit;

  case Item.Command of
    mcCustom:
      InsertText(Item.InsertText);
    mcUndo:
      if FEditing and (FEdit <> nil) then
        SendMessage(FEdit.Handle, EM_UNDO_MSG, 0, 0);
    mcCut:
      if FEditing and (FEdit <> nil) then
        FEdit.CutToClipboard;
    mcCopy:
      CopyToClipboard;
    mcPaste:
      if FEditing and (FEdit <> nil) then
        FEdit.PasteFromClipboard
      else
        InsertText(ClipboardGetText);
    mcDelete:
      if FEditing and (FEdit <> nil) then
        FEdit.ClearSelection;
    mcSelectAll:
      SelectAll;
    mcClear:
      Clear;
    mcInsertDate:
      InsertDate;
    mcInsertTime:
      InsertTime;
    mcInsertDateTime:
      InsertDateTime;
    mcInsertDirectories:
      ;  // submenu parent: the child items insert the folder path
  end;
end;

{ ---------------------------------------------------------------------------
  Test helpers
  --------------------------------------------------------------------------- }

procedure TInlineEdit.TestPaintTo(ACanvas: TCanvas);
begin
  DrawTo(ACanvas);
end;

procedure TInlineEdit.TestMouseClick(X, Y: Integer; Button: TMouseButton);
begin
  MouseDown(Button, [], X, Y);
  MouseUp(Button, [], X, Y);
end;

procedure TInlineEdit.TestRightClick(X, Y: Integer);
begin
  // Simulates the label-state right click without opening the built-in menu:
  // only the legacy OnLabelContext event is fired.
  if (not FEditing) and Assigned(FOnLabelContext) then
    FOnLabelContext(Self, X, Y);
end;

procedure TInlineEdit.BeginEdit;
begin
  if FReadOnly then Exit;
  if not FEditing then ShowEditor;
end;

procedure TInlineEdit.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
var
  P: TPoint;
begin
  if Button = mbLeft then
  begin
    if FReadOnly then
    begin
      if Showing and CanFocus then SetFocus;
      Exit;
    end;
    if not FEditing then
    begin
      ShowEditor;
      Exit;
    end;
  end
  else if Button = mbRight then
  begin
    // Label state: legacy OnLabelContext has priority; otherwise show the
    // assigned PopupMenu, or the built-in context menu.
    if not FEditing then
    begin
      if Assigned(FOnLabelContext) then
      begin
        FOnLabelContext(Self, X, Y);
        Exit;
      end;
      if PopupMenu <> nil then
      begin
        P := ClientToScreen(Point(X, Y));
        PopupMenu.PopupComponent := Self;
        PopupMenu.Popup(P.X, P.Y);
        Exit;
      end;
      if FShowContextMenu then
        PopupContextMenu(X, Y);
      Exit;
    end;
  end;
  inherited MouseDown(Button, Shift, X, Y);
end;

procedure TInlineEdit.DoEnter;
begin
  inherited DoEnter;
  Invalidate;
end;

procedure TInlineEdit.DoExit;
begin
  inherited DoExit;
  Invalidate;
end;

procedure TInlineEdit.WMSetFocus(var M: TWMSetFocus);
begin
  inherited;
  // keep the caret inside the embedded editor while editing
  if FEditing and (FEdit <> nil) then
    FEdit.SetFocus;
end;

procedure TInlineEdit.WMContextMenu(var M: TMessage);
begin
  // label state: no system menu, the built-in menu / OnLabelContext handles
  // right clicks; edit state uses the embedded editor's own PopupMenu.
  if not FEditing then
    M.Result := 1
  else
    inherited;
end;

procedure TInlineEdit.Resize;
begin
  inherited;
  if FEdit <> nil then
  begin
    FEdit.Left := 0;
    FEdit.Top := 0;
    FEdit.Width := Width;
    FEdit.Height := Height;
  end;
end;

procedure TInlineEdit.Paint;
begin
  DrawTo(Canvas);
end;

procedure TInlineEdit.DrawTo(ACanvas: TCanvas);
var
  R: TRect;
  TxtH, TX: Integer;
begin
  ACanvas.Font := Font;

  ACanvas.Brush.Style := bsSolid;
  ACanvas.Brush.Color := Color;
  ACanvas.FillRect(Rect(0, 0, Width, Height));

  ACanvas.Brush.Style := bsClear;

  // while editing, the embedded TEdit paints itself
  if FEditing then
    Exit;

  R := Rect(0, 0, Width, Height);
  TxtH := ACanvas.TextHeight(FText);
  ACanvas.Font.Color := Font.Color;
  case FAlignment of
    taCenter:       TX := (Width - ACanvas.TextWidth(FText)) div 2;
    taRightJustify: TX := Width - ACanvas.TextWidth(FText) - 1;
  else
    TX := 1;
  end;
  ACanvas.TextRect(R, TX, (Height - TxtH) div 2, FText);
end;

end.
