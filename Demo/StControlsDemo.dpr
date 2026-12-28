program StControlsDemo;

{ StControlsDemo.dpr
  Detailed interactive demo for the StControls package.
  Build with Delphi 7, Delphi 2007, Delphi 10.3 Rio or Delphi 13:
    dcc32 -B -Q -U".." StControlsDemo.dpr
  The search path (-U".." / Library path) must include the StControls root
  folder where StDateEdit.pas, StToastManager.pas etc. live. }

{$IF RTLVersion >= 23.0}
uses
  System.SysUtils,
  Vcl.Forms,
  StControlsDemoMain in 'StControlsDemoMain.pas',
  StControlsDemoText in 'StControlsDemoText.pas';
{$ELSE}
uses
  SysUtils,
  Forms,
  StControlsDemoMain in 'StControlsDemoMain.pas',
  StControlsDemoText in 'StControlsDemoText.pas';
{$IFEND}

{$R *.res}

var
  DemoForm: TStControlsDemoForm;

begin
  Application.Initialize;
  Application.Title := SDemoAppTitle;
  Application.CreateForm(TStControlsDemoForm, DemoForm);
  if SameText(ParamStr(1), '--selftest') then
  begin
    if DemoForm.RunSelfTest(ParamStr(2)) then
      Halt(0)
    else
      Halt(1);
  end;
  Application.Run;
end.
