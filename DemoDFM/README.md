# StControls 设计期 DFM 示例 Demo

本目录是 `StControls` 组件包的另一套完整示例工程，与纯代码构建的 [`../Demo/`](../Demo/README.md) 互补：
**所有控件与组件全部在 `.dfm` 设计期声明**（等价于在 Delphi IDE 里从组件面板拖到窗体上、再摆好位置），
**运行期不创建任何组件**；所有属性都在代码（`FormCreate` 与各事件处理器）中赋值或修改。
覆盖 **`TStDateEdit`、`TStWeekEdit`、`TStTimeEdit`、`TInlineEdit`、`TStToast`** 五个组件的
全部专有 published 属性、public 方法、事件，以及全局单例 `StToast` / `ToastManager` 与全部 `Toast*` 快捷函数。
同一份源码与同一份 DFM 不加修改即可在 **Delphi 7、Delphi 2007、Delphi 10.3 Rio、Delphi 13** 下编译。

![DFM Demo 界面](../docs/demo_dfm.png)

## 1. 文件说明

| 文件 | 说明 |
|---|---|
| `StControlsDemoDFM.dpr` | 工程入口。`Application.CreateForm(TStControlsDemoDFMForm, StControlsDemoDFMForm)` 由 DFM 流加载窗体（`StControlsDemoDFMForm` 是 `StControlsDemoDFMMain.pas` 接口段声明的全局窗体变量）；支持 `--selftest [报告文件]` |
| `StControlsDemoDFMMain.dfm` | **设计期窗体（纯 ASCII）**：窗体上全部 317 个对象——5 个组件的 10 个实例（含只读第二实例）、149 个 `TButton`、85 个 `TLabel`、21 个 `TCheckBox`、17 个 `TEdit`、7 个 `TScrollBox`、4 个 `TComboBox`、12 个 `TPanel`、8 个 `TTabSheet`、2 个 `TPageControl`、2 个 `TStToast`、1 个 `TMemo`、1 个 `TTimer` 及根窗体 |
| `StControlsDemoDFMMain.pas` | 主窗体 `TStControlsDemoDFMForm`（字段全部对应 DFM 对象，接口段含全局窗体变量 `var StControlsDemoDFMForm: TStControlsDemoDFMForm;`）。只写逻辑与属性赋值，**不含任何组件 `Create`**（只有 `TestPaintTo` 用的临时 `TBitmap` 与自检报告 `TStringList`） |
| `StControlsDemoDFMText.pas` | 界面字符串表。源码纯 ASCII：Unicode 版用 `#$XXXX` 码点，Ansi 版用 GBK 字节；DFM 里只放英文占位，中文标题在 `ApplyLocalization` 中统一赋值，因此 DFM 本身保持纯 ASCII、可跨代码页使用 |
| `StControlsDemoDFM.manifest` / `.rc` / `.res` | 应用清单资源（启用 comctl32 v6 视觉样式）。`.res` 已随仓库提供，`build.bat` 在缺失时会尝试用 `brcc32` 重新生成 |
| `build.bat` | 一键编译脚本：自动查找 `dcc32.exe`，编译后自动运行自检并打印 `RESULT` 行 |
| `README.md` | 本文件 |

## 2. 设计期 / 运行期分工

### 2.1 设计期（DFM）

- 窗体 `StControlsDemoDFMForm` 继承自 `TForm`，所有子对象都写在 `.dfm` 中：面板、页签、滚动区、
  标签、按钮、复选框、编辑框、下拉框、日志 `TMemo`、刷新定时器 `UiTimer`，
  以及非可视组件 `ToastMain`、`ToastAlt`（`TStToast`）。
- 每个交互控件在 DFM 中带唯一 `Tag`（共 191 个，不重复），代码按 `Tag` 分发到同一组事件处理器
  （见 2.3）。`Tag` 只是整数，不依赖任何自定义组件属性，D7–D13 完全一致。
- 两个只读的第二实例 `StDateSecond` / `StWeekSecond` / `StTimeSecond` / `InlineSecond`
  用来演示“同一窗体放多个同类组件、各自独立配置”（属性同样在代码中设置）。
- DFM 只使用 Delphi 7 与 Delphi 13 共有的属性与取值：不写 `ParentBackground`、不写依赖 Unicode 的
  字符串；`TabOrder` 由生成器在每个父容器内按控件声明顺序递增写入；`MemoLog.WordWrap = False`
  （D7 的 `TMemo` 默认 `True`）；`Items.Strings` 用 `(...)` 逐行写法；`TComboBox.Style = csDropDownList`。
- DFM 中只保留英文占位标题（`'Date'`、`'Props'` 等），中文标题与提示全部由 `ApplyLocalization`
  从 `StControlsDemoDFMText` 赋给对应控件的 `Caption`。

### 2.2 运行期（不创建组件，只赋属性）

`FormCreate` 的执行顺序：

| 步骤 | 作用 |
|---|---|
| `ApplyLocalization` | 把窗体标题、5 个主页签、3 个 Toast 子页签、所有分组/提示/注释标签的 `Caption` 设为字符串表里的中文文案 |
| `ApplyStyles` | 统一字体与配色：标题栏 `RGB(31,78,121)` 白字、`Lbl*` 透明、分组标题粗体 10 号、状态面板 `Consolas`、日志 `Consolas`、各卡片 `ParentBackground := False` + 背景色、`BtnLogClear.Anchors := [akTop, akRight]`、`MemoLog.ScrollBars := ssBoth` 等 |
| `SetInitialValues` | 五个组件的初始属性：`StDateMain.Value := '2026-12-28'`、`StWeekMain.Value := '3'`、`StTimeMain.Value := '22:30:00,000'`、`InlineEditDemo` 的对齐/配色/`ReadOnly`/`ShowContextMenu`、`ToastMain` 全部 36 个 published 属性显式赋值、`ToastAlt` 另一套配置（`tkSuccess` / `taSlideRight` / `tpTopLeft` / 字体 `Tahoma 10 粗体` 等）、各 `TCheckBox`/`TComboBox`/`TEdit` 的初始值 |
| `BindEvents` | 绑定组件事件：`StDateMain.OnChange / OnSegmentMenuPopup`、`StWeekMain.*`、`StTimeMain.*`、`InlineEditDemo.OnChange / OnCommit / OnMenuItemClick`、`ToastMain` / `ToastAlt` 的 `OnToastShow / OnToastClick / OnToastClose`、`UiTimer.OnTimer`（并 `UiTimer.Enabled := not FSilentMode`）、八个可视控件的 `OnClick / OnDblClick / OnEnter / OnExit` 及 D2007+ 的 `OnMouseEnter / OnMouseLeave` |
| `WireComponentEvents` | 遍历 `Components[]`，按控件类型与 `Tag` 统一挂接事件：`TButton.OnClick := CmdClick`、`TCheckBox.OnClick := OptClick`、`TComboBox.OnChange := CboChange`、整数编辑框（`Tag` 510–521）`OnExit := ToastIntEditExit`、`OnKeyPress := ToastIntEditKeyPress` |
| `SyncToastControls` | 把 `ToastMain` 的当前属性值回填到属性页的下拉框、整数框与复选框；开头用 `FLoading` 静默保护，避免回填触发 `OnChange`/`OnExit` |
| `UpdateAllStatus` | 刷新五个“组件状态（实时）”面板（`Timer` 每 250 ms 再刷新一次；`--selftest` 时定时器关闭） |

> 运行期代码中没有任何 `TButton.Create` / `TPanel.Create` / `TStToast.Create` 之类的组件创建语句，
> 也不动态生成界面；所有字段在 `FormCreate` 时都已经由 DFM 流加载完毕。

### 2.3 事件分发（Tag 驱动）

- `CmdClick`：`T := (Sender as TControl).Tag; case T of ...` 覆盖 100（清日志）、110–139（日期）、
  140–159（星期）、160–190（时间）、191–201 与 274–282（行内编辑，后者为内置右键菜单/便捷方法）、210–233（Toast 组件方法/预设/第二实例）、
  240–249（关闭提示文字、配色循环、字体循环、恢复默认）、260–273（全局 `Toast*`）。
- `OptClick`：`Tag` 301–303 / 311–312 / 321–323 / 331–332 / 341–351 对应各复选框（332 为 `ShowContextMenu`），直接写入组件属性并写日志。
- `CboChange`：`Tag` 401（`TInlineEdit.Alignment`）、402（`TStToast.Kind`）、403（`Animation`）、404（`Position`）。
- 整数属性编辑框：`Tag` 510–521，`OnExit`（以及 Enter 键）解析并应用；越界按组件文档范围钳制，
  非法文本还原原值并写日志（`ToastMain.<属性>: invalid integer, value restored` / `clamped from N`）。
- 组件事件回调（`DateChange`、`WeekChange`、`TimeChange`、`InlineChange`、`InlineCommit`、
  `InlineMenuItemClick`、`*MenuPopup`、`ToastShowEvent`、`ToastClickEvent`、`ToastCloseEvent`）统一写入
  底部日志并调用 `UpdateAllStatus`；`UiTimerTick` 在非静默模式下刷新状态面板。

### 2.4 一个 DFM 特有的注意点：重命名组件会解除字段绑定

`TComponent.SetName` 内部会调用 `SetReference(False/True)`：按**旧名字**在 Owner 的 published 字段里
找到对应的 DFM 字段并置 `nil`，再按**新名字**回填；如果新名字在窗体上没有同名字段，字段就保持 `nil`。
这是 VCL 的标准行为（纯代码 Demo 里组件不在 published 字段上，所以不会遇到）。

`Toggle Name` 按钮（`BtnInlineToggleName`）因此按下面的方式处理，既演示 `Text` 跟随 `Name`，又不丢字段：

```pascal
IE := InlineEditDemo;          // 先保存实例
IE.OnChange := nil;            // 字段暂时为空期间屏蔽 OnChange
try
  if IE.Name = 'InlineEditDemo' then IE.Name := 'InlineEditRenamed'
  else IE.Name := 'InlineEditDemo';
finally
  InlineEditDemo := IE;        // 把同一个实例绑定回窗体字段
  IE.OnChange := InlineChange;
end;
```

`InlineChange` 也用 `Sender as TInlineEdit` 读取名称与文本，而不是依赖字段。
自检段同理：整个 `TInlineEdit` 测试通过局部变量 `IE` 操作，最后把名字恢复为 `InlineEditDemo`
并重新绑定字段；其余字段（`StDateMain`、`ToastMain` 等）从未改名，始终有效。

## 3. 编译与运行

### 3.1 使用 build.bat（推荐）

```bat
cd DemoDFM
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

- 脚本执行 `dcc32 -B -Q -U".." StControlsDemoDFM.dpr`，成功后再运行
  `StControlsDemoDFM.exe --selftest selftest.log` 并显示 `RESULT: ...` 行。

### 3.2 手动编译

```bat
cd DemoDFM
dcc32 -B -Q -U".." StControlsDemoDFM.dpr
```

也可在 IDE 中打开 `StControlsDemoDFM.dpr`，把工程搜索路径 `..`（仓库根目录）加入 `Search path` 后编译。
`-U".."` 让编译器找到仓库根目录下的组件单元；不需要先安装设计期包即可编译运行 Demo。
若用 IDE 的窗体设计器打开 `StControlsDemoDFMMain.dfm` 查看，请先安装设计期包（见根 `README.md`），
这样五个组件才能在窗体上正常绘制与选中。

### 3.3 在 Delphi 7 IDE 中打开工程（已实测）

用 Delphi 7 IDE 打开 `StControlsDemoDFM.dpr` 时，窗体设计器应直接显示 `StControlsDemoDFMForm`
（标题 `StControls DFM Demo`），不出现任何错误对话框。下面三点是让 D7 IDE 正常加载本窗体所必需的，
修改工程时请保留：

1. **窗体变量必须声明在接口段**：`StControlsDemoDFMMain.pas` 的 `TStControlsDemoDFMForm` 类声明后、
   `implementation` 之前必须有
   `var StControlsDemoDFMForm: TStControlsDemoDFMForm;`。IDE 通过该变量把 `.dfm` 与窗体类关联；
   同时**单元名不能与该变量同名**（Delphi 7 编译器会报 `Identifier redeclared`），所以单元命名为
   `StControlsDemoDFMMain` 而不是 `StControlsDemoDFMForm`。若删掉这个变量，IDE 即使不报错也无法
   打开窗体设计器。
2. **DPR 中的 `Application.Title` 必须是字符串字面量**：`StControlsDemoDFM.dpr` 写作
   `Application.Title := 'StControls DFM Demo';`。若改成常量或表达式（例如
   `Application.Title := SDemoAppTitleDFM;` 或 `ParamStr(0)`），Delphi 7 IDE 打开工程时会报
   `Error creating form: Error reading file.` 并无法加载窗体（用 `dcc32` 编译运行不受影响，但 IDE 必须用字面量）。
   中文标题在 `FormCreate` 中另外执行 `Application.Title := SDemoAppTitleDFM;` 设置。
3. **清单资源标识名**：`StControlsDemoDFM.manifest` 的 `assemblyIdentity` 为
   `name="StControls.Demo.Dfm"`。若写成 `name="StControls.DemoDFM"`，Delphi 7 IDE 读取 `.res` 时会报
   `Invalid resource file: Error reading file`。修改清单后需用 `brcc32 StControlsDemoDFM.rc` 重新生成
   `StControlsDemoDFM.res`（D7 的 brcc32 生成，文件名大小写以 `StControlsDemoDFM.res` 为准）。

### 3.4 运行与自检

- **交互方式**：双击 `StControlsDemoDFM.exe`，切换上方 5 个页签操作。
- **自检方式**：

```bat
StControlsDemoDFM.exe --selftest selftest.log
```

自检不显示窗口，逐项断言全部组件的属性读写、方法行为、事件与全局函数，并在报告首行输出：

```text
RESULT: True  checks=219 failures=0
```

进程退出码：全部通过 `0`，有失败或异常 `1`。未指定报告文件名时写到可执行文件旁的
`StControlsDemoDFM.selftest.log`。

自检分 9 个区段共 219 项：`DFM components` 10 项、`TStDateEdit` 29 项、`TStWeekEdit` 20 项、
`TStTimeEdit` 27 项、`TInlineEdit` 36 项、`TStToast properties` 38 项、`TStToast methods` 43 项、
`Second TStToast instance (ToastAlt)` 5 项、`Global StToast helpers` 11 项。

> 本仓库在 **Delphi 7（15.0）** 与 **Delphi 13（37.0）** 下均实测编译通过，
> 自检结果均为 `RESULT: True  checks=219 failures=0`。
> D13 编译时会看到 3 条来自组件包原有单元 `StToastCore.pas` 的 `H2443` Hint（未展开内联函数），
> 不是 Demo 的问题也不影响结果；Demo 自身的 `.pas` / `.dfm` 在 D7 下零警告零提示。
> Delphi 2007 / Delphi 10.3 与 D13 共用同一 Unicode 分支，源码与工程结构已适配，但本机未安装这两个版本，未实际编译。

## 4. 界面布局

- **顶部标题栏**：工程名与覆盖范围说明（`PnlHeader`，深蓝底白字）。
- **中部页签** `PageMain`：`1. 日期 TStDateEdit`、`2. 星期 TStWeekEdit`、`3. 时间 TStTimeEdit`、
  `4. 行内编辑 TInlineEdit`、`5. Toast TStToast`。
- **左侧预览区**（`Pnl*Prev`）：当前组件的主实例 + 只读第二实例预览卡片、用法提示、白底
  “**组件状态（实时）**”面板和说明文字；状态面板由 250 ms 的 `UiTimer` 刷新，显示所有只读状态属性。
- **右侧操作区**（`Scroll*`）：按“属性演示 / 右键菜单集合属性 / 方法演示 / `Test*` 辅助方法”
  分组的复选框、下拉框、输入框与按钮，每项操作立即生效并写入底部日志。
- **底部事件日志**（`PnlLog` + `MemoLog` + `BtnLogClear`）：带时间戳记录每次按钮调用、属性修改
  与组件触发的事件；超过 500 行自动裁剪到 400 行。
- **Toast 页**右侧为嵌套页签 `PageToast`：`组件属性` / `组件方法` / `全局函数`。

> 组件从 `TCustomControl` 继承的常规 VCL 属性（`Font`、`Align`、`Anchors`、`AutoSize`、`Cursor`、
> `Enabled`、`ParentColor`、`ParentFont`、`PopupMenu`、`Visible`、`TabOrder`、`TabStop`）在 DFM 里
> 只声明了少量必要的（位置尺寸、字体、页签顺序），其余按 VCL 常规方式在代码中设置；
> 六个通用事件 `OnClick / OnDblClick / OnEnter / OnExit / OnMouseEnter / OnMouseLeave` 在八个可视
> 控件实例上均已绑定并写入日志（`OnMouseEnter / OnMouseLeave` 仅 D2007 及以上版本存在，
> 通过 `{$IF RTLVersion >= 18.0}` 条件编译）。

## 5. 各组件覆盖清单

### 5.1 日期 `TStDateEdit`（页签“1. 日期 TStDateEdit”）

| 类别 | Demo 中的位置与操作 |
|---|---|
| 属性 `Value` | `EdDateValue` 编辑框 + `SetValue` 按钮；按钮 `SetValue 2024-02-29`（闰年）、`SetValue 2023-02-29`（非法→清空）、`SetValue 20240131`（8 位数字） |
| 属性 `ReadOnly` / `ShowClear` / `ShowClearAll` | 复选框 `ChkDateReadOnly`、`ChkDateShowClear`、`ChkDateShowClearAll`，切换即时生效 |
| 属性 `YearMenuItems` / `MonthMenuItems` / `DayMenuItems` | `Toggle YearMenuItems` / `Toggle MonthMenuItems` / `Toggle DayMenuItems`：写入自定义列表（2024–2027、1/6/12、1/15/28/31）并记录条目数；再点清空回退内置列表 |
| 属性 `OnChange` | 记录 `Value`、`DisplayText` |
| 属性 `OnSegmentMenuPopup` | 在控件上右键，日志记录菜单条目数与弹出坐标 `(X, Y)` 及 `Handled` |
| 通用事件 | 点击/双击/进入/离开/鼠标进入/离开均写日志 |
| 方法 `SetValue` / `Clear` / `SetToday` | `SetValue`、`Clear`、`SetToday` 按钮 |
| 方法 `StepSegment(Delta)` | `StepSegment(+1)` / `StepSegment(-1)` 按钮 |
| 方法 `DayMenuCount` | `DayMenuCount` 按钮，日志记录当月天数 |
| 属性 `AsDate` | 状态面板显示；`AsDate := 2024-03-15`、`AsDate := 0` 按钮 |
| 只读状态属性 | 状态面板实时显示 `DisplayText`、`Value`、`AsDate`、`Year`、`Month`、`Day`、`IsEmpty`、`IsComplete`、`CaretSlot`、`Editing`、`SelStart / SelLength`、`ReadOnly` |
| `Test*` 辅助方法 | `Run all Test*` 以及单独按钮 `TestActivate`、`TestSetCaret(0)`、`TestSelectChar(0)`、`TestKey(9)`、`TestVirtualKey(VK_RIGHT)`、`TestPreset(y,2024)`、`TestLeave`、`TestRevert`、`TestHintAt(0)`、`TestSegmentAt(0)`、`TestSlotFromPoint(10,10)`、`TestRealKey(VK_UP,[])`、`TestMouseClick(10,10)`、`TestPaintTo(canvas)` |

> 初始值 `2026-12-28`；只读第二实例 `StDateSecond` 为 `2024-02-29`。

### 5.2 星期 `TStWeekEdit`（页签“2. 星期 TStWeekEdit”）

| 类别 | Demo 中的位置与操作 |
|---|---|
| 属性 `Value` | `EdWeekValue` 编辑框 + `SetValue` 按钮；`SetValue Monday`、`SetValue Sunday` 快捷按钮 |
| 属性 `ReadOnly` / `ShowClear` | `ChkWeekReadOnly`、`ChkWeekShowClear` 复选框 |
| 属性 `WeekMenuItems` | `Toggle WeekMenuItems`：写入 1–5（周一至周五）并记录条目数，再点清空回退内置星期一至星期日 |
| 属性 `OnChange` / `OnSegmentMenuPopup` / 通用事件 | 日志记录 `DayOfWeek`、`Value`、`DayName`；右键记录菜单条目数与坐标 |
| 方法 `SetValue` / `Clear` | `SetValue`、`Clear` 按钮 |
| 属性 `DayOfWeek` / `DayName` | 状态面板显示；`DayOfWeek := 6`、`DayOfWeek := 0` 按钮 |
| 单元函数 `DayCharOf` / `ParseWeekDay` | `DayCharOf / ParseWeekDay` 按钮，日志输出各返回值（`ParseWeekDay('')` 返回 -1） |
| 只读状态属性 | 状态面板显示 `DisplayText`、`Value`、`DayOfWeek`、`DayName`、`Editing`、`SelStart`、`SelLength`、`ReadOnly` |
| `Test*` 辅助方法 | `Run all Test*` 以及 `TestActivate`、`TestKey(6)`、`TestVirtualKey(VK_DOWN)`、`TestPreset(5)`、`TestLeave`、`TestRevert`、`TestMouseClick(10,10)`、`TestPaintTo(canvas)`、`TestHintOf(0)`、`TestSlotFromPoint(10,10)`、`TestSegmentAt(0)` |

> 初始值 `3`（星期三）；只读第二实例 `StWeekSecond` 为 `7`（星期日）。

### 5.3 时间 `TStTimeEdit`（页签“3. 时间 TStTimeEdit”）

| 类别 | Demo 中的位置与操作 |
|---|---|
| 属性 `Value` | `EdTimeValue` 编辑框 + `SetValue` 按钮；`SetValue 08:30:00,250`、`SetValue 235959999` 快捷按钮 |
| 属性 `ReadOnly` / `ShowClear` / `ShowClearAll` | `ChkTimeReadOnly`、`ChkTimeShowClear`、`ChkTimeShowClearAll` 复选框 |
| 属性 `HourMenuItems` / `MinuteMenuItems` / `SecondMenuItems` / `MillisecondMenuItems` | `Toggle HourMenuItems` / `Toggle MinuteMenuItems` / `Toggle SecondMenuItems` / `Toggle MillisecondMenuItems`：分别写入 9/12/18 时、0/15/30/45 分、0/30 秒、0/250/500/750 毫秒，再点清空 |
| 属性 `OnChange` / `OnSegmentMenuPopup` / 通用事件 | 日志记录 `Value`、`DisplayText`、菜单条目数与坐标 |
| 方法 `SetValue` / `Clear` / `SetTime` / `SetNow` | `SetValue`、`Clear`、`SetTime(8,30,15,500)`、`SetNow` 按钮 |
| 方法 `StepSegment(Delta)` | `StepSegment(+1)` / `StepSegment(-1)` 按钮 |
| 属性 `AsMilliseconds` / `AsTime` | 状态面板显示；`AsMilliseconds := 3723004`、`AsTime := 0.5`、`AsTime := 0` 按钮 |
| 只读状态属性 | 状态面板显示 `DisplayText`、`Value`、`Hour / Minute / Second / Millisecond`、`AsMilliseconds`、`AsTime`（8 位小数）、`CaretSlot`、`Editing`、`SelStart / SelLength`、`ReadOnly` |
| `Test*` 辅助方法 | `Run all Test*` 以及 `TestActivate`、`TestSetCaret(0)`、`TestSelectChar(0)`、`TestKey(9)`、`TestVirtualKey(VK_RIGHT)`、`TestPreset(h,7)`、`TestLeave`、`TestRevert`、`TestHintAt(0)`、`TestSegmentAt(0)`、`TestCharFromPoint(10,10)`、`TestCharIndexFromPoint(10)`、`TestRealKey(VK_UP,[])`、`TestMouseClick(10,10)`、`TestPaintTo(canvas)` |

> 初始值 `22:30:00,000`；只读第二实例 `StTimeSecond` 为 `08:30:00,250`。

### 5.4 行内编辑 `TInlineEdit`（页签“4. 行内编辑 TInlineEdit”）

| 类别 | Demo 中的位置与操作 |
|---|---|
| 属性 `Text` | 预览区单击进入编辑；`EdInlineText` 编辑框 + `Text := ...` 按钮赋值 |
| 属性 `Name` 与 `Text` 跟随 | `Text := Name` 恢复跟随、`Toggle Name` 在 `InlineEditDemo` / `InlineEditRenamed` 间切换并观察 `Text` 跟随（处理方式见 2.4） |
| 属性 `ReadOnly` | 复选框 `ChkInlineReadOnly`；勾选后 `BeginEdit` 与单击都不会进入编辑态 |
| 属性 `Alignment` | 下拉框 `CboInlineAlign`：`taLeftJustify` / `taCenter` / `taRightJustify`，即时生效 |
| 属性 `EditColor` / `EditBorderColor` | `Cycle EditColor`、`Cycle EditBorderColor` 在调色板中轮换；状态面板显示十六进制颜色值 |
| 属性 `OnChange` / `OnCommit` | 文本变化记录 `OnChange`（`Name`、`Text`）；提交时 `OnCommit(Sender, NewText)` 记录新文本 |
| 属性 `ShowContextMenu` | 复选框 `ChkInlineShowMenu`；控制内置右键菜单启用（`SetInitialValues` 中设为 `True`），取消后标签态右键不再弹出菜单 |
| 内置右键菜单 | 在控件上直接右键（标签态或编辑态）弹出内置菜单：撤销/剪切/复制/粘贴/删除/全选、分隔线、插入日期/插入时间/插入日期时间、常用目录子菜单、分隔线、清空 |
| 属性 `MenuItems` / `DirectoryItems` | `Toggle Custom Item` 按钮在 `MenuItems` 首位插入/移除自定义项（`mcCustom`，`InsertText` 为当前时间戳），`ResetMenuItems` 恢复默认 13 项；`DirectoryItems` 使用默认 8 项常用目录 |
| 属性 `OnMenuItemClick` | 点击任意内置菜单项时日志记录 `Index`、`Command`、`Caption`、`Editing`（`Handled := False`） |
| 方法 `InsertDate` / `InsertTime` / `SelectAll` / `CopyToClipboard` / `Clear` | 右侧 `Context menu` 分组按钮：`InsertDate`、`InsertTime`、`SelectAll`、`CopyToClipboard`、`Clear`、`PopupContextMenu`（非静默时弹出，静默时仅构建）、`BuildContextMenu`、`ResetMenuItems` |
| 通用事件 | 六个通用事件写日志 |
| 方法 `BeginEdit` / `CancelEdit` / `CommitText` | `BeginEdit`、`CancelEdit`、`CommitText(Edit)` 按钮 |
| 属性 `Editing` / `EditingText` / `IsEmpty` | 状态面板实时显示（并显示 `ShowContextMenu` 与 `MenuItems.Count`） |
| `Test*` 辅助方法 | `TestMouseClick(20,10)`、`TestPaintTo(canvas)`、`TestRightClick(20,10)` 按钮（`TestRightClick` 仅触发旧标签态回调，不影响内置菜单） |

> 初始 `Name = InlineEditDemo`，`Text` 默认跟随 `Name`；右侧第二实例 `InlineSecond` 为只读、右对齐、
> `EditColor = clInfoBk`、`EditBorderColor = clRed`、`Text = 'Right aligned'`。

### 5.5 Toast `TStToast`（页签“5. Toast TStToast”）

Toast 页右侧再分三个子页签：**组件属性**（`TabToastProps`）、**组件方法**（`TabToastMethods`）、
**全局函数**（`TabToastGlobal`）。窗体上共有两个 `TStToast` 实例：`ToastMain`（全部属性/方法/事件演示）
与 `ToastAlt`（第二实例，独立配置、独立事件）。

#### 组件属性（`ToastMain` 全部 36 个 published 属性）

| 分组 | 属性与控件 |
|---|---|
| 基本与行为 | `CboToastKind`（`tkNone/tkInfo/tkSuccess/tkWarning/tkError`）、`CboToastAnim`（`taNone/taFade/taSlideUp/taSlideDown/taSlideLeft/taSlideRight`）、`EdToastDuration`、`EdToastFade`、`EdToastMaxCount`、`ChkToastAllowDuplicate`、`ChkToastSound`、`ChkToastPaused`、`ChkToastPauseOnHover`、`ChkToastClickToClose`、`ChkToastStayOnTop` |
| 定位与尺寸 | `CboToastPosition`（九种定位）、`EdToastCustomX`、`EdToastCustomY`、`EdToastMargin`、`EdToastSpacing`、`EdToastWidth`、`EdToastMinWidth`、`EdToastMinHeight`、`EdToastOpacity`、`EdToastBorderRadius` |
| 内容与外观 | `ChkToastShowIcon`、`ChkToastShowProgress`、`ChkToastShowCloseButton`、`ChkToastShowCloseHint`、`ChkToastUseCustomBg`、`EdToastCloseHint` + `Apply CloseHintText`、`Cycle ProgressColor`、`Cycle TextColor`、`Cycle InfoColor`、`Cycle SuccessColor`、`Cycle WarningColor`、`Cycle ErrorColor`、`Cycle BackgroundColor`、`Cycle Font`（`Tahoma 11 粗体` → 其他字体 → `Microsoft YaHei UI` 等 4 档）、`Reset Defaults`（恢复全部默认属性并回填控件） |

- 12 个整数属性编辑框（`Tag` 510–521）支持 **Enter 或 Tab / 失焦** 应用：超出组件规则范围时自动钳制
  （`Duration` 0–60000、`FadeDuration` 0–5000、`MaxCount` 0–20、`CustomX/Y` 0–3000、`Margin` 0–300、
  `Spacing` 0–100、`Width` 160–1200、`MinWidth` 120–1200、`MinHeight` 30–600、`Opacity` 0–255、
  `BorderRadius` 0–100），非法文本还原并写日志。
- 事件：`ToastMain` 与 `ToastAlt` 的 `OnToastShow`、`OnToastClick`（记录 `mbLeft` / `mbRight`）、
  `OnToastClose` 均在 `BindEvents` 中绑定，日志写明是哪个实例（`ToastMain.OnToastShow: ID=...`
  / `ToastAlt.OnToastShow: ID=...`）。
- 第二个实例的配置在 `SetInitialValues` 中独立赋值：`Kind = tkSuccess`、`Duration = 2200`、
  `Animation = taSlideRight`、`Position = tpTopLeft`、`Margin = 16`、`Spacing = 8`、`MaxCount = 3`、
  `BorderRadius = 14`、`Width = 340`、`ShowIcon / ShowCloseButton / PauseOnHover / ClickToClose = True`、
  `Font = Tahoma 10 粗体`。

#### 组件方法（`ToastMain` 全部 public 方法/属性 + `ToastAlt`）

| 分组 | 按钮 |
|---|---|
| 显示方法（返回 ID，写入 `Last ID`） | `Show(msg)`、`ShowEx(msg, tkSuccess)`、`ShowWithTitle(title,msg)`、`ShowAt(msg, Point)`、`ShowAt(title,msg,Point)`、`Info(msg)`、`Info(title,msg)`、`Success(msg)`、`Success(title,msg)`、`Warning(msg)`、`Warning(title,msg)`、`Error(msg)`、`Error(title,msg)`、`Persistent(msg)`、`Persistent(title,msg)` |
| 控制与查询 | `Close(lastId)`、`CloseAll`、`IsActive(lastId)`、`ToastBounds(lastId)`、`Count` |
| 第二实例 | `ToastAlt.ShowEx`（弹出后日志与状态面板区分 `ToastMain.Count` 与 `ToastAlt.Count`） |
| 快速配置 | `Preset: Success (TopRight)`、`Preset: Error (Center)`、`Preset: Compact (SlideLeft)`：一次性修改多个属性，调用 `SyncToastControls` 回填界面后再弹出通知 |

状态面板显示 `Count`、`Last ID`、`IsActive`、`Bounds`（`(Left, Top, Right, Bottom)`）、`Alt Count`、
`GlobalID`、`GlobalActive`、`StToast = ToastManager`、`Paused`、`Duration`、`CloseHint` 等。

#### 全局函数与单例（`StToastManager` 单元）

| 分组 | 按钮 |
|---|---|
| 全局单例 | `Configure global StToast`：设置 `StToast` 的定位 / 时长 / 图标 / 进度条 / 关闭按钮 / 悬停暂停，并校验 `ToastManager` 与 `StToast` 为同一实例 |
| 全局显示函数 | `ToastShow`、`ToastShowTitle`、`ToastInfo`、`ToastSuccess`、`ToastWarning`、`ToastError`、`ToastInfoTitle`、`ToastSuccessTitle`、`ToastWarningTitle`、`ToastErrorTitle`、`ToastPersistent` |
| 全局控制函数 | `ToastClose(lastGlobalId)`、`ToastClear` |

## 6. 自检（`--selftest`）覆盖内容

自检在窗口不显示的情况下依次验证并输出 PASS/FAIL 明细，共 **219 项**断言：

| 区段 | 项数 | 断言要点 |
|---|---|---|
| `DFM components` | 10 | `StDateMain`、`StWeekMain`、`StTimeMain`、`InlineEditDemo`、`ToastMain`、`ToastAlt`、`StDateSecond`、`InlineSecond` 的 `Owner = Form`，以及 `FindComponent('StDateMain')` / `FindComponent('ToastMain')` 命中 |
| `TStDateEdit` | 29 | 合法/闰年/非法日期、8 位与斜杠格式、`AsDate` 读写、`Clear`、`SetToday`、`StepSegment`、`DayMenuCount`、三个 `MenuItems` 集合的 `Add / Count / Clear`、全部 `Test*`（含 `TestRevert` 还原） |
| `TStWeekEdit` | 20 | `DayOfWeek` 越界钳制、`'星期三'`/`'周日'` 名称解析、`DayCharOf` / `ParseWeekDay`、`WeekMenuItems`、全部 `Test*` |
| `TStTimeEdit` | 27 | 各种时间格式、`SetTime` 高低钳制、非法值归零、`AsMilliseconds` / `AsTime` 读写与回绕、`SetNow`、`StepSegment` 回绕、四个 `MenuItems`、全部 `Test*` |
| `TInlineEdit` | 36 | 初始 `Text` 跟随 `Name`、改名跟随与脱离跟随（通过局部变量 `IE`，结束时恢复 `InlineEditDemo` 并重新绑定字段）、`ReadOnly`、`Alignment`、颜色属性、`CommitText`、`BeginEdit` / `CancelEdit`、`TestMouseClick` / `TestPaintTo` / `TestRightClick`；内置右键菜单：默认 13 项预设与关键下标（撤销 / 分隔线 / 常用目录 / 清空）、`DirectoryItems` 默认非空、`BuildContextMenu` 条目数、`ShowContextMenu` 开关、`InsertText`、`InsertDate`、`ExecuteMenuItem(7)`、`MenuItems.Insert` 自定义项并执行、`ResetMenuItems` / `ResetDirectoryItems`、`CopyToClipboard`（标签态）、`Clear`（标签态） |
| `TStToast properties` | 38 | `ToastMain` 的 36 个 published 属性逐一写入并读回校验（含默认值） |
| `TStToast methods` | 43 | 全部 15 种显示重载返回有效 ID 且 `IsActive`、`ToastBounds`、非法 ID 的 `IsActive` / `ToastBounds`、`Count` 上限、`CloseAll`、`Close`、`AllowDuplicate` 去重、`MaxCount` 淘汰、`Paused` 行为 |
| `Second TStToast instance (ToastAlt)` | 5 | `CloseAll` 后 `Count = 0`、`ToastAlt.ShowEx` 返回 ID、`ToastAlt.IsActive`、`ToastMain.Count = 0`（两个实例互不影响）、再次 `CloseAll` 清空 |
| `Global StToast helpers` | 11 | `ToastManager = StToast`、全部 `Toast*` 显示/标题/持久/关闭/清空函数 |

## 7. 多版本与编码说明

- 同一份 `.dfm` + `.pas` + `.dpr` 同时支持 Delphi 7–13：DFM 只用两代共有的属性；依赖单元按
  `{$IF RTLVersion >= 23.0}` 在 `Winapi.* / System.* / Vcl.*` 与旧命名空间之间切换。
- `.dfm`、`.pas`、`.dpr`、`.rc`、`.manifest` 全部为纯 ASCII；中文界面字符串集中在
  `StControlsDemoDFMText.pas`，Unicode 编译分支使用码点字面量，Delphi 7 / 2007 分支使用 GBK 字节字面量。
- `TInlineEdit.Editing`、`TStDateEdit.CaretSlot` 等只读状态属性直接读取；涉及 `TColor` 运算处统一写
  `TColor(RGB(...))`，避免 D7 的有符号/无符号告警。
- `OnMouseEnter` / `OnMouseLeave` 自 Delphi 2007（`RTLVersion >= 18.0`）起才存在，相关绑定用条件编译包裹。
- 与 [`../Demo/`](../Demo/README.md) 的对照：
  - `Demo/` 是**纯代码**构建窗体（无 DFM），适合学习如何在运行期动态创建控件；
  - `DemoDFM/` 是**设计期 DFM** 构建（运行期零创建，属性在代码中赋值或修改），更贴近实际安装组件包后
    在 IDE 里拖放控件、再在 `FormCreate` 和事件中写代码的工程用法；
  - 两者覆盖的组件属性、方法、事件与全局函数一致；`Demo/` 自检 210 项，`DemoDFM/` 自检 219 项
    （多出 10 项 DFM 归属断言与 5 项 `ToastAlt` 第二实例断言，部分菜单断言组织略有不同）。
