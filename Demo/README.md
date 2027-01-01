# StControls 完整示例 Demo

本目录是 `StControls` 组件包的交互式示例工程：一个纯代码构建的 VCL 窗体，覆盖
**`TStDateEdit`、`TStWeekEdit`、`TStTimeEdit`、`TInlineEdit`、`TStToast`** 五个组件的
全部专有 published 属性、public 方法、事件，以及全局单例 `StToast` / `ToastManager`
与全部 `Toast*` 快捷函数。同一份源码不加修改即可在 **Delphi 7、Delphi 2007、
Delphi 10.3 Rio、Delphi 13** 下编译。

![Demo 界面](../docs/demo.png)

## 1. 文件说明

| 文件 | 说明 |
|---|---|
| `StControlsDemo.dpr` | 工程入口。支持命令行 `--selftest [报告文件]` 运行自检 |
| `StControlsDemoMain.pas` | 主窗体 `TStControlsDemoForm`（无 DFM，全部控件在 `BuildUI` 中创建）、5 个页签与自检实现 |
| `StControlsDemoText.pas` | 界面字符串表。源码纯 ASCII：Unicode 版用 `#$XXXX` 码点，Ansi 版用 GBK 字节，集中管理所有中文界面文案 |
| `StControlsDemo.manifest` / `.rc` / `.res` | 应用清单资源（启用 comctl32 v6 视觉样式）。`StControlsDemo.res` 已随仓库提供，`build.bat` 在缺失时会尝试用 `brcc32` 重新生成 |
| `build.bat` | 一键编译脚本：自动查找 `dcc32.exe`，编译后自动运行自检并打印 `RESULT` 行 |
| `README.md` | 本文件 |

## 2. 编译与运行

### 2.1 使用 build.bat（推荐）

```bat
cd Demo
build.bat
```

- 依次查找 `C:\`、`D:\` 下的 **Delphi 13**（`Embarcadero\Studio\37.0`）→ **Delphi 7**
  （`Borland\Delphi7`）→ `PATH` 中的 `dcc32`。
- 需要指定某个编译器时，先设置环境变量：

```bat
set ST_DCC32=D:\Program Files (x86)\Embarcadero\Studio\37.0\bin\dcc32.exe
set ST_DCC32=D:\Program Files (x86)\Borland\Delphi7\Bin\DCC32.EXE
build.bat
```

- 脚本会执行 `dcc32 -B -Q -U".." StControlsDemo.dpr`，成功后再运行
  `StControlsDemo.exe --selftest selftest.log` 并显示 `RESULT: ...` 行。

### 2.2 手动编译

```bat
cd Demo
dcc32 -B -Q -U".." StControlsDemo.dpr
```

也可在 IDE 中直接打开 `StControlsDemo.dpr`（或新建工程后添加这三个 `.pas`），
把工程搜索路径 `..`（仓库根目录）加入 `Search path` 后编译。

> `-U".."` 让编译器找到仓库根目录下的组件单元（`StDateEdit.pas`、`StToastManager.pas` 等）。
> 不需要先安装设计期包即可编译运行 Demo；若已安装包，同样可直接编译。

### 2.3 运行

- **交互方式**：双击 `StControlsDemo.exe`，切换上方 5 个页签操作。
- **自检方式**：

```bat
StControlsDemo.exe --selftest selftest.log
```

自检不显示窗口，逐项断言全部组件的属性读写、方法行为、事件与全局函数，
并在报告首行输出：

```text
RESULT: True  checks=210 failures=0
```

进程退出码：全部通过 `0`，有失败或异常 `1`。未指定报告文件名时写到可执行文件旁的
`StControlsDemo.selftest.log`。

> 本仓库在 **Delphi 7（15.0）** 与 **Delphi 13（37.0）** 下均实测编译通过，
> 自检结果均为 `RESULT: True  checks=210 failures=0`。
> Delphi 2007 / Delphi 10.3 与 D13 共用同一 Unicode 分支，源码与工程结构已适配，但本机未安装这两个版本，未实际编译。

## 3. 界面布局

- **顶部标题栏**：工程名与覆盖范围说明。
- **左侧预览区**：当前组件的实际控件、用法提示、白底“**组件状态（实时）**”面板
  （由 250 ms 定时器刷新，显示所有只读状态属性，如 `DisplayText`、`Value`、
  `CaretSlot`、`Editing`、`SelStart/SelLength`、`IsActive`、`Count` 等）和说明文字。
- **右侧操作区**：按“属性演示 / 右键菜单集合与内置右键菜单 / 方法演示 / `Test*` 辅助方法”
  分组排列复选框、下拉框、输入框与按钮；每项操作立即生效，并写入底部事件日志。
- **底部事件日志**：带时间戳记录每次按钮调用、属性修改和组件触发的事件
  （`OnChange`、`OnSegmentMenuPopup`、`OnCommit`、`OnMenuItemClick`、
  `OnToastShow/OnToastClick/OnToastClose` 以及六个通用事件）。

> 组件从 `TCustomControl` 继承的常规 VCL 属性（`Font`、`Align`、`Anchors`、
> `AutoSize`、`Cursor`、`Enabled`、`ParentColor`、`ParentFont`、`PopupMenu`、
> `Visible`、`TabOrder`、`TabStop`）按 VCL 常规方式在设计期或代码中设置即可，
> Demo 不逐一为它们设置按钮；其中 `Font` 在 Toast 页有“Font 循环切换”按钮单独演示，
> 六个通用事件 `OnClick / OnDblClick / OnEnter / OnExit / OnMouseEnter / OnMouseLeave`
> 在四个可视控件上均已绑定并写入日志（`OnMouseEnter / OnMouseLeave` 仅 D2007 及以上版本存在，
> 通过 `{$IF RTLVersion >= 18.0}` 条件编译）。

## 4. 各组件覆盖清单

### 4.1 日期 `TStDateEdit`（页签“1. 日期 TStDateEdit”）

| 类别 | Demo 中的位置与操作 |
|---|---|
| 属性 `Value` | `Value` 编辑框 + `SetValue(编辑框)` 按钮；按钮组：`SetValue 闰年 2024-02-29`、`SetValue 非法 2023-02-29`、`SetValue 8 位数字`（`20240131`） |
| 属性 `ReadOnly` / `ShowClear` / `ShowClearAll` | 三个复选框，切换即时生效；状态面板同步显示 `ReadOnly` |
| 属性 `YearMenuItems` / `MonthMenuItems` / `DayMenuItems` | `YearMenuItems 自定义/清空`、`MonthMenuItems 自定义/清空`、`DayMenuItems 自定义/清空` 按钮：写入自定义列表（年份 2024–2027、月份 1/6/12、日 1/15/28/31）并记录条目数；再点一次清空回退内置列表 |
| 属性 `OnChange` | 任何设值/键盘/菜单操作触发，日志记录 `Value` 与 `DisplayText` |
| 属性 `OnSegmentMenuPopup` | 在控件上右键，日志记录弹出菜单条目数与弹出坐标 `(X, Y)` |
| 通用事件 | 点击/双击/进入/离开/鼠标进入/离开均写日志 |
| 方法 `SetValue` / `Clear` / `SetToday` | 对应按钮 `SetValue(编辑框)`、`Clear`、`SetToday` |
| 方法 `StepSegment(Delta)` | `StepSegment(+1)` / `StepSegment(-1)` 按钮，对当前分段加减并处理进位 |
| 方法 `DayMenuCount` | `DayMenuCount` 按钮，日志记录当月天数（闰年 2 月 29、平年 28） |
| 属性 `AsDate` | 状态面板显示 `AsDate`；按钮 `AsDate := 2024-03-15`（`EncodeDate`）与 `AsDate := 0`（清空） |
| 只读状态属性 | 状态面板实时显示 `DisplayText`、`Value`、`AsDate`、`Year`、`Month`、`Day`、`IsEmpty`、`IsComplete`、`CaretSlot`、`Editing`、`SelStart / SelLength`、`ReadOnly` |
| `Test*` 辅助方法 | `运行全部 Test*`：`TestActivate`、`TestKey`、`TestVirtualKey`、`TestPreset`、`TestSetCaret`、`TestSelectChar`、`TestHintAt`、`TestSegmentAt`、`TestSlotFromPoint`、`TestRealKey`、`TestMouseClick`、`TestPaintTo`、`TestLeave`、`TestRevert` |

> 初始值 `2026-12-28`；支持 `'2026-12-28'`、`'2024/03/15'`、`'20240131'` 等输入格式，
> 非法日期（如 `2023-02-29`）自动清空为 `0000-00-00`。

### 4.2 星期 `TStWeekEdit`（页签“2. 星期 TStWeekEdit”）

| 类别 | Demo 中的位置与操作 |
|---|---|
| 属性 `Value` | `Value` 编辑框 + `SetValue(编辑框)` 按钮；快捷按钮 `SetValue 星期一`、`SetValue 周日`（也支持 `'3'`、`'星期三'` 等写法） |
| 属性 `ReadOnly` / `ShowClear` | 两个复选框，即时生效 |
| 属性 `WeekMenuItems` | `WeekMenuItems 自定义/清空` 按钮：写入 1–5（周一至周五）并记录条目数，再点清空回退内置“星期一至星期日” |
| 属性 `OnChange` / `OnSegmentMenuPopup` / 通用事件 | 日志记录 `DayOfWeek`、`Value`、`DayName`；右键记录菜单条目数与坐标 |
| 方法 `SetValue` / `Clear` | `SetValue(编辑框)`、`Clear` 按钮 |
| 属性 `DayOfWeek` / `DayName` | 状态面板实时显示；按钮 `DayOfWeek := 6`、`DayOfWeek := 0`（0..7，越界自动钳制） |
| 只读状态属性 | 状态面板显示 `DisplayText`、`Value`、`DayOfWeek`、`DayName`、`Editing`、`SelStart`、`SelLength`、`ReadOnly` |
| 单元函数 `DayCharOf` / `ParseWeekDay` | `DayCharOf / ParseWeekDay` 按钮：日志输出 `DayCharOf(0..7)` 与 `ParseWeekDay('3')`、`ParseWeekDay(DayCharOf(3))`、`ParseWeekDay('')`（返回 -1） |
| `Test*` 辅助方法 | `运行全部 Test*`：`TestActivate`、`TestKey`、`TestVirtualKey`、`TestPreset`、`TestHintOf`、`TestSegmentAt`、`TestSlotFromPoint`、`TestMouseClick`、`TestPaintTo`、`TestLeave`、`TestRevert` |

> 初始值为 `3`（星期三）。

### 4.3 时间 `TStTimeEdit`（页签“3. 时间 TStTimeEdit”）

| 类别 | Demo 中的位置与操作 |
|---|---|
| 属性 `Value` | `Value` 编辑框 + `SetValue(编辑框)` 按钮；快捷按钮 `SetValue 08:30:00,250`、`SetValue 235959999` |
| 属性 `ReadOnly` / `ShowClear` / `ShowClearAll` | 三个复选框，即时生效 |
| 属性 `HourMenuItems` / `MinuteMenuItems` / `SecondMenuItems` / `MillisecondMenuItems` | 四个 `…MenuItems 自定义/清空` 按钮：分别写入 9/12/18 时、0/15/30/45 分、0/30 秒、0/250/500/750 毫秒并记录条目数，再点清空 |
| 属性 `OnChange` / `OnSegmentMenuPopup` / 通用事件 | 日志记录 `Value`、`DisplayText`、菜单条目数与坐标 |
| 方法 `SetValue` / `Clear` / `SetTime` / `SetNow` | `SetValue(编辑框)`、`Clear`、`SetTime(8, 30, 15, 500)`、`SetNow` 按钮 |
| 方法 `StepSegment(Delta)` | `StepSegment(+1)` / `StepSegment(-1)` 按钮（带进位/借位与回绕） |
| 属性 `AsMilliseconds` / `AsTime` | 状态面板显示；按钮 `AsMilliseconds := 3723004`、`AsTime := 0.5`、`AsTime := 0` |
| 只读状态属性 | 状态面板显示 `DisplayText`、`Value`、`Hour / Minute / Second / Millisecond`、`AsMilliseconds`、`AsTime`（8 位小数）、`CaretSlot`、`Editing`、`SelStart / SelLength`、`ReadOnly` |
| `Test*` 辅助方法 | `运行全部 Test*`：`TestActivate`、`TestKey`、`TestSetCaret`、`TestSelectChar`、`TestVirtualKey`、`TestPreset`、`TestHintAt`、`TestSegmentAt`、`TestCharFromPoint`、`TestCharIndexFromPoint`、`TestRealKey`、`TestMouseClick`、`TestPaintTo`、`TestLeave`、`TestRevert` |

> 初始值 `22:30:00,000`。

### 4.4 行内编辑 `TInlineEdit`（页签“4. 行内编辑 TInlineEdit”）

| 类别 | Demo 中的位置与操作 |
|---|---|
| 属性 `Text` | 预览区单击进入编辑；`Text` 编辑框 + `Text := 编辑框` 按钮赋值 |
| 属性 `Name` 与 `Text` 跟随 | 按钮 `Text := Name（恢复跟随）` 与 `切换 Name（观察 Text 跟随）`：不修改 `Text` 时改 `Name`，`Text` 自动跟随；一旦手动设置 `Text` 则不再跟随，直到重新 `Text := Name` |
| 属性 `ReadOnly` | 复选框；勾选后 `BeginEdit` 与单击都不会进入编辑态 |
| 属性 `Alignment` | 下拉框 `taLeftJustify` / `taCenter` / `taRightJustify`，即时生效 |
| 属性 `EditColor` / `EditBorderColor` | `EditColor 循环切换`、`EditBorderColor 循环切换` 按钮在调色板中轮换；状态面板显示十六进制颜色值 |
| 属性 `OnChange` / `OnCommit` | 文本变化记录 `OnChange`；提交时 `OnCommit(Sender, NewText)` 记录新文本 |
| 属性 `ShowContextMenu` | 复选框；勾选/取消控制内置右键菜单的启用（取消后标签态右键无菜单） |
| 内置右键菜单 | 在控件上直接右键（标签态或编辑态）弹出内置菜单：撤销/剪切/复制/粘贴/删除/全选、分隔线、插入日期/插入时间/插入日期时间、常用目录子菜单、分隔线、清空；菜单项按状态自动启用/禁用 |
| 属性 `MenuItems` / `DirectoryItems` / `InsertDateFormat` / `InsertTimeFormat` | 通过“Toggle Custom Item”按钮在 `MenuItems` 首位插入/移除一个自定义项（`mcCustom`，`InsertText` 为当前时间戳）；`DirectoryItems` 默认 8 项常用目录在“常用目录”子菜单中展示；示例使用默认格式与默认目录 |
| 属性 `OnMenuItemClick` | 点击任意内置菜单项时日志记录 `Index`、`Command`、`Caption`、`Editing`（`Handled := False`，仍执行内置命令） |
| 通用事件 | 六个通用事件写日志 |
| 方法 `BeginEdit` / `CancelEdit` / `CommitText` | 对应按钮 `BeginEdit`、`CancelEdit`、`CommitText(编辑框)` |
| 方法 `InsertDate` / `InsertTime` / `SelectAll` / `CopyToClipboard` / `Clear` | 右侧“右键菜单/便捷方法”区按钮：`InsertDate`、`InsertTime`、`SelectAll`、`CopyToClipboard`、`Clear`、`PopupContextMenu`（按当前 `MenuItems` 构建并弹出菜单）、`Toggle Custom Item` |
| 属性 `Editing` / `EditingText` / `IsEmpty` | 状态面板实时显示 |
| `Test*` 辅助方法 | `TestMouseClick(20, 10)`、`TestPaintTo(Bitmap)`、`TestRightClick(20, 10)` 三个按钮 |

> 初始 `Name = InlineEditDemo`，`Text` 默认跟随 `Name`；默认菜单为 13 项，其中 `ExecuteMenuItem(7)` 对应“插入日期”。

### 4.5 Toast `TStToast`（页签“5. Toast TStToast”）

Toast 页右侧再分三个子页签：**组件属性**、**组件方法**、**全局函数**。

#### 组件属性（`TStToast` 全部 36 个 published 属性）

| 分组 | 属性 |
|---|---|
| 基本与行为 | `Kind`（下拉：`tkNone/tkInfo/tkSuccess/tkWarning/tkError`）、`Duration`、`FadeDuration`、`Animation`（`taNone/taFade/taSlideUp/taSlideDown/taSlideLeft/taSlideRight`）、`MaxCount`、`AllowDuplicate`、`SoundEnabled`、`Paused`、`PauseOnHover`、`ClickToClose`、`StayOnTop` |
| 定位与尺寸 | `Position`（九种定位全部列出）、`CustomX`、`CustomY`、`Margin`、`Spacing`、`Width`、`MinWidth`、`MinHeight`、`Opacity`（0–255）、`BorderRadius` |
| 内容与外观 | `ShowIcon`、`ShowProgress`、`ShowCloseButton`、`ShowCloseHint`、`UseCustomBackground`、`CloseHintText`（编辑框 + `应用`）、`ProgressColor`、`TextColor`、`InfoColor`、`SuccessColor`、`WarningColor`、`ErrorColor`、`BackgroundColor`（各有“循环切换”按钮）、`Font`（`Font 循环切换`） |

- 整数属性编辑框支持 **Enter 或 Tab** 应用：超出范围时按组件规则自动钳制（如 `Opacity` 限制 0–255、
  `Width` 限制 160–1200 等），非法文本自动还原并在日志中提示。
- `恢复全部默认属性` 按钮把所有属性恢复为组件文档默认值并刷新全部输入控件。
- 事件：`OnToastShow`、`OnToastClick`（记录 `Button` 是 `mbLeft`/`mbRight`）、`OnToastClose`
  均在“组件方法”页绑定并写入日志；`Paused` 属性切换后状态面板即时刷新。

#### 组件方法（`TStToast` 全部 public 方法与属性）

| 分组 | 按钮 |
|---|---|
| 显示方法（返回值 ID） | `Show(SMsgSaved)`、`ShowEx(SMsgSaved, tkSuccess, 2500)`、`ShowWithTitle(title, msg)`、`ShowAt(msg, Point(80, 80))`、`ShowAt(title, msg, Point(80, 160))`、`Info(SMsgInfo)`、`Info(title, msg)`、`Success(SMsgSaved)`、`Success(title, msg)`、`Warning(SMsgWarning)`（正文含 `\|` 换行）、`Warning(title, msg)`、`Error(SMsgError)`、`Error(title, msg)`、`Persistent(SMsgPersistent)`、`Persistent(title, msg)` |
| 控制与查询 | `Close(lastId)`、`CloseAll`、`IsActive(lastId)`、`ToastBounds(lastId)`、`Count` |
| 属性 `Count` | 状态面板实时显示，同时在 `OnToastShow` / `OnToastClose` 日志中体现 |

- 每次显示都会记录返回的 ID 到 `Last ID`，状态面板显示 `Count`、`Last ID`、`IsActive`、
  `Bounds`（`ToastBounds` 返回的 `Left, Top, Right, Bottom`）。

#### 全局函数与单例（`StToastManager` 单元）

| 分组 | 按钮 |
|---|---|
| 全局单例 | `配置全局单例 StToast`：设置 `StToast` 的定位 / 时长 / 图标 / 进度条 / 关闭按钮 / 悬停暂停，并校验 `ToastManager` 与 `StToast` 为同一实例 |
| 全局显示函数 | `ToastShow`、`ToastShowTitle`、`ToastInfo`、`ToastSuccess`、`ToastWarning`、`ToastError`、`ToastInfoTitle`、`ToastSuccessTitle`、`ToastWarningTitle`、`ToastErrorTitle`、`ToastPersistent` |
| 全局控制函数 | `ToastClose(lastGlobalId)`、`ToastClear` |
| 状态面板 | 显示 `GlobalID`、`GlobalActive`（`StToast.IsActive`）、`StToast = ToastManager` |

## 5. 自检（`--selftest`）覆盖内容

自检在窗口不显示的情况下依次验证并输出 PASS/FAIL 明细，共 210 项断言：

| 区段 | 断言要点 |
|---|---|
| `TStDateEdit` | 合法/闰年/非法日期、8 位与斜杠格式、`AsDate` 读写、`Clear`、`SetToday`、`StepSegment` 进位/借位、`DayMenuCount`、三个 `MenuItems` 集合的 `Add / Count / Clear`、全部 `Test*` 方法（含 `TestRevert` 还原） |
| `TStWeekEdit` | `DayOfWeek` 越界钳制、`'星期三'`/`'周日'` 名称解析、`DayCharOf`/`ParseWeekDay`、`WeekMenuItems`、全部 `Test*` |
| `TStTimeEdit` | 各种时间格式、`SetTime` 高低钳制、非法值归零、`AsMilliseconds`/`AsTime` 读写与回绕、`SetNow`、`StepSegment` 回绕、四个 `MenuItems`、全部 `Test*` |
| `TInlineEdit` | `Name` 跟随与脱离跟随、`ReadOnly` 禁止编辑、`Alignment`、颜色属性、`CommitText`、`BeginEdit`/`CancelEdit`、`TestMouseClick`/`TestPaintTo`/`TestRightClick`；内置右键菜单：默认 13 项预设与分隔线/常用目录位置、`DirectoryItems` 默认非空、`BuildContextMenu` 条目数、`ShowContextMenu` 开关、`SelectAll`、`InsertText`/`InsertDate`/`InsertTime`/`InsertDateTime`、`CopyToClipboard`、`Clear`（标签态/编辑态）、`ExecuteMenuItem`、`MenuItems.Insert` 自定义项、`ResetMenuItems`/`ResetDirectoryItems` |
| `TStToast` 属性 | 36 个 published 属性逐一写入并读回校验（含默认值） |
| `TStToast` 方法 | 全部 15 种显示重载返回有效 ID 且 `IsActive`、`ToastBounds`、非法 ID 的 `IsActive`/`ToastBounds`、`Count` 上限、`CloseAll`、`Close`、`AllowDuplicate` 去重、`MaxCount` 淘汰、`Paused` 行为 |
| 全局 `StToast` | `ToastManager = StToast`、全部 `Toast*` 显示/标题/持久/关闭/清空函数 |

## 6. 多版本与编码说明

- 主窗体不使用 DFM，`inherited CreateNew(AOwner)` 后由代码创建全部控件，避免资源文件缺失问题；
  依赖单元按 `{$IF RTLVersion >= 23.0}` 在 `Winapi.* / System.* / Vcl.*` 与旧命名空间之间切换。
- 所有中文界面字符串集中在 `StControlsDemoText.pas`，`StControlsDemoMain.pas` 与 `.dpr` 为纯 ASCII；
  Unicode 编译分支使用码点字面量，Delphi 7 / 2007 分支使用 GBK 字节字面量。
- D7 的开放数组构造器不支持 `@方法名`，Demo 中按钮网格直接传方法名（如
  `[DateSetTodayClick, DateClearClick]`），D7 与 D13 均能通过。
- `OnMouseEnter` / `OnMouseLeave` 自 Delphi 2007（`RTLVersion >= 18.0`）起才存在，相关声明、
  实现与绑定均用条件编译包裹。
