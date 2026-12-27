unit StMenuItems;

{ StMenuItems - integer preset lists used by the right-click segment menus
  of TStDateEdit, TStWeekEdit and TStTimeEdit.

  TStIntMenuItems is a TOwnedCollection of TStIntMenuItem items. Each item
  has a single published Integer property, Value. The owner collection
  knows the legal range for its segment (year, month, day, hour, ...);
  assigning a value outside that range clamps it to the nearest bound.

  An empty list means "use the built-in dynamic preset list". A non-empty
  list replaces the built-in list for that segment. }

interface

{$IF RTLVersion >= 23.0}
uses
  System.Classes;
{$ELSE}
uses
  Classes;
{$IFEND}

type
  TStIntMenuItem = class(TCollectionItem)
  private
    FValue: Integer;
    procedure SetValue(AValue: Integer);
  protected
    function GetDisplayName: string; override;
  public
    constructor Create(Collection: TCollection); override;
    procedure Assign(Source: TPersistent); override;
  published
    { Integer preset value. Values outside the list's range are clamped. }
    property Value: Integer read FValue write SetValue;
  end;

  TStIntMenuItems = class(TOwnedCollection)
  private
    FMinValue: Integer;
    FMaxValue: Integer;
    FDefaultValue: Integer;
    function GetItem(Index: Integer): TStIntMenuItem;
    procedure SetItem(Index: Integer; Value: TStIntMenuItem);
  public
    constructor Create(AOwner: TPersistent; AMinValue, AMaxValue,
      ADefaultValue: Integer);
    function Add: TStIntMenuItem; reintroduce;
    function Insert(Index: Integer): TStIntMenuItem; reintroduce;
    { Legal value range and the value used for newly added items. }
    property MinValue: Integer read FMinValue;
    property MaxValue: Integer read FMaxValue;
    property DefaultValue: Integer read FDefaultValue;
    property Items[Index: Integer]: TStIntMenuItem read GetItem write SetItem;
  end;

implementation

{$IF RTLVersion >= 23.0}
uses
  System.SysUtils;
{$ELSE}
uses
  SysUtils;
{$IFEND}

{ TStIntMenuItem }

constructor TStIntMenuItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  if Collection is TStIntMenuItems then
    FValue := TStIntMenuItems(Collection).DefaultValue;
end;

procedure TStIntMenuItem.Assign(Source: TPersistent);
begin
  if Source is TStIntMenuItem then
    SetValue(TStIntMenuItem(Source).Value)
  else
    inherited Assign(Source);
end;

function TStIntMenuItem.GetDisplayName: string;
begin
  Result := IntToStr(FValue);
end;

procedure TStIntMenuItem.SetValue(AValue: Integer);
var
  List: TStIntMenuItems;
begin
  if Collection is TStIntMenuItems then
  begin
    List := TStIntMenuItems(Collection);
    if AValue < List.MinValue then AValue := List.MinValue
    else if AValue > List.MaxValue then AValue := List.MaxValue;
  end;
  if FValue <> AValue then
  begin
    FValue := AValue;
    Changed(False);
  end;
end;

{ TStIntMenuItems }

constructor TStIntMenuItems.Create(AOwner: TPersistent; AMinValue, AMaxValue,
  ADefaultValue: Integer);
begin
  inherited Create(AOwner, TStIntMenuItem);
  FMinValue := AMinValue;
  FMaxValue := AMaxValue;
  if FMaxValue < FMinValue then FMaxValue := FMinValue;
  if ADefaultValue < FMinValue then ADefaultValue := FMinValue
  else if ADefaultValue > FMaxValue then ADefaultValue := FMaxValue;
  FDefaultValue := ADefaultValue;
end;

function TStIntMenuItems.Add: TStIntMenuItem;
begin
  Result := TStIntMenuItem(inherited Add);
end;

function TStIntMenuItems.Insert(Index: Integer): TStIntMenuItem;
begin
  Result := TStIntMenuItem(inherited Insert(Index));
end;

function TStIntMenuItems.GetItem(Index: Integer): TStIntMenuItem;
begin
  Result := TStIntMenuItem(inherited GetItem(Index));
end;

procedure TStIntMenuItems.SetItem(Index: Integer; Value: TStIntMenuItem);
begin
  inherited SetItem(Index, Value);
end;

end.
