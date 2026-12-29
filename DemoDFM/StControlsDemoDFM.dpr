program StControlsDemoDFM;

{$IF RTLVersion >= 23.0}
uses
  System.SysUtils, Vcl.Forms,
  StControlsDemoDFMForm in 'StControlsDemoDFMForm.pas' {StControlsDemoDFMForm},
  StControlsDemoDFMText in 'StControlsDemoDFMText.pas';
{$ELSE}
uses
  SysUtils, Forms,
  StControlsDemoDFMForm in 'StControlsDemoDFMForm.pas' {StControlsDemoDFMForm},
  StControlsDemoDFMText in 'StControlsDemoDFMText.pas';
{$IFEND}

{$R *.res}

var
  DemoForm: TStControlsDemoDFMForm;
begin
  Application.Initialize;
  Application.Title := SDemoAppTitleDFM;
  Application.CreateForm(TStControlsDemoDFMForm, DemoForm);
  if SameText(ParamStr(1), '--selftest') then
  begin
    if DemoForm.RunSelfTest(ParamStr(2)) then
      Halt(0)
    else
      Halt(1);
  end;
  Application.Run;
end.
