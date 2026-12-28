unit StControlsReg;

{ Component registration for the StControls palette tab.
  Palette order: date, week, time, inline edit, toast. }

interface

{$IF RTLVersion >= 23.0}
uses
  System.Classes,
  Vcl.Controls,
  StDateEdit,
  StWeekEdit,
  StTimeEdit,
  InlineEdit_vcl,
  StToastManager;
{$ELSE}
uses
  Classes,
  Controls,
  StDateEdit,
  StWeekEdit,
  StTimeEdit,
  InlineEdit_vcl,
  StToastManager;
{$IFEND}

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('StControls',
    [TStDateEdit, TStWeekEdit, TStTimeEdit, TInlineEdit, TStToast]);
end;

end.
