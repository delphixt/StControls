unit StConsts;

{ StControls - localized UI strings.

  Every source file of this package is plain ASCII, so the same file is
  compiled unchanged by all supported Delphi versions on any Windows
  code page:
    * Unicode Delphies (Delphi 2009+, RTLVersion >= 20.0) use Unicode
      code point literals.
    * Ansi Delphies (Delphi 7 / Delphi 2007) use GBK (CP936) byte
      literals, which is what Chinese Windows ANSI controls expect.
  Do not put any logic in this unit. }

interface

{$IF RTLVersion >= 20.0}

const
  { Unicode code points }
  StYear         = #$5E74;  { year label }
  StMonth        = #$6708;  { month label }
  StDay          = #$65E5;  { day label }
  StHour         = #$65F6;  { hour label }
  StMinute       = #$5206;  { minute label }
  StSecond       = #$79D2;  { second label }
  StMillisecond  = #$6BEB#$79D2;  { millisecond label }
  StMenuClear    = #$6E05#$96F6;  { context menu: clear current segment }
  StMenuClearAll = #$5168#$90E8#$6E05#$96F6;  { context menu: clear all segments }
  StWeekPrefix   = #$661F#$671F;  { weekday prefix }
  StWeekShort    = #$5468;  { short weekday prefix }
  StWeekEmpty    = #$25CB;  { weekday placeholder }
  StWeekMon      = #$661F#$671F#$4E00;  { Monday }
  StWeekTue      = #$661F#$671F#$4E8C;  { Tuesday }
  StWeekWed      = #$661F#$671F#$4E09;  { Wednesday }
  StWeekThu      = #$661F#$671F#$56DB;  { Thursday }
  StWeekFri      = #$661F#$671F#$4E94;  { Friday }
  StWeekSat      = #$661F#$671F#$516D;  { Saturday }
  StWeekSun      = #$661F#$671F#$65E5;  { Sunday }
  StDayMon       = #$4E00;  { weekday suffix 1 }
  StDayTue       = #$4E8C;  { weekday suffix 2 }
  StDayWed       = #$4E09;  { weekday suffix 3 }
  StDayThu       = #$56DB;  { weekday suffix 4 }
  StDayFri       = #$4E94;  { weekday suffix 5 }
  StDaySat       = #$516D;  { weekday suffix 6 }
  StDaySun       = #$65E5;  { weekday suffix 7 }
  StDaySky       = #$5929;  { weekday suffix 7 (alternative) }
  StToastCloseHint = #$70B9#$51FB#$5173#$95ED;  { toast: click to dismiss hint }

{$ELSE}

const
  { GBK (CP936) byte sequences }
  StYear         = #$C4#$EA;  { year label }
  StMonth        = #$D4#$C2;  { month label }
  StDay          = #$C8#$D5;  { day label }
  StHour         = #$CA#$B1;  { hour label }
  StMinute       = #$B7#$D6;  { minute label }
  StSecond       = #$C3#$EB;  { second label }
  StMillisecond  = #$BA#$C1#$C3#$EB;  { millisecond label }
  StMenuClear    = #$C7#$E5#$C1#$E3;  { context menu: clear current segment }
  StMenuClearAll = #$C8#$AB#$B2#$BF#$C7#$E5#$C1#$E3;  { context menu: clear all segments }
  StWeekPrefix   = #$D0#$C7#$C6#$DA;  { weekday prefix }
  StWeekShort    = #$D6#$DC;  { short weekday prefix }
  StWeekEmpty    = #$A1#$F0;  { weekday placeholder }
  StWeekMon      = #$D0#$C7#$C6#$DA#$D2#$BB;  { Monday }
  StWeekTue      = #$D0#$C7#$C6#$DA#$B6#$FE;  { Tuesday }
  StWeekWed      = #$D0#$C7#$C6#$DA#$C8#$FD;  { Wednesday }
  StWeekThu      = #$D0#$C7#$C6#$DA#$CB#$C4;  { Thursday }
  StWeekFri      = #$D0#$C7#$C6#$DA#$CE#$E5;  { Friday }
  StWeekSat      = #$D0#$C7#$C6#$DA#$C1#$F9;  { Saturday }
  StWeekSun      = #$D0#$C7#$C6#$DA#$C8#$D5;  { Sunday }
  StDayMon       = #$D2#$BB;  { weekday suffix 1 }
  StDayTue       = #$B6#$FE;  { weekday suffix 2 }
  StDayWed       = #$C8#$FD;  { weekday suffix 3 }
  StDayThu       = #$CB#$C4;  { weekday suffix 4 }
  StDayFri       = #$CE#$E5;  { weekday suffix 5 }
  StDaySat       = #$C1#$F9;  { weekday suffix 6 }
  StDaySun       = #$C8#$D5;  { weekday suffix 7 }
  StDaySky       = #$CC#$EC;  { weekday suffix 7 (alternative) }
  StToastCloseHint = #$B5#$E3#$BB#$F7#$B9#$D8#$B1#$D5;  { toast: click to dismiss hint }

{$IFEND}

implementation

end.
