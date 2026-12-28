unit InlineEdit_vcl;

{ TInlineEdit - label that turns into an in-place editor.
  In label state it paints its Text; a left click (or BeginEdit) shows an
  embedded TEdit. Enter or losing focus commits, Esc cancels. }

interface

{$IF RTLVersion >= 23.0}
uses
  Winapi.Windows, Winapi.Messages,
  System.Classes, System.SysUtils,
  Vcl.Controls, Vcl.StdCtrls, Vcl.Graphics, Vcl.Forms;
{$ELSE}
uses
  Windows, Messages,
  Classes, SysUtils,
  Controls, StdCtrls, Graphics, Forms;
{$IFEND}

type
  TInlineEditCommitEvent = procedure(Sender: TObject; const NewText: string) of object;
  TInlineEditLabelContextEvent = procedure(Sender: TObject; X, Y: Integer) of object;

  TInlineEdit = class(TCustomControl)
  private
    FText: string;
    FEdit: TEdit;
    FEditing: Boolean;
    FReadOnly: Boolean;             // ReadOnly: user cannot start editing
    FAutoText: Boolean;             // Text still follows the component Name
    FOnCommit: TInlineEditCommitEvent;
    FOnLabelContext: TInlineEditLabelContextEvent;
    FEditColor: TColor;
    FEditBorderColor: TColor;
    FAlignment: TAlignment;
    FOnChange: TNotifyEvent;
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
    procedure   TestMouseClick(X, Y: Integer; Button: TMouseButton);
    procedure   TestPaintTo(ACanvas: TCanvas);
    procedure   TestRightClick(X, Y: Integer);
    property    Editing: Boolean read FEditing;
  published
    property Text: string read FText write SetText;
    property ReadOnly: Boolean read FReadOnly write SetReadOnly default False;
    property Alignment: TAlignment read FAlignment write SetAlignment default taLeftJustify;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnCommit: TInlineEditCommitEvent read FOnCommit write FOnCommit;
    property OnLabelContext: TInlineEditLabelContextEvent read FOnLabelContext write FOnLabelContext;
    property EditColor: TColor read FEditColor write FEditColor default clWindow;
    property EditBorderColor: TColor read FEditBorderColor write FEditBorderColor default clHighlight;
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
  TabStop := True;
  Width := 180;
  Height := 24;
  ParentColor := True;
end;

destructor TInlineEdit.Destroy;
begin
  // FEdit is owned by Self (its Parent) and freed by the VCL
  FEdit := nil;
  inherited Destroy;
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
  TestMouseClick(X, Y, mbRight);
end;

procedure TInlineEdit.BeginEdit;
begin
  if FReadOnly then Exit;
  if not FEditing then ShowEditor;
end;

procedure TInlineEdit.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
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
    // In label state the host decides what the context menu looks like
    if not FEditing then
    begin
      if Assigned(FOnLabelContext) then
        FOnLabelContext(Self, X, Y);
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
  // label state: no system menu, the host uses OnLabelContext instead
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
