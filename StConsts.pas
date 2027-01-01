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
  { TInlineEdit built-in context menu captions }
  StMenuUndo     = #$64A4#$9500;  { undo }
  StMenuCut      = #$526A#$5207;  { cut }
  StMenuCopy     = #$590D#$5236;  { copy }
  StMenuPaste    = #$7C98#$8D34;  { paste }
  StMenuDelete   = #$5220#$9664;  { delete }
  StMenuSelectAll = #$5168#$9009;  { select all }
  StMenuInsertDate = #$63D2#$5165#$65E5#$671F;  { insert date }
  StMenuInsertTime = #$63D2#$5165#$65F6#$95F4;  { insert time }
  StMenuInsertDateTime = #$63D2#$5165#$65E5#$671F#$65F6#$95F4;  { insert date and time }
  StMenuDirectories = #$5E38#$7528#$76EE#$5F55;  { common directories submenu }
  StMenuClearText = #$6E05#$7A7A;  { clear the whole text }
  { default directory submenu captions }
  StDirProfile   = #$7528#$6237#$76EE#$5F55;  { user profile folder }
  StDirDesktop   = #$684C#$9762;  { desktop folder }
  StDirDocuments = #$6587#$6863;  { documents folder }
  StDirDownloads = #$4E0B#$8F7D;  { downloads folder }
  StDirApp       = #$7A0B#$5E8F#$76EE#$5F55;  { application folder }
  StDirCurrent   = #$5F53#$524D#$76EE#$5F55;  { current folder }
  StDirTemp      = #$4E34#$65F6#$76EE#$5F55;  { temp folder }
  StDirWindows   = 'Windows ' + #$76EE#$5F55;  { Windows folder }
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
  { TInlineEdit built-in context menu captions }
  StMenuUndo     = #$B3#$B7#$CF#$FA;  { undo }
  StMenuCut      = #$BC#$F4#$C7#$D0;  { cut }
  StMenuCopy     = #$B8#$B4#$D6#$C6;  { copy }
  StMenuPaste    = #$D5#$B3#$CC#$F9;  { paste }
  StMenuDelete   = #$C9#$BE#$B3#$FD;  { delete }
  StMenuSelectAll = #$C8#$AB#$D1#$A1;  { select all }
  StMenuInsertDate = #$B2#$E5#$C8#$EB#$C8#$D5#$C6#$DA;  { insert date }
  StMenuInsertTime = #$B2#$E5#$C8#$EB#$CA#$B1#$BC#$E4;  { insert time }
  StMenuInsertDateTime = #$B2#$E5#$C8#$EB#$C8#$D5#$C6#$DA#$CA#$B1#$BC#$E4;  { insert date and time }
  StMenuDirectories = #$B3#$A3#$D3#$C3#$C4#$BF#$C2#$BC;  { common directories submenu }
  StMenuClearText = #$C7#$E5#$BF#$D5;  { clear the whole text }
  { default directory submenu captions }
  StDirProfile   = #$D3#$C3#$BB#$A7#$C4#$BF#$C2#$BC;  { user profile folder }
  StDirDesktop   = #$D7#$C0#$C3#$E6;  { desktop folder }
  StDirDocuments = #$CE#$C4#$B5#$B5;  { documents folder }
  StDirDownloads = #$CF#$C2#$D4#$D8;  { downloads folder }
  StDirApp       = #$B3#$CC#$D0#$F2#$C4#$BF#$C2#$BC;  { application folder }
  StDirCurrent   = #$B5#$B1#$C7#$B0#$C4#$BF#$C2#$BC;  { current folder }
  StDirTemp      = #$C1#$D9#$CA#$B1#$C4#$BF#$C2#$BC;  { temp folder }
  StDirWindows   = 'Windows ' + #$C4#$BF#$C2#$BC;  { Windows folder }
  StToastCloseHint = #$B5#$E3#$BB#$F7#$B9#$D8#$B1#$D5;  { toast: click to dismiss hint }

{$IFEND}

implementation

end.
