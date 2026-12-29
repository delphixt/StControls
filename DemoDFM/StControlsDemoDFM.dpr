program StControlsDemoDFM;

{$IF RTLVersion >= 23.0}
uses
  System.SysUtils, Vcl.Forms,
  StControlsDemoDFMMain in 'StControlsDemoDFMMain.pas' {StControlsDemoDFMForm},
  StControlsDemoDFMText in 'StControlsDemoDFMText.pas';
{$ELSE}
uses
  SysUtils, Forms,
  StControlsDemoDFMMain in 'StControlsDemoDFMMain.pas' {StControlsDemoDFMForm},
  StControlsDemoDFMText in 'StControlsDemoDFMText.pas';
{$IFEND}

{$R *.res}

begin
  Application.Initialize;
  { Keep a plain string literal here: the Delphi 7 IDE project loader
    cannot parse a non-literal expression in this statement and reports
    "Error creating form: Error reading file." when opening the project.
    The localized title is applied in FormCreate. }
  Application.Title := 'StControls DFM Demo';
  Application.CreateForm(TStControlsDemoDFMForm, StControlsDemoDFMForm);
  if SameText(ParamStr(1), '--selftest') then
  begin
    if StControlsDemoDFMForm.RunSelfTest(ParamStr(2)) then
      Halt(0)
    else
      Halt(1);
  end;
  Application.Run;
end.
