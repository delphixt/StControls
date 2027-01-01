object StControlsDemoDFMForm: TStControlsDemoDFMForm
  Left = 0
  Top = 0
  Width = 1220
  Height = 880
  Caption = 'StControls DFM Demo'
  OnCreate = FormCreate
  object PnlHeader: TPanel
    Align = alTop
    Left = 0
    Top = 0
    Width = 1212
    Height = 64
    BevelOuter = bvNone
    object LblTitle: TLabel
      Left = 20
      Top = 10
      Width = 900
      Height = 26
      AutoSize = False
      Caption = ''
    end
    object LblSub: TLabel
      Left = 20
      Top = 36
      Width = 1000
      Height = 20
      AutoSize = False
      Caption = ''
    end
  end
  object PnlLog: TPanel
    Align = alBottom
    Left = 0
    Top = 708
    Width = 1212
    Height = 164
    BevelOuter = bvNone
    object PnlLogHead: TPanel
      Align = alTop
      Left = 0
      Top = 0
      Width = 1212
      Height = 30
      BevelOuter = bvNone
      object LblLogTitle: TLabel
        Left = 16
        Top = 6
        Width = 700
        Height = 18
        AutoSize = False
        Caption = ''
      end
      object BtnLogClear: TButton
        TabOrder = 0
        Left = 1090
        Top = 3
        Width = 110
        Height = 24
        Caption = 'Clear'
        Tag = 100
      end
    end
    object MemoLog: TMemo
      TabOrder = 0
      Align = alClient
      Left = 0
      Top = 30
      Width = 1212
      Height = 134
      BorderStyle = bsNone
      ReadOnly = True
      ScrollBars = ssBoth
      WordWrap = False
    end
  end
  object PageMain: TPageControl
    Align = alClient
    Left = 0
    Top = 64
    Width = 1212
    Height = 644
    object TabDate: TTabSheet
      Caption = 'Date'
      object PnlDatePrev: TPanel
        Align = alLeft
        Left = 0
        Top = 0
        Width = 360
        Height = 600
        BevelOuter = bvNone
        object LblDateTitle: TLabel
          Left = 20
          Top = 12
          Width = 324
          Height = 24
          AutoSize = False
          Caption = ''
        end
        object LblDateHint: TLabel
          Left = 20
          Top = 38
          Width = 324
          Height = 52
          AutoSize = False
          Caption = ''
          WordWrap = True
        end
        object PnlDateCard: TPanel
          Left = 18
          Top = 96
          Width = 324
          Height = 212
          BevelOuter = bvNone
          object LblDateMainCap: TLabel
            Left = 12
            Top = 8
            Width = 300
            Height = 16
            AutoSize = False
            Caption = 'StDateMain'
          end
          object StDateMain: TStDateEdit
            Left = 16
            Top = 26
            Width = 288
            Height = 72
          end
          object LblDateSecondCap: TLabel
            Left = 12
            Top = 106
            Width = 300
            Height = 16
            AutoSize = False
            Caption = ''
          end
          object StDateSecond: TStDateEdit
            Left = 16
            Top = 124
            Width = 288
            Height = 72
          end
        end
        object LblDateStatusTitle: TLabel
          Left = 20
          Top = 318
          Width = 300
          Height = 18
          AutoSize = False
          Caption = ''
        end
        object LblDateStatus: TLabel
          Left = 20
          Top = 338
          Width = 324
          Height = 190
          AutoSize = False
          Caption = ''
          WordWrap = True
        end
        object LblDateNote: TLabel
          Left = 20
          Top = 534
          Width = 324
          Height = 70
          AutoSize = False
          Caption = ''
          WordWrap = True
        end
      end
      object ScrollDate: TScrollBox
        Align = alClient
        Left = 360
        Top = 0
        Width = 840
        Height = 600
        BorderStyle = bsNone
        object LblDateSecProps: TLabel
          Left = 16
          Top = 14
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object ChkDateReadOnly: TCheckBox
          TabOrder = 0
          Left = 16
          Top = 44
          Width = 236
          Height = 22
          Caption = 'ReadOnly'
          Tag = 301
        end
        object ChkDateShowClear: TCheckBox
          TabOrder = 1
          Left = 264
          Top = 44
          Width = 236
          Height = 22
          Caption = 'ShowClear'
          Tag = 302
        end
        object ChkDateShowClearAll: TCheckBox
          TabOrder = 2
          Left = 512
          Top = 44
          Width = 236
          Height = 22
          Caption = 'ShowClearAll'
          Tag = 303
        end
        object LblDateValue: TLabel
          Left = 16
          Top = 78
          Width = 170
          Height = 20
          AutoSize = False
          Caption = 'Value'
        end
        object EdDateValue: TEdit
          TabOrder = 3
          Left = 190
          Top = 74
          Width = 220
          Height = 24
          Text = ''
          Tag = 501
        end
        object BtnDateValueApply: TButton
          TabOrder = 4
          Left = 418
          Top = 74
          Width = 220
          Height = 26
          Caption = 'SetValue'
          Tag = 110
        end
        object BtnDateSetLeap: TButton
          TabOrder = 5
          Left = 16
          Top = 106
          Width = 250
          Height = 26
          Caption = 'SetValue 2024-02-29'
          Tag = 111
        end
        object BtnDateSetInvalid: TButton
          TabOrder = 6
          Left = 274
          Top = 106
          Width = 250
          Height = 26
          Caption = 'SetValue 2023-02-29'
          Tag = 112
        end
        object BtnDateSetDigits: TButton
          TabOrder = 7
          Left = 532
          Top = 106
          Width = 250
          Height = 26
          Caption = 'SetValue 20240131'
          Tag = 113
        end
        object BtnDateAsDate: TButton
          TabOrder = 8
          Left = 16
          Top = 138
          Width = 250
          Height = 26
          Caption = 'AsDate := 2024-03-15'
          Tag = 114
        end
        object BtnDateAsDateZero: TButton
          TabOrder = 9
          Left = 274
          Top = 138
          Width = 250
          Height = 26
          Caption = 'AsDate := 0'
          Tag = 115
        end
        object LblDateSecCollections: TLabel
          Left = 16
          Top = 174
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object BtnDateYearItems: TButton
          TabOrder = 10
          Left = 16
          Top = 204
          Width = 250
          Height = 26
          Caption = 'Toggle YearMenuItems'
          Tag = 116
        end
        object BtnDateMonthItems: TButton
          TabOrder = 11
          Left = 274
          Top = 204
          Width = 250
          Height = 26
          Caption = 'Toggle MonthMenuItems'
          Tag = 117
        end
        object BtnDateDayItems: TButton
          TabOrder = 12
          Left = 532
          Top = 204
          Width = 250
          Height = 26
          Caption = 'Toggle DayMenuItems'
          Tag = 118
        end
        object LblDateSecMethods: TLabel
          Left = 16
          Top = 240
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object BtnDateSetToday: TButton
          TabOrder = 13
          Left = 16
          Top = 270
          Width = 250
          Height = 26
          Caption = 'SetToday'
          Tag = 119
        end
        object BtnDateClear: TButton
          TabOrder = 14
          Left = 274
          Top = 270
          Width = 250
          Height = 26
          Caption = 'Clear'
          Tag = 120
        end
        object BtnDateStepPlus: TButton
          TabOrder = 15
          Left = 532
          Top = 270
          Width = 250
          Height = 26
          Caption = 'StepSegment(+1)'
          Tag = 121
        end
        object BtnDateStepMinus: TButton
          TabOrder = 16
          Left = 16
          Top = 302
          Width = 250
          Height = 26
          Caption = 'StepSegment(-1)'
          Tag = 122
        end
        object BtnDateDayCount: TButton
          TabOrder = 17
          Left = 274
          Top = 302
          Width = 250
          Height = 26
          Caption = 'DayMenuCount'
          Tag = 123
        end
        object LblDateSecTests: TLabel
          Left = 16
          Top = 338
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object BtnDateRunTests: TButton
          TabOrder = 18
          Left = 16
          Top = 368
          Width = 250
          Height = 26
          Caption = 'Run all Test*'
          Tag = 139
        end
        object BtnDateTestActivate: TButton
          TabOrder = 19
          Left = 274
          Top = 368
          Width = 250
          Height = 26
          Caption = 'TestActivate'
          Tag = 125
        end
        object BtnDateTestSetCaret: TButton
          TabOrder = 20
          Left = 532
          Top = 368
          Width = 250
          Height = 26
          Caption = 'TestSetCaret(0)'
          Tag = 126
        end
        object BtnDateTestSelectChar: TButton
          TabOrder = 21
          Left = 16
          Top = 400
          Width = 250
          Height = 26
          Caption = 'TestSelectChar(0)'
          Tag = 127
        end
        object BtnDateTestKey: TButton
          TabOrder = 22
          Left = 274
          Top = 400
          Width = 250
          Height = 26
          Caption = 'TestKey(9)'
          Tag = 128
        end
        object BtnDateTestVirtualKey: TButton
          TabOrder = 23
          Left = 532
          Top = 400
          Width = 250
          Height = 26
          Caption = 'TestVirtualKey(VK_RIGHT)'
          Tag = 129
        end
        object BtnDateTestPreset: TButton
          TabOrder = 24
          Left = 16
          Top = 432
          Width = 250
          Height = 26
          Caption = 'TestPreset(y,2024)'
          Tag = 130
        end
        object BtnDateTestLeave: TButton
          TabOrder = 25
          Left = 274
          Top = 432
          Width = 250
          Height = 26
          Caption = 'TestLeave'
          Tag = 131
        end
        object BtnDateTestRevert: TButton
          TabOrder = 26
          Left = 532
          Top = 432
          Width = 250
          Height = 26
          Caption = 'TestRevert'
          Tag = 132
        end
        object BtnDateTestHintAt: TButton
          TabOrder = 27
          Left = 16
          Top = 464
          Width = 250
          Height = 26
          Caption = 'TestHintAt(0)'
          Tag = 133
        end
        object BtnDateTestSegmentAt: TButton
          TabOrder = 28
          Left = 274
          Top = 464
          Width = 250
          Height = 26
          Caption = 'TestSegmentAt(0)'
          Tag = 134
        end
        object BtnDateTestSlotFromPoint: TButton
          TabOrder = 29
          Left = 532
          Top = 464
          Width = 250
          Height = 26
          Caption = 'TestSlotFromPoint(10,10)'
          Tag = 135
        end
        object BtnDateTestRealKey: TButton
          TabOrder = 30
          Left = 16
          Top = 496
          Width = 250
          Height = 26
          Caption = 'TestRealKey(VK_UP,[])'
          Tag = 136
        end
        object BtnDateTestMouseClick: TButton
          TabOrder = 31
          Left = 274
          Top = 496
          Width = 250
          Height = 26
          Caption = 'TestMouseClick(10,10)'
          Tag = 137
        end
        object BtnDateTestPaintTo: TButton
          TabOrder = 32
          Left = 532
          Top = 496
          Width = 250
          Height = 26
          Caption = 'TestPaintTo(canvas)'
          Tag = 138
        end
      end
    end
    object TabWeek: TTabSheet
      Caption = 'Week'
      object PnlWeekPrev: TPanel
        Align = alLeft
        Left = 0
        Top = 0
        Width = 360
        Height = 600
        BevelOuter = bvNone
        object LblWeekTitle: TLabel
          Left = 20
          Top = 12
          Width = 324
          Height = 24
          AutoSize = False
          Caption = ''
        end
        object LblWeekHint: TLabel
          Left = 20
          Top = 38
          Width = 324
          Height = 52
          AutoSize = False
          Caption = ''
          WordWrap = True
        end
        object PnlWeekCard: TPanel
          Left = 18
          Top = 96
          Width = 324
          Height = 212
          BevelOuter = bvNone
          object LblWeekMainCap: TLabel
            Left = 12
            Top = 8
            Width = 300
            Height = 16
            AutoSize = False
            Caption = 'StWeekMain'
          end
          object StWeekMain: TStWeekEdit
            Left = 16
            Top = 26
            Width = 288
            Height = 72
          end
          object LblWeekSecondCap: TLabel
            Left = 12
            Top = 106
            Width = 300
            Height = 16
            AutoSize = False
            Caption = ''
          end
          object StWeekSecond: TStWeekEdit
            Left = 16
            Top = 124
            Width = 288
            Height = 72
          end
        end
        object LblWeekStatusTitle: TLabel
          Left = 20
          Top = 318
          Width = 300
          Height = 18
          AutoSize = False
          Caption = ''
        end
        object LblWeekStatus: TLabel
          Left = 20
          Top = 338
          Width = 324
          Height = 190
          AutoSize = False
          Caption = ''
          WordWrap = True
        end
        object LblWeekNote: TLabel
          Left = 20
          Top = 534
          Width = 324
          Height = 70
          AutoSize = False
          Caption = ''
          WordWrap = True
        end
      end
      object ScrollWeek: TScrollBox
        Align = alClient
        Left = 360
        Top = 0
        Width = 840
        Height = 600
        BorderStyle = bsNone
        object LblWeekSecProps: TLabel
          Left = 16
          Top = 14
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object ChkWeekReadOnly: TCheckBox
          TabOrder = 0
          Left = 16
          Top = 44
          Width = 236
          Height = 22
          Caption = 'ReadOnly'
          Tag = 311
        end
        object ChkWeekShowClear: TCheckBox
          TabOrder = 1
          Left = 264
          Top = 44
          Width = 236
          Height = 22
          Caption = 'ShowClear'
          Tag = 312
        end
        object LblWeekValue: TLabel
          Left = 16
          Top = 78
          Width = 170
          Height = 20
          AutoSize = False
          Caption = 'Value'
        end
        object EdWeekValue: TEdit
          TabOrder = 2
          Left = 190
          Top = 74
          Width = 220
          Height = 24
          Text = ''
          Tag = 502
        end
        object BtnWeekValueApply: TButton
          TabOrder = 3
          Left = 418
          Top = 74
          Width = 220
          Height = 26
          Caption = 'SetValue'
          Tag = 140
        end
        object BtnWeekSetMonday: TButton
          TabOrder = 4
          Left = 16
          Top = 106
          Width = 250
          Height = 26
          Caption = 'SetValue Monday'
          Tag = 141
        end
        object BtnWeekSetSunday: TButton
          TabOrder = 5
          Left = 274
          Top = 106
          Width = 250
          Height = 26
          Caption = 'SetValue Sunday'
          Tag = 142
        end
        object BtnWeekDay6: TButton
          TabOrder = 6
          Left = 532
          Top = 106
          Width = 250
          Height = 26
          Caption = 'DayOfWeek := 6'
          Tag = 143
        end
        object BtnWeekDay0: TButton
          TabOrder = 7
          Left = 16
          Top = 138
          Width = 250
          Height = 26
          Caption = 'DayOfWeek := 0'
          Tag = 144
        end
        object BtnWeekParse: TButton
          TabOrder = 8
          Left = 274
          Top = 138
          Width = 250
          Height = 26
          Caption = 'DayCharOf / ParseWeekDay'
          Tag = 145
        end
        object LblWeekSecCollections: TLabel
          Left = 16
          Top = 174
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object BtnWeekItemsToggle: TButton
          TabOrder = 9
          Left = 16
          Top = 204
          Width = 250
          Height = 26
          Caption = 'Toggle WeekMenuItems'
          Tag = 146
        end
        object LblWeekSecMethods: TLabel
          Left = 16
          Top = 240
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object BtnWeekClear: TButton
          TabOrder = 10
          Left = 16
          Top = 270
          Width = 250
          Height = 26
          Caption = 'Clear'
          Tag = 147
        end
        object LblWeekSecTests: TLabel
          Left = 16
          Top = 306
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object BtnWeekRunTests: TButton
          TabOrder = 11
          Left = 16
          Top = 336
          Width = 250
          Height = 26
          Caption = 'Run all Test*'
          Tag = 148
        end
        object BtnWeekTestActivate: TButton
          TabOrder = 12
          Left = 274
          Top = 336
          Width = 250
          Height = 26
          Caption = 'TestActivate'
          Tag = 149
        end
        object BtnWeekTestKey: TButton
          TabOrder = 13
          Left = 532
          Top = 336
          Width = 250
          Height = 26
          Caption = 'TestKey(6)'
          Tag = 150
        end
        object BtnWeekTestVirtualKey: TButton
          TabOrder = 14
          Left = 16
          Top = 368
          Width = 250
          Height = 26
          Caption = 'TestVirtualKey(VK_DOWN)'
          Tag = 151
        end
        object BtnWeekTestPreset: TButton
          TabOrder = 15
          Left = 274
          Top = 368
          Width = 250
          Height = 26
          Caption = 'TestPreset(5)'
          Tag = 152
        end
        object BtnWeekTestLeave: TButton
          TabOrder = 16
          Left = 532
          Top = 368
          Width = 250
          Height = 26
          Caption = 'TestLeave'
          Tag = 153
        end
        object BtnWeekTestRevert: TButton
          TabOrder = 17
          Left = 16
          Top = 400
          Width = 250
          Height = 26
          Caption = 'TestRevert'
          Tag = 154
        end
        object BtnWeekTestMouseClick: TButton
          TabOrder = 18
          Left = 274
          Top = 400
          Width = 250
          Height = 26
          Caption = 'TestMouseClick(10,10)'
          Tag = 155
        end
        object BtnWeekTestPaintTo: TButton
          TabOrder = 19
          Left = 532
          Top = 400
          Width = 250
          Height = 26
          Caption = 'TestPaintTo(canvas)'
          Tag = 156
        end
        object BtnWeekTestHintOf: TButton
          TabOrder = 20
          Left = 16
          Top = 432
          Width = 250
          Height = 26
          Caption = 'TestHintOf(0)'
          Tag = 157
        end
        object BtnWeekTestSlotFromPoint: TButton
          TabOrder = 21
          Left = 274
          Top = 432
          Width = 250
          Height = 26
          Caption = 'TestSlotFromPoint(10,10)'
          Tag = 158
        end
        object BtnWeekTestSegmentAt: TButton
          TabOrder = 22
          Left = 532
          Top = 432
          Width = 250
          Height = 26
          Caption = 'TestSegmentAt(0)'
          Tag = 159
        end
      end
    end
    object TabTime: TTabSheet
      Caption = 'Time'
      object PnlTimePrev: TPanel
        Align = alLeft
        Left = 0
        Top = 0
        Width = 360
        Height = 600
        BevelOuter = bvNone
        object LblTimeTitle: TLabel
          Left = 20
          Top = 12
          Width = 324
          Height = 24
          AutoSize = False
          Caption = ''
        end
        object LblTimeHint: TLabel
          Left = 20
          Top = 38
          Width = 324
          Height = 52
          AutoSize = False
          Caption = ''
          WordWrap = True
        end
        object PnlTimeCard: TPanel
          Left = 18
          Top = 96
          Width = 324
          Height = 212
          BevelOuter = bvNone
          object LblTimeMainCap: TLabel
            Left = 12
            Top = 8
            Width = 300
            Height = 16
            AutoSize = False
            Caption = 'StTimeMain'
          end
          object StTimeMain: TStTimeEdit
            Left = 16
            Top = 26
            Width = 288
            Height = 72
          end
          object LblTimeSecondCap: TLabel
            Left = 12
            Top = 106
            Width = 300
            Height = 16
            AutoSize = False
            Caption = ''
          end
          object StTimeSecond: TStTimeEdit
            Left = 16
            Top = 124
            Width = 288
            Height = 72
          end
        end
        object LblTimeStatusTitle: TLabel
          Left = 20
          Top = 318
          Width = 300
          Height = 18
          AutoSize = False
          Caption = ''
        end
        object LblTimeStatus: TLabel
          Left = 20
          Top = 338
          Width = 324
          Height = 190
          AutoSize = False
          Caption = ''
          WordWrap = True
        end
        object LblTimeNote: TLabel
          Left = 20
          Top = 534
          Width = 324
          Height = 70
          AutoSize = False
          Caption = ''
          WordWrap = True
        end
      end
      object ScrollTime: TScrollBox
        Align = alClient
        Left = 360
        Top = 0
        Width = 840
        Height = 600
        BorderStyle = bsNone
        object LblTimeSecProps: TLabel
          Left = 16
          Top = 14
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object ChkTimeReadOnly: TCheckBox
          TabOrder = 0
          Left = 16
          Top = 44
          Width = 236
          Height = 22
          Caption = 'ReadOnly'
          Tag = 321
        end
        object ChkTimeShowClear: TCheckBox
          TabOrder = 1
          Left = 264
          Top = 44
          Width = 236
          Height = 22
          Caption = 'ShowClear'
          Tag = 322
        end
        object ChkTimeShowClearAll: TCheckBox
          TabOrder = 2
          Left = 512
          Top = 44
          Width = 236
          Height = 22
          Caption = 'ShowClearAll'
          Tag = 323
        end
        object LblTimeValue: TLabel
          Left = 16
          Top = 78
          Width = 170
          Height = 20
          AutoSize = False
          Caption = 'Value'
        end
        object EdTimeValue: TEdit
          TabOrder = 3
          Left = 190
          Top = 74
          Width = 220
          Height = 24
          Text = ''
          Tag = 503
        end
        object BtnTimeValueApply: TButton
          TabOrder = 4
          Left = 418
          Top = 74
          Width = 220
          Height = 26
          Caption = 'SetValue'
          Tag = 160
        end
        object BtnTimeSet0830: TButton
          TabOrder = 5
          Left = 16
          Top = 106
          Width = 250
          Height = 26
          Caption = 'SetValue 08:30:00,250'
          Tag = 161
        end
        object BtnTimeSet2359: TButton
          TabOrder = 6
          Left = 274
          Top = 106
          Width = 250
          Height = 26
          Caption = 'SetValue 235959999'
          Tag = 162
        end
        object BtnTimeAsMs: TButton
          TabOrder = 7
          Left = 532
          Top = 106
          Width = 250
          Height = 26
          Caption = 'AsMilliseconds := 3723004'
          Tag = 163
        end
        object BtnTimeAsTime: TButton
          TabOrder = 8
          Left = 16
          Top = 138
          Width = 250
          Height = 26
          Caption = 'AsTime := 0.5'
          Tag = 164
        end
        object BtnTimeAsTimeZero: TButton
          TabOrder = 9
          Left = 274
          Top = 138
          Width = 250
          Height = 26
          Caption = 'AsTime := 0'
          Tag = 165
        end
        object LblTimeSecCollections: TLabel
          Left = 16
          Top = 174
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object BtnTimeHourItems: TButton
          TabOrder = 10
          Left = 16
          Top = 204
          Width = 250
          Height = 26
          Caption = 'Toggle HourMenuItems'
          Tag = 166
        end
        object BtnTimeMinuteItems: TButton
          TabOrder = 11
          Left = 274
          Top = 204
          Width = 250
          Height = 26
          Caption = 'Toggle MinuteMenuItems'
          Tag = 167
        end
        object BtnTimeSecondItems: TButton
          TabOrder = 12
          Left = 532
          Top = 204
          Width = 250
          Height = 26
          Caption = 'Toggle SecondMenuItems'
          Tag = 168
        end
        object BtnTimeMsItems: TButton
          TabOrder = 13
          Left = 16
          Top = 236
          Width = 250
          Height = 26
          Caption = 'Toggle MillisecondMenuItems'
          Tag = 169
        end
        object LblTimeSecMethods: TLabel
          Left = 16
          Top = 272
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object BtnTimeSetTime: TButton
          TabOrder = 14
          Left = 16
          Top = 302
          Width = 250
          Height = 26
          Caption = 'SetTime(8,30,15,500)'
          Tag = 170
        end
        object BtnTimeSetNow: TButton
          TabOrder = 15
          Left = 274
          Top = 302
          Width = 250
          Height = 26
          Caption = 'SetNow'
          Tag = 171
        end
        object BtnTimeClear: TButton
          TabOrder = 16
          Left = 532
          Top = 302
          Width = 250
          Height = 26
          Caption = 'Clear'
          Tag = 172
        end
        object BtnTimeStepPlus: TButton
          TabOrder = 17
          Left = 16
          Top = 334
          Width = 250
          Height = 26
          Caption = 'StepSegment(+1)'
          Tag = 173
        end
        object BtnTimeStepMinus: TButton
          TabOrder = 18
          Left = 274
          Top = 334
          Width = 250
          Height = 26
          Caption = 'StepSegment(-1)'
          Tag = 174
        end
        object LblTimeSecTests: TLabel
          Left = 16
          Top = 370
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object BtnTimeRunTests: TButton
          TabOrder = 19
          Left = 16
          Top = 400
          Width = 250
          Height = 26
          Caption = 'Run all Test*'
          Tag = 190
        end
        object BtnTimeTestActivate: TButton
          TabOrder = 20
          Left = 274
          Top = 400
          Width = 250
          Height = 26
          Caption = 'TestActivate'
          Tag = 175
        end
        object BtnTimeTestSetCaret: TButton
          TabOrder = 21
          Left = 532
          Top = 400
          Width = 250
          Height = 26
          Caption = 'TestSetCaret(0)'
          Tag = 176
        end
        object BtnTimeTestSelectChar: TButton
          TabOrder = 22
          Left = 16
          Top = 432
          Width = 250
          Height = 26
          Caption = 'TestSelectChar(0)'
          Tag = 177
        end
        object BtnTimeTestKey: TButton
          TabOrder = 23
          Left = 274
          Top = 432
          Width = 250
          Height = 26
          Caption = 'TestKey(9)'
          Tag = 178
        end
        object BtnTimeTestVirtualKey: TButton
          TabOrder = 24
          Left = 532
          Top = 432
          Width = 250
          Height = 26
          Caption = 'TestVirtualKey(VK_RIGHT)'
          Tag = 179
        end
        object BtnTimeTestPreset: TButton
          TabOrder = 25
          Left = 16
          Top = 464
          Width = 250
          Height = 26
          Caption = 'TestPreset(h,7)'
          Tag = 180
        end
        object BtnTimeTestLeave: TButton
          TabOrder = 26
          Left = 274
          Top = 464
          Width = 250
          Height = 26
          Caption = 'TestLeave'
          Tag = 181
        end
        object BtnTimeTestRevert: TButton
          TabOrder = 27
          Left = 532
          Top = 464
          Width = 250
          Height = 26
          Caption = 'TestRevert'
          Tag = 182
        end
        object BtnTimeTestHintAt: TButton
          TabOrder = 28
          Left = 16
          Top = 496
          Width = 250
          Height = 26
          Caption = 'TestHintAt(0)'
          Tag = 183
        end
        object BtnTimeTestSegmentAt: TButton
          TabOrder = 29
          Left = 274
          Top = 496
          Width = 250
          Height = 26
          Caption = 'TestSegmentAt(0)'
          Tag = 184
        end
        object BtnTimeTestCharFromPoint: TButton
          TabOrder = 30
          Left = 532
          Top = 496
          Width = 250
          Height = 26
          Caption = 'TestCharFromPoint(10,10)'
          Tag = 185
        end
        object BtnTimeTestCharIndexFromPoint: TButton
          TabOrder = 31
          Left = 16
          Top = 528
          Width = 250
          Height = 26
          Caption = 'TestCharIndexFromPoint(10)'
          Tag = 186
        end
        object BtnTimeTestRealKey: TButton
          TabOrder = 32
          Left = 274
          Top = 528
          Width = 250
          Height = 26
          Caption = 'TestRealKey(VK_UP,[])'
          Tag = 187
        end
        object BtnTimeTestMouseClick: TButton
          TabOrder = 33
          Left = 532
          Top = 528
          Width = 250
          Height = 26
          Caption = 'TestMouseClick(10,10)'
          Tag = 188
        end
        object BtnTimeTestPaintTo: TButton
          TabOrder = 34
          Left = 16
          Top = 560
          Width = 250
          Height = 26
          Caption = 'TestPaintTo(canvas)'
          Tag = 189
        end
      end
    end
    object TabInline: TTabSheet
      Caption = 'Inline'
      object PnlInlinePrev: TPanel
        Align = alLeft
        Left = 0
        Top = 0
        Width = 360
        Height = 600
        BevelOuter = bvNone
        object LblInlineTitle: TLabel
          Left = 20
          Top = 12
          Width = 324
          Height = 24
          AutoSize = False
          Caption = ''
        end
        object LblInlineHint: TLabel
          Left = 20
          Top = 38
          Width = 324
          Height = 52
          AutoSize = False
          Caption = ''
          WordWrap = True
        end
        object PnlInlineCard: TPanel
          Left = 18
          Top = 96
          Width = 324
          Height = 174
          BevelOuter = bvNone
          object LblInlineMainCap: TLabel
            Left = 12
            Top = 8
            Width = 300
            Height = 16
            AutoSize = False
            Caption = 'InlineEditDemo'
          end
          object InlineEditDemo: TInlineEdit
            Left = 16
            Top = 26
            Width = 288
            Height = 34
          end
          object LblInlineSecondCap: TLabel
            Left = 12
            Top = 68
            Width = 300
            Height = 16
            AutoSize = False
            Caption = ''
          end
          object InlineSecond: TInlineEdit
            Left = 16
            Top = 86
            Width = 288
            Height = 34
          end
        end
        object LblInlineStatusTitle: TLabel
          Left = 20
          Top = 280
          Width = 300
          Height = 18
          AutoSize = False
          Caption = ''
        end
        object LblInlineStatus: TLabel
          Left = 20
          Top = 300
          Width = 324
          Height = 190
          AutoSize = False
          Caption = ''
          WordWrap = True
        end
        object LblInlineNote: TLabel
          Left = 20
          Top = 496
          Width = 324
          Height = 70
          AutoSize = False
          Caption = ''
          WordWrap = True
        end
      end
      object ScrollInline: TScrollBox
        Align = alClient
        Left = 360
        Top = 0
        Width = 840
        Height = 600
        BorderStyle = bsNone
        object LblInlineSecProps: TLabel
          Left = 16
          Top = 14
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object ChkInlineReadOnly: TCheckBox
          TabOrder = 0
          Left = 16
          Top = 44
          Width = 236
          Height = 22
          Caption = 'ReadOnly'
          Tag = 331
        end
        object LblInlineAlignment: TLabel
          Left = 16
          Top = 78
          Width = 170
          Height = 20
          AutoSize = False
          Caption = 'Alignment'
        end
        object CboInlineAlign: TComboBox
          TabOrder = 1
          Left = 190
          Top = 74
          Width = 260
          Height = 22
          Style = csDropDownList
          Tag = 401
          Items.Strings = (
            'taLeftJustify'
            'taCenter'
            'taRightJustify')
        end
        object LblInlineText: TLabel
          Left = 16
          Top = 110
          Width = 170
          Height = 20
          AutoSize = False
          Caption = 'Text'
        end
        object EdInlineText: TEdit
          TabOrder = 2
          Left = 190
          Top = 106
          Width = 220
          Height = 24
          Text = ''
          Tag = 504
        end
        object BtnInlineTextApply: TButton
          TabOrder = 3
          Left = 418
          Top = 106
          Width = 220
          Height = 26
          Caption = 'Text := ...'
          Tag = 191
        end
        object BtnInlineTextName: TButton
          TabOrder = 4
          Left = 16
          Top = 138
          Width = 250
          Height = 26
          Caption = 'Text := Name'
          Tag = 192
        end
        object BtnInlineToggleName: TButton
          TabOrder = 5
          Left = 274
          Top = 138
          Width = 250
          Height = 26
          Caption = 'Toggle Name'
          Tag = 193
        end
        object BtnInlineEditColor: TButton
          TabOrder = 6
          Left = 532
          Top = 138
          Width = 250
          Height = 26
          Caption = 'Cycle EditColor'
          Tag = 194
        end
        object BtnInlineBorderColor: TButton
          TabOrder = 7
          Left = 16
          Top = 170
          Width = 250
          Height = 26
          Caption = 'Cycle EditBorderColor'
          Tag = 195
        end
        object ChkInlineShowMenu: TCheckBox
          TabOrder = 14
          Left = 274
          Top = 172
          Width = 250
          Height = 22
          Caption = 'ShowContextMenu'
          Tag = 332
        end
        object LblInlineSecMethods: TLabel
          Left = 16
          Top = 206
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object BtnInlineBegin: TButton
          TabOrder = 8
          Left = 16
          Top = 236
          Width = 250
          Height = 26
          Caption = 'BeginEdit'
          Tag = 196
        end
        object BtnInlineCancel: TButton
          TabOrder = 9
          Left = 274
          Top = 236
          Width = 250
          Height = 26
          Caption = 'CancelEdit'
          Tag = 197
        end
        object BtnInlineCommit: TButton
          TabOrder = 10
          Left = 532
          Top = 236
          Width = 250
          Height = 26
          Caption = 'CommitText(Edit)'
          Tag = 198
        end
        object LblInlineSecTests: TLabel
          Left = 16
          Top = 272
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object BtnInlineTestClick: TButton
          TabOrder = 11
          Left = 16
          Top = 302
          Width = 250
          Height = 26
          Caption = 'TestMouseClick(20,10)'
          Tag = 199
        end
        object BtnInlineTestPaint: TButton
          TabOrder = 12
          Left = 274
          Top = 302
          Width = 250
          Height = 26
          Caption = 'TestPaintTo(canvas)'
          Tag = 200
        end
        object BtnInlineTestRight: TButton
          TabOrder = 13
          Left = 532
          Top = 302
          Width = 250
          Height = 26
          Caption = 'TestRightClick(20,10)'
          Tag = 201
        end
        object LblInlineSecMenu: TLabel
          Left = 16
          Top = 338
          Width = 520
          Height = 22
          AutoSize = False
          Caption = ''
        end
        object BtnInlineInsertDate: TButton
          TabOrder = 15
          Left = 16
          Top = 368
          Width = 250
          Height = 26
          Caption = 'InsertDate'
          Tag = 274
        end
        object BtnInlineInsertTime: TButton
          TabOrder = 16
          Left = 274
          Top = 368
          Width = 250
          Height = 26
          Caption = 'InsertTime'
          Tag = 275
        end
        object BtnInlineSelectAll: TButton
          TabOrder = 17
          Left = 532
          Top = 368
          Width = 250
          Height = 26
          Caption = 'SelectAll'
          Tag = 276
        end
        object BtnInlineCopy: TButton
          TabOrder = 18
          Left = 16
          Top = 400
          Width = 250
          Height = 26
          Caption = 'CopyToClipboard'
          Tag = 277
        end
        object BtnInlineClear: TButton
          TabOrder = 19
          Left = 274
          Top = 400
          Width = 250
          Height = 26
          Caption = 'Clear'
          Tag = 278
        end
        object BtnInlineToggleCustom: TButton
          TabOrder = 20
          Left = 532
          Top = 400
          Width = 250
          Height = 26
          Caption = 'Toggle Custom Item'
          Tag = 279
        end
        object BtnInlinePopupMenu: TButton
          TabOrder = 21
          Left = 16
          Top = 432
          Width = 250
          Height = 26
          Caption = 'PopupContextMenu'
          Tag = 280
        end
        object BtnInlineBuildMenu: TButton
          TabOrder = 22
          Left = 274
          Top = 432
          Width = 250
          Height = 26
          Caption = 'BuildContextMenu'
          Tag = 281
        end
        object BtnInlineResetMenu: TButton
          TabOrder = 23
          Left = 532
          Top = 432
          Width = 250
          Height = 26
          Caption = 'ResetMenuItems'
          Tag = 282
        end
      end
    end
    object TabToast: TTabSheet
      Caption = 'Toast'
      object PnlToastPrev: TPanel
        Align = alLeft
        Left = 0
        Top = 0
        Width = 360
        Height = 600
        BevelOuter = bvNone
        object LblToastTitle: TLabel
          Left = 20
          Top = 12
          Width = 324
          Height = 24
          AutoSize = False
          Caption = ''
        end
        object LblToastHint: TLabel
          Left = 20
          Top = 38
          Width = 324
          Height = 84
          AutoSize = False
          Caption = ''
          WordWrap = True
        end
        object LblToastStatusTitle: TLabel
          Left = 20
          Top = 136
          Width = 300
          Height = 18
          AutoSize = False
          Caption = ''
        end
        object LblToastStatus: TLabel
          Left = 20
          Top = 158
          Width = 324
          Height = 230
          AutoSize = False
          Caption = ''
          WordWrap = True
        end
        object LblToastNote: TLabel
          Left = 20
          Top = 400
          Width = 324
          Height = 120
          AutoSize = False
          Caption = ''
          WordWrap = True
        end
      end
      object PageToast: TPageControl
        Align = alClient
        Left = 360
        Top = 0
        Width = 840
        Height = 600
        object TabToastProps: TTabSheet
          Caption = 'Props'
          object ScrollToastProps: TScrollBox
            Align = alClient
            Left = 0
            Top = 0
            Width = 836
            Height = 576
            BorderStyle = bsNone
            object LblToastSecBasic: TLabel
              Left = 16
              Top = 14
              Width = 520
              Height = 22
              AutoSize = False
              Caption = ''
            end
            object LblToastKind: TLabel
              Left = 16
              Top = 48
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'Kind'
            end
            object CboToastKind: TComboBox
              TabOrder = 0
              Left = 190
              Top = 44
              Width = 260
              Height = 22
              Style = csDropDownList
              Tag = 402
              Items.Strings = (
                'tkNone'
                'tkInfo'
                'tkSuccess'
                'tkWarning'
                'tkError')
            end
            object LblToastAnim: TLabel
              Left = 16
              Top = 80
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'Animation'
            end
            object CboToastAnim: TComboBox
              TabOrder = 1
              Left = 190
              Top = 76
              Width = 260
              Height = 22
              Style = csDropDownList
              Tag = 403
              Items.Strings = (
                'taNone'
                'taFade'
                'taSlideUp'
                'taSlideDown'
                'taSlideLeft'
                'taSlideRight')
            end
            object LblToastDuration: TLabel
              Left = 16
              Top = 112
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'Duration (ms)'
            end
            object EdToastDuration: TEdit
              TabOrder = 2
              Left = 190
              Top = 108
              Width = 120
              Height = 24
              Text = ''
              Tag = 510
            end
            object LblToastFade: TLabel
              Left = 16
              Top = 142
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'FadeDuration (ms)'
            end
            object EdToastFade: TEdit
              TabOrder = 3
              Left = 190
              Top = 138
              Width = 120
              Height = 24
              Text = ''
              Tag = 511
            end
            object LblToastMaxCount: TLabel
              Left = 16
              Top = 172
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'MaxCount'
            end
            object EdToastMaxCount: TEdit
              TabOrder = 4
              Left = 190
              Top = 168
              Width = 120
              Height = 24
              Text = ''
              Tag = 512
            end
            object ChkToastAllowDuplicate: TCheckBox
              TabOrder = 5
              Left = 16
              Top = 198
              Width = 236
              Height = 22
              Caption = 'AllowDuplicate'
              Tag = 341
            end
            object ChkToastSound: TCheckBox
              TabOrder = 6
              Left = 264
              Top = 198
              Width = 236
              Height = 22
              Caption = 'SoundEnabled'
              Tag = 342
            end
            object ChkToastPaused: TCheckBox
              TabOrder = 7
              Left = 512
              Top = 198
              Width = 236
              Height = 22
              Caption = 'Paused'
              Tag = 343
            end
            object ChkToastPauseOnHover: TCheckBox
              TabOrder = 8
              Left = 16
              Top = 226
              Width = 236
              Height = 22
              Caption = 'PauseOnHover'
              Tag = 344
            end
            object ChkToastClickToClose: TCheckBox
              TabOrder = 9
              Left = 264
              Top = 226
              Width = 236
              Height = 22
              Caption = 'ClickToClose'
              Tag = 345
            end
            object ChkToastStayOnTop: TCheckBox
              TabOrder = 10
              Left = 512
              Top = 226
              Width = 236
              Height = 22
              Caption = 'StayOnTop'
              Tag = 346
            end
            object LblToastSecLayout: TLabel
              Left = 16
              Top = 256
              Width = 520
              Height = 22
              AutoSize = False
              Caption = ''
            end
            object LblToastPosition: TLabel
              Left = 16
              Top = 290
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'Position'
            end
            object CboToastPosition: TComboBox
              TabOrder = 11
              Left = 190
              Top = 286
              Width = 260
              Height = 22
              Style = csDropDownList
              Tag = 404
              Items.Strings = (
                'tpActiveCenterBottom'
                'tpTopLeft'
                'tpTopCenter'
                'tpTopRight'
                'tpBottomLeft'
                'tpBottomCenter'
                'tpBottomRight'
                'tpScreenCenter'
                'tpCustom')
            end
            object LblToastCustomX: TLabel
              Left = 16
              Top = 322
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'CustomX'
            end
            object EdToastCustomX: TEdit
              TabOrder = 12
              Left = 190
              Top = 318
              Width = 120
              Height = 24
              Text = ''
              Tag = 513
            end
            object LblToastCustomY: TLabel
              Left = 16
              Top = 352
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'CustomY'
            end
            object EdToastCustomY: TEdit
              TabOrder = 13
              Left = 190
              Top = 348
              Width = 120
              Height = 24
              Text = ''
              Tag = 514
            end
            object LblToastMargin: TLabel
              Left = 16
              Top = 382
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'Margin'
            end
            object EdToastMargin: TEdit
              TabOrder = 14
              Left = 190
              Top = 378
              Width = 120
              Height = 24
              Text = ''
              Tag = 515
            end
            object LblToastSpacing: TLabel
              Left = 16
              Top = 412
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'Spacing'
            end
            object EdToastSpacing: TEdit
              TabOrder = 15
              Left = 190
              Top = 408
              Width = 120
              Height = 24
              Text = ''
              Tag = 516
            end
            object LblToastWidth: TLabel
              Left = 16
              Top = 442
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'Width'
            end
            object EdToastWidth: TEdit
              TabOrder = 16
              Left = 190
              Top = 438
              Width = 120
              Height = 24
              Text = ''
              Tag = 517
            end
            object LblToastMinWidth: TLabel
              Left = 16
              Top = 472
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'MinWidth'
            end
            object EdToastMinWidth: TEdit
              TabOrder = 17
              Left = 190
              Top = 468
              Width = 120
              Height = 24
              Text = ''
              Tag = 518
            end
            object LblToastMinHeight: TLabel
              Left = 16
              Top = 502
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'MinHeight'
            end
            object EdToastMinHeight: TEdit
              TabOrder = 18
              Left = 190
              Top = 498
              Width = 120
              Height = 24
              Text = ''
              Tag = 519
            end
            object LblToastOpacity: TLabel
              Left = 16
              Top = 532
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'Opacity (0-255)'
            end
            object EdToastOpacity: TEdit
              TabOrder = 19
              Left = 190
              Top = 528
              Width = 120
              Height = 24
              Text = ''
              Tag = 520
            end
            object LblToastRadius: TLabel
              Left = 16
              Top = 562
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'BorderRadius'
            end
            object EdToastBorderRadius: TEdit
              TabOrder = 20
              Left = 190
              Top = 558
              Width = 120
              Height = 24
              Text = ''
              Tag = 521
            end
            object LblToastSecLook: TLabel
              Left = 16
              Top = 588
              Width = 520
              Height = 22
              AutoSize = False
              Caption = ''
            end
            object ChkToastShowIcon: TCheckBox
              TabOrder = 21
              Left = 16
              Top = 618
              Width = 236
              Height = 22
              Caption = 'ShowIcon'
              Tag = 347
            end
            object ChkToastShowProgress: TCheckBox
              TabOrder = 22
              Left = 264
              Top = 618
              Width = 236
              Height = 22
              Caption = 'ShowProgress'
              Tag = 348
            end
            object ChkToastShowCloseButton: TCheckBox
              TabOrder = 23
              Left = 512
              Top = 618
              Width = 236
              Height = 22
              Caption = 'ShowCloseButton'
              Tag = 349
            end
            object ChkToastShowCloseHint: TCheckBox
              TabOrder = 24
              Left = 16
              Top = 646
              Width = 236
              Height = 22
              Caption = 'ShowCloseHint'
              Tag = 350
            end
            object ChkToastUseCustomBg: TCheckBox
              TabOrder = 25
              Left = 264
              Top = 646
              Width = 236
              Height = 22
              Caption = 'UseCustomBackground'
              Tag = 351
            end
            object LblToastCloseHint: TLabel
              Left = 16
              Top = 680
              Width = 170
              Height = 20
              AutoSize = False
              Caption = 'CloseHintText'
            end
            object EdToastCloseHint: TEdit
              TabOrder = 26
              Left = 190
              Top = 676
              Width = 220
              Height = 24
              Text = ''
              Tag = 505
            end
            object BtnToastCloseHintApply: TButton
              TabOrder = 27
              Left = 418
              Top = 676
              Width = 220
              Height = 26
              Caption = 'Apply CloseHintText'
              Tag = 240
            end
            object BtnToastColorProgress: TButton
              TabOrder = 28
              Left = 16
              Top = 708
              Width = 250
              Height = 26
              Caption = 'Cycle ProgressColor'
              Tag = 241
            end
            object BtnToastColorText: TButton
              TabOrder = 29
              Left = 274
              Top = 708
              Width = 250
              Height = 26
              Caption = 'Cycle TextColor'
              Tag = 242
            end
            object BtnToastColorInfo: TButton
              TabOrder = 30
              Left = 532
              Top = 708
              Width = 250
              Height = 26
              Caption = 'Cycle InfoColor'
              Tag = 243
            end
            object BtnToastColorSuccess: TButton
              TabOrder = 31
              Left = 16
              Top = 740
              Width = 250
              Height = 26
              Caption = 'Cycle SuccessColor'
              Tag = 244
            end
            object BtnToastColorWarning: TButton
              TabOrder = 32
              Left = 274
              Top = 740
              Width = 250
              Height = 26
              Caption = 'Cycle WarningColor'
              Tag = 245
            end
            object BtnToastColorError: TButton
              TabOrder = 33
              Left = 532
              Top = 740
              Width = 250
              Height = 26
              Caption = 'Cycle ErrorColor'
              Tag = 246
            end
            object BtnToastColorBg: TButton
              TabOrder = 34
              Left = 16
              Top = 772
              Width = 250
              Height = 26
              Caption = 'Cycle BackgroundColor'
              Tag = 247
            end
            object BtnToastFontCycle: TButton
              TabOrder = 35
              Left = 16
              Top = 808
              Width = 250
              Height = 26
              Caption = 'Cycle Font'
              Tag = 248
            end
            object BtnToastResetDefaults: TButton
              TabOrder = 36
              Left = 274
              Top = 808
              Width = 250
              Height = 26
              Caption = 'Reset Defaults'
              Tag = 249
            end
            object LblToastIntHint: TLabel
              Left = 16
              Top = 844
              Width = 770
              Height = 40
              AutoSize = False
              Caption = ''
              WordWrap = True
            end
          end
        end
        object TabToastMethods: TTabSheet
          Caption = 'Methods'
          object ScrollToastMethods: TScrollBox
            Align = alClient
            Left = 0
            Top = 0
            Width = 836
            Height = 576
            BorderStyle = bsNone
            object LblToastSecShow: TLabel
              Left = 16
              Top = 14
              Width = 520
              Height = 22
              AutoSize = False
              Caption = ''
            end
            object BtnToastShow: TButton
              TabOrder = 0
              Left = 16
              Top = 44
              Width = 250
              Height = 26
              Caption = 'Show(msg)'
              Tag = 210
            end
            object BtnToastShowEx: TButton
              TabOrder = 1
              Left = 274
              Top = 44
              Width = 250
              Height = 26
              Caption = 'ShowEx(msg, tkSuccess)'
              Tag = 211
            end
            object BtnToastShowWithTitle: TButton
              TabOrder = 2
              Left = 532
              Top = 44
              Width = 250
              Height = 26
              Caption = 'ShowWithTitle(title,msg)'
              Tag = 212
            end
            object BtnToastShowAtMsg: TButton
              TabOrder = 3
              Left = 16
              Top = 76
              Width = 250
              Height = 26
              Caption = 'ShowAt(msg, Point)'
              Tag = 213
            end
            object BtnToastShowAtTitle: TButton
              TabOrder = 4
              Left = 274
              Top = 76
              Width = 250
              Height = 26
              Caption = 'ShowAt(title,msg,Point)'
              Tag = 214
            end
            object BtnToastInfoMsg: TButton
              TabOrder = 5
              Left = 532
              Top = 76
              Width = 250
              Height = 26
              Caption = 'Info(msg)'
              Tag = 215
            end
            object BtnToastInfoTitle: TButton
              TabOrder = 6
              Left = 16
              Top = 108
              Width = 250
              Height = 26
              Caption = 'Info(title,msg)'
              Tag = 216
            end
            object BtnToastSuccessMsg: TButton
              TabOrder = 7
              Left = 274
              Top = 108
              Width = 250
              Height = 26
              Caption = 'Success(msg)'
              Tag = 217
            end
            object BtnToastSuccessTitle: TButton
              TabOrder = 8
              Left = 532
              Top = 108
              Width = 250
              Height = 26
              Caption = 'Success(title,msg)'
              Tag = 218
            end
            object BtnToastWarningMsg: TButton
              TabOrder = 9
              Left = 16
              Top = 140
              Width = 250
              Height = 26
              Caption = 'Warning(msg)'
              Tag = 219
            end
            object BtnToastWarningTitle: TButton
              TabOrder = 10
              Left = 274
              Top = 140
              Width = 250
              Height = 26
              Caption = 'Warning(title,msg)'
              Tag = 220
            end
            object BtnToastErrorMsg: TButton
              TabOrder = 11
              Left = 532
              Top = 140
              Width = 250
              Height = 26
              Caption = 'Error(msg)'
              Tag = 221
            end
            object BtnToastErrorTitle: TButton
              TabOrder = 12
              Left = 16
              Top = 172
              Width = 250
              Height = 26
              Caption = 'Error(title,msg)'
              Tag = 222
            end
            object BtnToastPersistentMsg: TButton
              TabOrder = 13
              Left = 274
              Top = 172
              Width = 250
              Height = 26
              Caption = 'Persistent(msg)'
              Tag = 223
            end
            object BtnToastPersistentTitle: TButton
              TabOrder = 14
              Left = 532
              Top = 172
              Width = 250
              Height = 26
              Caption = 'Persistent(title,msg)'
              Tag = 224
            end
            object LblToastSecCtl: TLabel
              Left = 16
              Top = 208
              Width = 520
              Height = 22
              AutoSize = False
              Caption = ''
            end
            object BtnToastCloseLast: TButton
              TabOrder = 15
              Left = 16
              Top = 238
              Width = 250
              Height = 26
              Caption = 'Close(lastId)'
              Tag = 225
            end
            object BtnToastCloseAll: TButton
              TabOrder = 16
              Left = 274
              Top = 238
              Width = 250
              Height = 26
              Caption = 'CloseAll'
              Tag = 226
            end
            object BtnToastIsActive: TButton
              TabOrder = 17
              Left = 532
              Top = 238
              Width = 250
              Height = 26
              Caption = 'IsActive(lastId)'
              Tag = 227
            end
            object BtnToastBounds: TButton
              TabOrder = 18
              Left = 16
              Top = 270
              Width = 250
              Height = 26
              Caption = 'ToastBounds(lastId)'
              Tag = 228
            end
            object BtnToastCount: TButton
              TabOrder = 19
              Left = 274
              Top = 270
              Width = 250
              Height = 26
              Caption = 'Count'
              Tag = 229
            end
            object BtnToastAltShow: TButton
              TabOrder = 20
              Left = 532
              Top = 270
              Width = 250
              Height = 26
              Caption = 'ToastAlt.ShowEx'
              Tag = 230
            end
            object LblToastSecPresets: TLabel
              Left = 16
              Top = 306
              Width = 520
              Height = 22
              AutoSize = False
              Caption = ''
            end
            object BtnToastPresetSuccess: TButton
              TabOrder = 21
              Left = 16
              Top = 336
              Width = 250
              Height = 26
              Caption = 'Preset: Success (TopRight)'
              Tag = 231
            end
            object BtnToastPresetError: TButton
              TabOrder = 22
              Left = 274
              Top = 336
              Width = 250
              Height = 26
              Caption = 'Preset: Error (Center)'
              Tag = 232
            end
            object BtnToastPresetCompact: TButton
              TabOrder = 23
              Left = 532
              Top = 336
              Width = 250
              Height = 26
              Caption = 'Preset: Compact (SlideLeft)'
              Tag = 233
            end
            object LblToastEventsHint: TLabel
              Left = 16
              Top = 372
              Width = 770
              Height = 58
              AutoSize = False
              Caption = ''
              WordWrap = True
            end
          end
        end
        object TabToastGlobal: TTabSheet
          Caption = 'Global'
          object ScrollToastGlobal: TScrollBox
            Align = alClient
            Left = 0
            Top = 0
            Width = 836
            Height = 576
            BorderStyle = bsNone
            object LblToastSecGlobalSingleton: TLabel
              Left = 16
              Top = 14
              Width = 520
              Height = 22
              AutoSize = False
              Caption = ''
            end
            object LblGToastNote: TLabel
              Left = 16
              Top = 44
              Width = 770
              Height = 56
              AutoSize = False
              Caption = ''
              WordWrap = True
            end
            object BtnGToastConfig: TButton
              TabOrder = 0
              Left = 16
              Top = 106
              Width = 250
              Height = 26
              Caption = 'Configure global StToast'
              Tag = 260
            end
            object LblToastSecGlobalShow: TLabel
              Left = 16
              Top = 142
              Width = 520
              Height = 22
              AutoSize = False
              Caption = ''
            end
            object BtnGToastShow: TButton
              TabOrder = 1
              Left = 16
              Top = 172
              Width = 250
              Height = 26
              Caption = 'ToastShow'
              Tag = 261
            end
            object BtnGToastShowTitle: TButton
              TabOrder = 2
              Left = 274
              Top = 172
              Width = 250
              Height = 26
              Caption = 'ToastShowTitle'
              Tag = 262
            end
            object BtnGToastInfo: TButton
              TabOrder = 3
              Left = 532
              Top = 172
              Width = 250
              Height = 26
              Caption = 'ToastInfo'
              Tag = 263
            end
            object BtnGToastSuccess: TButton
              TabOrder = 4
              Left = 16
              Top = 204
              Width = 250
              Height = 26
              Caption = 'ToastSuccess'
              Tag = 264
            end
            object BtnGToastWarning: TButton
              TabOrder = 5
              Left = 274
              Top = 204
              Width = 250
              Height = 26
              Caption = 'ToastWarning'
              Tag = 265
            end
            object BtnGToastError: TButton
              TabOrder = 6
              Left = 532
              Top = 204
              Width = 250
              Height = 26
              Caption = 'ToastError'
              Tag = 266
            end
            object BtnGToastInfoTitle: TButton
              TabOrder = 7
              Left = 16
              Top = 236
              Width = 250
              Height = 26
              Caption = 'ToastInfoTitle'
              Tag = 267
            end
            object BtnGToastSuccessTitle: TButton
              TabOrder = 8
              Left = 274
              Top = 236
              Width = 250
              Height = 26
              Caption = 'ToastSuccessTitle'
              Tag = 268
            end
            object BtnGToastWarningTitle: TButton
              TabOrder = 9
              Left = 532
              Top = 236
              Width = 250
              Height = 26
              Caption = 'ToastWarningTitle'
              Tag = 269
            end
            object BtnGToastErrorTitle: TButton
              TabOrder = 10
              Left = 16
              Top = 268
              Width = 250
              Height = 26
              Caption = 'ToastErrorTitle'
              Tag = 270
            end
            object BtnGToastPersistent: TButton
              TabOrder = 11
              Left = 274
              Top = 268
              Width = 250
              Height = 26
              Caption = 'ToastPersistent'
              Tag = 271
            end
            object LblToastSecGlobalCtl: TLabel
              Left = 16
              Top = 304
              Width = 520
              Height = 22
              AutoSize = False
              Caption = ''
            end
            object BtnGToastClose: TButton
              TabOrder = 12
              Left = 16
              Top = 334
              Width = 250
              Height = 26
              Caption = 'ToastClose(lastGlobalId)'
              Tag = 272
            end
            object BtnGToastClear: TButton
              TabOrder = 13
              Left = 274
              Top = 334
              Width = 250
              Height = 26
              Caption = 'ToastClear'
              Tag = 273
            end
          end
        end
      end
    end
  end
  object ToastMain: TStToast
  end
  object ToastAlt: TStToast
  end
  object UiTimer: TTimer
    Interval = 250
  end
end
