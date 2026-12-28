unit StToastTypes;

{ StToastTypes.pas
  Shared types, constants and style snapshot for TStToast.
  Part of the StControls package. Pure ASCII source; the same file compiles
  on Delphi 7, Delphi 2007, Delphi 10.3 and Delphi 13. }

interface

{$IF RTLVersion >= 23.0}
uses
  Winapi.Windows, System.Classes, Vcl.Controls, Vcl.Graphics;
{$ELSE}
uses
  Windows, Classes, Controls, Graphics;
{$IFEND}

const
  STTOAST_DEFAULT_DURATION  = 2400;   { ms, 0 = persistent (click to close) }
  STTOAST_DEFAULT_FADE      = 220;    { ms }
  STTOAST_DEFAULT_ALPHA     = 235;    { 0..255 }
  STTOAST_DEFAULT_WIDTH     = 420;    { maximum card width / wrap limit }
  STTOAST_DEFAULT_MINWIDTH  = 160;    { minimum card width; actual width adapts to content }
  STTOAST_DEFAULT_HEIGHT    = 56;     { minimum height; actual height adapts to content }
  STTOAST_DEFAULT_MARGIN    = 16;
  STTOAST_DEFAULT_SPACING   = 10;
  STTOAST_DEFAULT_MAXCOUNT  = 5;
  STTOAST_DEFAULT_RADIUS    = 14;
  STTOAST_TIMER_ID          = 1;
  STTOAST_TIMER_INTERVAL    = 30;
  STTOAST_PROGRESS_HEIGHT   = 4;
  STTOAST_LINEBREAK         = #13#10;

type
  { Message severity. tkNone uses InfoColor without drawing an icon. }
  TStToastKind = (tkNone, tkInfo, tkSuccess, tkWarning, tkError);

  { Where toast cards are stacked. tpActiveCenterBottom keeps the original
    placement: horizontally centered on the active form, vertically around
    2/3 of the active form height. }
  TStToastPosition = (
    tpActiveCenterBottom,
    tpTopLeft,
    tpTopCenter,
    tpTopRight,
    tpBottomLeft,
    tpBottomCenter,
    tpBottomRight,
    tpScreenCenter,
    tpCustom
  );

  { Entrance / exit animation. Slide modes also fade for a softer look. }
  TStToastAnimation = (
    taNone,
    taFade,
    taSlideUp,
    taSlideDown,
    taSlideLeft,
    taSlideRight
  );

  TStToastPhase = (tspEnter, tpHold, tspLeave, tspDone);

  { Action reported by a toast window to its manager. }
  TStToastAction = (tsaClick, tsaUserClose, tsaTimeout, tsaFinished);

  TStToastActionEvent = procedure(Sender: TObject; AToastId: Integer;
    AAction: TStToastAction; AButton: TMouseButton) of object;

  TStToastClickEvent = procedure(Sender: TObject; AToastId: Integer;
    AButton: TMouseButton) of object;

  TStToastIdEvent = procedure(Sender: TObject; AToastId: Integer) of object;

  { Immutable snapshot of manager settings handed to each toast window.
    Font is copied by the window so it never depends on the manager lifetime. }
  TStToastStyle = record
    Duration: Integer;
    FadeDuration: Integer;
    Animation: TStToastAnimation;
    Position: TStToastPosition;
    Margin: Integer;
    Spacing: Integer;
    MaxCount: Integer;
    Opacity: Byte;
    BorderRadius: Integer;
    Width: Integer;
    MinWidth: Integer;
    MinHeight: Integer;
    ShowIcon: Boolean;
    ShowCloseHint: Boolean;
    ClickToClose: Boolean;
    PauseOnHover: Boolean;
    StayOnTop: Boolean;
    AllowDuplicate: Boolean;
    SoundEnabled: Boolean;
    Paused: Boolean;
    ShowProgress: Boolean;
    ShowCloseButton: Boolean;
    UseCustomBackground: Boolean;
    CustomX: Integer;
    CustomY: Integer;
    Font: TFont;
    TextColor: TColor;
    InfoColor: TColor;
    SuccessColor: TColor;
    WarningColor: TColor;
    ErrorColor: TColor;
    BackgroundColor: TColor;
    ProgressColor: TColor;
    CloseHintText: string;
  end;

  { Per-toast content. Duration = -1 uses Style.Duration;
    Duration = 0 (or IsPersistent) means the card stays until clicked/closed. }
  TStToastData = record
    Id: Integer;
    Title: string;
    Text: string;
    Kind: TStToastKind;
    Duration: Integer;
    IsPersistent: Boolean;
  end;

function StToastKindColor(AKind: TStToastKind; const AStyle: TStToastStyle): TColor;

implementation

function StToastKindColor(AKind: TStToastKind; const AStyle: TStToastStyle): TColor;
begin
  if AStyle.UseCustomBackground then
  begin
    Result := AStyle.BackgroundColor;
    Exit;
  end;
  case AKind of
    tkSuccess: Result := AStyle.SuccessColor;
    tkWarning: Result := AStyle.WarningColor;
    tkError:   Result := AStyle.ErrorColor;
  else
    Result := AStyle.InfoColor;
  end;
end;

end.
