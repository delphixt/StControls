# StControls — Delphi VCL 日期 · 星期 · 时间 · 行内编辑 · Toast 通知控件包

[![Delphi](https://img.shields.io/badge/Delphi-7%20%7C%202007%20%7C%2010.3%20Rio%20%7C%2013-2F6FED)](#版本支持)
[![VCL](https://img.shields.io/badge/VCL-Pure%20native%20drawing-2F6FED)](#控件一览)
[![Dependencies](https://img.shields.io/badge/dependencies-none-2EA44F)](#多版本同源设计)
[![License](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

**GitHub：** <https://github.com/delphixt/StControls>　·　**Gitee：** <https://gitee.com/delphixt/StControls>

<p align="center">
  <a href="docs/poster.png"><img src="docs/poster.png" width="560" alt="StControls 宣传海报"></a>
</p>

一套纯 VCL 自绘的 Delphi 输入与通知控件：**日期 `TStDateEdit`、星期 `TStWeekEdit`、
时间 `TStTimeEdit`、行内编辑 `TInlineEdit`、Toast 通知 `TStToast`**。统一的分段掩码外观与交互，
**一份源码条件编译适配 Delphi 7 / Delphi 2007 / Delphi 10.3 Rio / Delphi 13**，零第三方依赖，
安装后即出现在 **StControls** 组件面板页签。

![StControls 控件一览](docs/screens.png)

> 想一次看全所有属性、方法与事件？仓库自带两套可运行的完整示例工程：**[`Demo/`](Demo/README.md)**（纯代码构建窗体）与 **[`DemoDFM/`](DemoDFM/README.md)**（全部组件在 DFM 设计期声明、运行期不创建组件、属性在代码中赋值），详见下文“示例 Demo”。

---

## 为什么选择 StControls

| 优势 | 说明 |
|---|---|
| **分段掩码输入** | 日期 `0000-00-00`、星期 `星期○`、时间 `00:00:00,000`；未输入用占位符显示，底部标注当前分段（年/月/日、时/分/秒/毫秒、星期）。 |
| **键盘全程可操作** | 数字直接键入、方向键 / Home / End 移动光标、`↑` / `↓` 对当前分段加减（日期、时间、星期均支持）、Delete / Backspace 清零、Ctrl+A/C/X/V、Enter 提交、Esc 还原。 |
| **语义化右键菜单** | 年：近几年并加粗当前年；月：固定 1–12；日：按当月实际天数联动；时间：时/分/秒/毫秒预设值；星期：直接选择**星期一至星期日**。 |
| **右键菜单可配置** | 每个分段提供整数预设集合属性（`YearMenuItems`、`WeekMenuItems`、`HourMenuItems` 等，设计期在对象观察器里直接编辑）；`ShowClear` / `ShowClearAll` 可隐藏清零项；留空则自动使用内置智能列表。 |
| **日期联动更聪明** | 修改年份或月份时，超出当月天数的“日”自动收敛到月末（`2026-01-31` 选 2 月 → `2026-02-28`；闰年 2024 → `2024-02-29`）。 |
| **便捷的取值 / 设值 API** | 四个控件统一提供 `OnChange`；日期 `AsDate` / `Clear` / `SetToday` / `IsEmpty` / `IsComplete`；时间 `Hour` / `Minute` / `Second` / `Millisecond` / `AsMilliseconds` / `AsTime` / `SetTime` / `SetNow`；星期 `DayOfWeek` 可读写；行内编辑 `Alignment` 对齐。 |
| **开箱即用的 Toast 通知** | `TStToast` 非可视组件：五种级别、粗体标题、`\|` 换行、九种定位、六种动画、自动堆叠、`MaxCount` 淘汰、重复合并、倒计时进度条、关闭按钮、全部暂停 / 悬停暂停，另有全局单例与 `Toast*` 快捷函数。 |
| **一套源码，四个版本** | 同一份 Pascal 源码通过 `{$IF RTLVersion ...}` 条件编译兼容四个 Delphi 版本；每个版本一份独立包目录（`.dpk` / `.dproj` / `build.bat`），不复制业务代码。 |
| **纯 VCL，零依赖** | 不依赖任何第三方库；控件全部自绘（`TCustomControl`），`TInlineEdit` 仅内嵌标准 `TEdit`；设计期包自带五个 24×24 图标。 |
| **对测试友好** | 每个控件与 Toast 管理器都提供公开的 `Test*` 辅助方法（模拟按键、点击、预设值、绘制到 `TCanvas`）；[`Demo/`](Demo/README.md) 内置 210 项、[`DemoDFM/`](DemoDFM/README.md) 内置 219 项 `--selftest` 自检断言。 |

---

## 控件一览

组件面板 **StControls** 页签中的顺序为：**日期 → 星期 → 时间 → 编辑框 → Toast**。

| 顺序 | 控件 | 类名 | 单元 | 显示 / 说明 |
|---|---|---|---|---|
| 1 | 日期输入 | `TStDateEdit` | `StDateEdit.pas` | 掩码 `0000-00-00`；年 / 月 / 日三段联动，右键分段菜单 |
| 2 | 星期输入 | `TStWeekEdit` | `StWeekEdit.pas` | 掩码 `星期○`；右键菜单列出 **星期一–星期日**，支持数字 1–7、↑/↓ 循环 |
| 3 | 时间输入 | `TStTimeEdit` | `StTimeEdit.pas` | 掩码 `00:00:00,000`；时 / 分 / 秒 / 毫秒四段，右键预设值菜单 |
| 4 | 行内编辑 | `TInlineEdit` | `InlineEdit_vcl.pas` | 标签态显示文本，单击进入编辑态，Enter / 失焦提交，Esc 取消；内置可配置右键菜单（插入日期 / 时间 / 常用目录、清空、复制等） |
| 5 | Toast 通知 | `TStToast` | `StToastManager.pas` | 非可视通知管理器；弹出自动淡出 / 可点击关闭的 Toast 卡片，支持标题、进度条、关闭按钮 |

公共单元：

| 文件 | 说明 |
|---|---|
| `StConsts.pas` | 界面中文字符串集中定义（Unicode 版用码点字面量，Ansi 版用 GBK 字节字面量），保证源码为纯 ASCII；含 Toast 默认关闭提示 `StToastCloseHint`、`TInlineEdit` 内置右键菜单与常用目录标题 `StMenu*` / `StDir*` |
| `StMenuItems.pas` | `TStIntMenuItems` / `TStIntMenuItem`：右键菜单自定义整数预设集合（仅依赖 `Classes`，D7–D13 同源） |
| `StToastTypes.pas` | Toast 公共类型、枚举与常量（`TStToastKind`、`TStToastPosition`、`TStToastAnimation`、`TStToastStyle`、`TStToastData` 等），不依赖 VCL 控件 |
| `StToastCore.pas` | 内部无边框自绘 Toast 窗体 `TStToastForm`（`SetTimer` 驱动动画与倒计时），一般无需直接引用 |
| `StToastManager.pas` | `TStToast` 非可视组件、全局单例 `StToast` 与 `Toast*` 快捷函数；重新导出全部 Toast 类型与常量，调用方只需 `uses StToastManager` |
| `StControlsReg.pas` | 注册单元：`RegisterComponents('StControls', [TStDateEdit, TStWeekEdit, TStTimeEdit, TInlineEdit, TStToast])` |
| `icons.rc` / `icons.res` | 组件面板图标资源：`TSTDATEEDIT`、`TSTWEEKEDIT`、`TSTTIMEEDIT`、`TINLINEEDIT`、`TSTTOAST` |
| `clock.bmp` / `date.bmp` / `week.bmp` / `edit.bmp` / `toast.bmp` | 24×24 16 色图标位图，由 `gen_bmp.py` 生成 |
| `gen_bmp.py` | 图标位图生成脚本（需 Python 3，无第三方依赖） |

---

## 版本支持

| IDE | 编译器版本 | 包目录 | 构建文件 | 本仓库验证情况 |
|---|---|---|---|---|
| **Delphi 7** | 15.0 | `packages/Delphi7/` | 2 个 `.dpk` + `build.bat` | 已用 D7 实际编译通过，自动化测试 482 项断言全部通过 |
| **Delphi 2007** | 18.5 | `packages/Delphi2007/` | 2 个 `.dpk` + 2 个 `.dproj` + `build.bat` | 源码与包结构已适配（沿用原 Delphi 2007 工程）；本机未安装 D2007，未实际编译 |
| **Delphi 10.3 Rio** | 33.0 | `packages/Delphi10.3/` | 2 个 `.dpk` + 2 个 `.dproj` + `build.bat` | 源码与包结构已适配（与 D13 共用同一 Unicode 分支）；本机未安装 10.3，未实际编译 |
| **Delphi 13** | 37.0 | `packages/Delphi13/` | `StControlsRun_13.dpk` + `StControlsDsgn_13.dpk` + 2 个 `.dproj` + `build.bat` + 旧包清理脚本 | 已用 D13 实际编译通过，同一套自动化测试 482 项断言全部通过 |

> 不同 Delphi 版本编译出的 `.bpl` / `.dcp` **不能混用**；请使用对应版本目录下的包工程编译。
> 源码集中在仓库根目录，`packages/` 下的 `.dpk` 通过 `..\..\*.pas` 引用同一份源码。
> 完整示例工程 `Demo/` 与 `DemoDFM/` 在 D7 与 D13 下同样实际编译通过，`--selftest` 的 210 / 219 项断言全部通过（D2007 / D10.3 未实测）。

---

## 目录结构

```text
StControls/
├── StConsts.pas            # 界面字符串常量（Unicode / GBK 条件编译）
├── StMenuItems.pas         # 右键菜单自定义整数预设集合（TStIntMenuItems）
├── StDateEdit.pas          # TStDateEdit 日期控件
├── StWeekEdit.pas          # TStWeekEdit 星期控件
├── StTimeEdit.pas          # TStTimeEdit 时间控件
├── InlineEdit_vcl.pas      # TInlineEdit 行内编辑控件
├── StToastTypes.pas        # Toast 公共类型、常量、样式与数据记录
├── StToastCore.pas         # TStToastForm 自绘通知窗体（内部单元）
├── StToastManager.pas      # TStToast 非可视组件、全局单例与 Toast* 快捷函数
├── StControlsReg.pas       # 组件注册（顺序：日期、星期、时间、行内编辑、Toast）
├── icons.rc / icons.res    # 组件图标资源（5 个图标）
├── clock.bmp date.bmp week.bmp edit.bmp toast.bmp
├── gen_bmp.py              # 图标位图生成脚本
├── docs/
│   ├── poster.png          # 宣传海报
│   ├── screens.png         # 控件一览图（D7 实际渲染）
│   ├── demo.png            # 完整示例 Demo（纯代码版）界面（Toast 页 + 弹出通知）
│   └── demo_dfm.png        # 设计期 DFM 示例 Demo 界面
├── Demo/                   # 完整示例工程（纯代码构建窗体，5 个组件全部属性 / 方法 / 事件）
│   ├── StControlsDemo.dpr  # 工程入口（支持 --selftest 自检）
│   ├── StControlsDemoMain.pas   # 主窗体、5 个页签与 210 项自检
│   ├── StControlsDemoText.pas   # ASCII 字符串表（Unicode 码点 / GBK 字节）
│   ├── StControlsDemo.manifest / .rc / .res  # 应用清单资源（comctl32 v6）
│   ├── build.bat           # 一键编译并自动运行自检
│   └── README.md           # Demo 说明与逐组件覆盖清单
├── DemoDFM/                # 完整示例工程（DFM 设计期声明、运行期零创建、属性在代码中赋值）
│   ├── StControlsDemoDFM.dpr    # 工程入口（支持 --selftest 自检）
│   ├── StControlsDemoDFMMain.dfm    # 设计期窗体：全部控件与组件（纯 ASCII）
│   ├── StControlsDemoDFMMain.pas    # 主窗体逻辑、属性赋值、Tag 事件分发与 219 项自检
│   ├── StControlsDemoDFMText.pas    # ASCII 字符串表（Unicode 码点 / GBK 字节）
│   ├── StControlsDemoDFM.manifest / .rc / .res  # 应用清单资源（comctl32 v6）
│   ├── build.bat           # 一键编译并自动运行自检
│   └── README.md           # DemoDFM 说明与逐组件覆盖清单
├── packages/
│   ├── Delphi7/            # StControlsRun.dpk、StControlsDsgn.dpk、build.bat
│   ├── Delphi2007/         # 上述文件 + StControlsRun.dproj、StControlsDsgn.dproj
│   ├── Delphi10.3/         # 上述文件 + .dproj
│   └── Delphi13/           # StControlsRun_13.dpk、StControlsDsgn_13.dpk、.dproj、build.bat、cleanup_old_registration.bat/.ps1
├── README.md
└── .gitignore
```

---

## 编译与安装

每个版本的包目录内都有运行时包（包含三个输入控件、行内编辑与 Toast 三个单元）
与设计期包（只包含注册单元，`requires` 运行时包与 `designide`，编译产物带 `{$DESIGNONLY}`）。

包名按版本区分：Delphi 7 / 2007 / 10.3 为 `StControlsRun` / `StControlsDsgn`，
**Delphi 13 为 `StControlsRun_13` / `StControlsDsgn_13`**（文件名与包内 `package` 名、`requires` 名均带 `_13`）。

> **为什么 Delphi 13 带 `_13` 后缀？** 如果同时装了 Delphi 7，其 `Projects\Bpl` 目录通常在系统 `PATH` 中排在
> Delphi 13 的 `Bpl` 目录之前；若 D13 的运行时包也叫 `StControlsRun.bpl`，D13 设计期包加载依赖时
> 会先命中 Delphi 7 编译的同名 BPL（导入 `rtl70.bpl` / `vcl70.bpl`），导致 IDE 访问违例
> （`Access violation at address 400026E1 in module 'bds.exe'`）。带版本后缀后 BPL 文件名全局唯一，互不遮蔽。

### 方式一：命令行一键编译

```bat
cd packages\Delphi7
build.bat
```

- `build.bat` 会依次编译运行时包与设计期包，在**当前包目录**生成对应的 `.bpl`（以及 `.dcp`、`.dcu`）：
  Delphi 7 / 2007 / 10.3 为 `StControlsRun.bpl` / `StControlsDsgn.bpl`，
  Delphi 13 为 `StControlsRun_13.bpl` / `StControlsDsgn_13.bpl`。
- 默认会依次在 `C:\Program Files (x86)\...` 与 `D:\Program Files (x86)\...` 下查找对应版本的
  `dcc32.exe`；如你的 Delphi 安装在其他位置，可先设置环境变量覆盖：

```bat
set ST_DCC32=D:\Delphi\bin\dcc32.exe
packages\Delphi13\build.bat
```

也可手动执行：

```bat
:: Delphi 13（Delphi 7 / 2007 / 10.3 去掉 _13 后缀）
dcc32 -B StControlsRun_13.dpk
dcc32 -B StControlsDsgn_13.dpk
```

### 方式二：在 IDE 中编译并安装

**Delphi 7**

1. 打开 `packages\Delphi7\StControlsRun.dpk` → **Project → Build**；
2. 打开 `packages\Delphi7\StControlsDsgn.dpk` → **Project → Build**；
3. 把生成的 `StControlsRun.bpl`、`StControlsRun.dcp`、`StControlsDsgn.bpl`
   复制到 Delphi 7 的 `Projects\Bpl`（默认包输出 / DCP 搜索目录，例如
   `C:\Program Files (x86)\Borland\Delphi7\Projects\Bpl`）；
4. 启动 Delphi 7 → **Component → Install Packages → Add**，选择 `StControlsDsgn.bpl`；
5. 组件面板出现 **StControls** 页签：`StDateEdit`、`StWeekEdit`、`StTimeEdit`、`InlineEdit`、`Toast`
   （若之前装过旧版且顺序不对，见“常见问题”中清理注册表 `Palette\StControls` 缓存的说明）。

**Delphi 2007 / Delphi 10.3 Rio**

1. 打开对应目录下的 `StControlsRun.dproj`（或 `.dpk`）→ **Build**；
2. 打开同目录的 `StControlsDsgn.dproj`（或 `.dpk`）→ **Build**，然后右键设计期包 →
   **Install**（或 **Component → Install Packages → Add** 选择 `StControlsDsgn.bpl`）；
3. 组件面板出现 **StControls** 页签，五个组件按“日期、星期、时间、编辑框、Toast”排列。

**Delphi 13**

1. 打开 `packages\Delphi13\StControlsRun_13.dproj`（或 `.dpk`）→ **Build**（生成 `StControlsRun_13.bpl`，
   IDE 默认输出到 `C:/Users/Public/Documents/Embarcadero/Studio/37.0/Bpl`）；
2. 打开同目录的 `StControlsDsgn_13.dproj`（或 `.dpk`）→ **Build**，然后右键设计期包 →
   **Install**（或 **Component → Install Packages → Add** 选择 `StControlsDsgn_13.bpl`）；
3. 组件面板出现 **StControls** 页签，五个组件按“日期、星期、时间、编辑框、Toast”排列。

> **找不到 designide**：设计期包需要 `designide`（IDE 自带）。请在 IDE 中编译，
> 或确保 `dcc32` 能通过 `$(BDS)\lib\win32\release` 找到 `designide.dcp`。
> **图标不显示**：确认包目录的相对路径 `..\..\icons.res` 可访问，且资源名为
> `TSTDATEEDIT` / `TSTWEEKEDIT` / `TSTTIMEEDIT` / `TINLINEEDIT` / `TSTTOAST`。
> **从旧 StToastPack / 旧版 StControls 升级**：不要同时安装两个包含同名单元的包。Delphi 13 当前的
> `StControlsDsgn_13.bpl` / `StControlsRun_13.bpl` 与旧版 `_13` 包同名，直接覆盖 `...\37.0\Bpl` 下的
> 同名文件即可替换旧包；若之前装过**不带后缀**的 `StControlsDsgn.bpl` / `StControlsRun.bpl`、或 IDE 曾把包
> 记入 `Disabled Packages`，请先关闭 Delphi 13 并运行 `packages\Delphi13\cleanup_old_registration.bat`
> 清理旧注册与旧文件，再按上面的步骤安装。

---

## 示例 Demo

仓库自带两套可直接编译运行的完整示例工程，覆盖的组件属性、方法、事件与全局函数完全一致：

| | [`Demo/`](Demo/README.md) | [`DemoDFM/`](DemoDFM/README.md) |
|---|---|---|
| 窗体构建方式 | **纯代码**：无 DFM，`BuildUI` 中动态创建全部控件 | **设计期 DFM**：全部控件与组件在 `.dfm` 中声明，运行期不创建任何组件 |
| 属性赋值位置 | 构造时与事件中 | `FormCreate`（`ApplyLocalization` / `ApplyStyles` / `SetInitialValues`）与事件中 |
| 适合学习 | 运行期动态建界面、组件未安装时的用法 | 安装组件包后在 IDE 中拖放控件、再写代码的常规工程用法 |
| 事件绑定 | 创建控件后逐控件绑定 | 按 DFM 中的 `Tag` 统一分发（181 个唯一 Tag） |
| 自检断言 | `RESULT: True  checks=210 failures=0` | `RESULT: True  checks=219 failures=0`（多 10 项 DFM 归属 + 5 项 `ToastAlt` 第二实例） |
| 实测版本 | Delphi 7 与 Delphi 13 均通过 | Delphi 7 与 Delphi 13 均通过 |

### Demo（纯代码构建窗体）

仓库根目录 [`Demo/`](Demo/README.md) 是一套可直接运行的完整示例工程：纯代码构建的 VCL 窗体，
**一个页签对应一个组件**，覆盖五个组件的全部专有 published 属性、public 方法与事件，以及全局
单例 `StToast` / `ToastManager` 和全部 `Toast*` 快捷函数。

![StControls 完整示例 Demo](docs/demo.png)

- **左侧实时状态面板**：显示 `DisplayText`、`Value`、`AsDate`、`AsTime`、`AsMilliseconds`、
  `CaretSlot`、`Editing`、`SelStart / SelLength`、`IsEmpty`、`IsComplete`、`Count`、`IsActive`、
  `ToastBounds` 等只读状态；
- **右侧操作区**：属性复选框 / 下拉框 / 数值框、右键菜单集合属性 `…MenuItems`、方法按钮、
  `Test*` 辅助方法按钮分组排列，操作即时生效；
- **底部事件日志**：记录每次按钮调用，`OnChange`、`OnSegmentMenuPopup`、`OnCommit`、
  `OnMenuItemClick`、`OnToastShow / OnToastClick / OnToastClose` 与通用事件；
- **命令行自检**：`StControlsDemo.exe --selftest selftest.log` 输出
  `RESULT: True  checks=210 failures=0`，在 Delphi 7 与 Delphi 13 下均实测通过。

编译运行：

```bat
cd Demo
build.bat
StControlsDemo.exe
```

`build.bat` 自动选择 D13 / D7 的 `dcc32`（可用 `ST_DCC32` 覆盖），编译后自动运行自检并显示
`RESULT` 行。各页签与各组件属性 / 方法 / 事件的逐项对应关系见 [`Demo/README.md`](Demo/README.md)。

### DemoDFM（DFM 设计期声明、运行期零创建）

[`DemoDFM/`](DemoDFM/README.md) 是一套与 `Demo/` 界面、页签、按钮完全对应的示例工程，
但构建方式改为**设计期 DFM**：

- `StControlsDemoDFMMain.dfm` 声明了窗体上的全部 **317 个对象**：五个组件的 10 个实例
  （`StDateMain` / `StDateSecond`、`StWeekMain` / `StWeekSecond`、`StTimeMain` / `StTimeSecond`、
  `InlineEditDemo` / `InlineSecond`、`ToastMain` / `ToastAlt`）、149 个按钮、85 个标签、
  21 个复选框、17 个编辑框、7 个滚动区、4 个下拉框、12 个面板、8 个页签、2 个 `TPageControl`、
  1 个日志 `TMemo` 与 250 ms 定时器 `UiTimer`；
- 运行期**不创建任何组件**（代码中只有 `TestPaintTo` 用的临时 `TBitmap` 与自检报告 `TStringList`），
  所有属性都在 `FormCreate`（本地化、样式、初始值、事件绑定、状态同步）与各事件处理器中赋值或修改；
- 按钮、复选框、下拉框、整数编辑框通过 DFM 中的唯一 `Tag` 映射到统一的事件处理器；
- DFM 只使用 D7 与 D13 共有的属性，且为纯 ASCII；中文文案集中在 `StControlsDemoDFMText.pas`，
  在 `ApplyLocalization` 中赋值给 `Caption`，因此同一份 DFM 在 D7 与 D13 下都能直接加载；
- 覆盖全部组件属性 / 方法 / 事件与全局 `Toast*` 函数，并演示了 `Name` 重命名会解除 VCL 字段绑定的
  正确处理方式（详见 [`DemoDFM/README.md`](DemoDFM/README.md) 第 2.4 节）；
- 可在 Delphi 7 IDE 中直接打开工程并用窗体设计器查看：保留接口段窗体变量
  `StControlsDemoDFMForm`、DPR 中 `Application.Title` 使用字符串字面量、清单标识为
  `StControls.Demo.Dfm`（这三处是 D7 IDE 正常加载窗体所必需的，原因见
  [`DemoDFM/README.md`](DemoDFM/README.md) 第 3.3 节）。

![StControls 设计期 DFM 示例 Demo](docs/demo_dfm.png)

编译运行：

```bat
cd DemoDFM
build.bat
StControlsDemoDFM.exe
```

自检：`StControlsDemoDFM.exe --selftest selftest.log` → `RESULT: True  checks=219 failures=0`
（Delphi 7 与 Delphi 13 均实测通过）。

---

## 控件详解

### 1. `TStDateEdit` — 日期输入（`StDateEdit.pas`）

- 掩码 `0000-00-00`，初始 `0000-00-00` 表示年、月、日均未输入（`00` 为合法“未输入”状态）。
- 默认字体 `Consolas 22`，默认尺寸 `260 × 78`，配色与交互同 `TStTimeEdit`。
- 公开成员：

| 成员 | 说明 |
|---|---|
| `property Value: string` | 设计期可设置的日期，`'yyyy-mm-dd'`，也接受 `'yyyy/mm/dd'` 或 8 位数字串；写入非法日期会归零 |
| `property ReadOnly: Boolean` | 只读，默认 `False`。为 `True` 时忽略键盘录入/删除/粘贴与右键菜单，鼠标点击只聚焦不进入编辑态；仍可用 `Ctrl+C` 复制，代码 `SetValue` 不受限；编辑中被设为只读会退出编辑态 |
| `property ShowClear / ShowClearAll: Boolean` | 默认均为 `True`，控制菜单底部是否显示 `清零` / `全部清零`（两项都隐藏时，其前面的分隔符也不显示） |
| `property YearMenuItems / MonthMenuItems / DayMenuItems: TStIntMenuItems` | 自定义各段整数预设，集合项仅含 `Value: Integer`。留空 = 使用内置动态列表；非空则替换内置列表。年份范围 1–9999、月份 1–12、日 1–31，越界自动收敛；自定义“日”仍按当前年月过滤（2 月里 30、31 不显示）。未自定义时不写入 DFM |
| `procedure SetValue(const S: string)` | 同上；无法识别的字符串被忽略；`2023-02-29` 这类非法日期变为 `0000-00-00` |
| `property DisplayText: string` | 当前显示文本，如 `2026-12-27`、`0000-00-00` |
| `property AsDate: TDateTime` | 可读可写。年、月、日齐全时返回 `TDateTime`，否则返回 `0`；写入合法 `TDateTime` 会更新日期，写入 `0`/负数或无效年份则清空为 `0000-00-00`（原 `D := StDateEdit1.AsDate` 写法保持兼容） |
| `property Year / Month / Day: Integer` | 各段数值，未输入为 `0` |
| `property IsEmpty: Boolean` | 年、月、日三段全部未输入时为 `True` |
| `property IsComplete: Boolean` | 年月日齐全且为合法日期（如非 `2023-02-29`）时为 `True` |
| `procedure Clear` | 清空为 `0000-00-00`（等价于 `DeleteAll`） |
| `procedure SetToday` | 填入系统当天日期 |
| `procedure StepSegment(Delta: Integer)` | 对当前焦点分段增加 `Delta`：年限制在 1–9999；月 1–12、日按当月天数循环回绕；空段按方向补 1（月/日的 `-1` 从 12 / 月末开始）；改年/月后“日”超出月末自动收敛 |
| `property OnChange: TNotifyEvent` | 日期实际值变化时触发（键入、菜单选择、粘贴、`SetValue` / `AsDate` / `Clear` / `SetToday` / `StepSegment` 等，值确实不同才触发一次） |
| `function DayMenuCount: Integer` | “日”右键菜单的条目数：未输入月为 31，否则为当月实际天数（2 月平年 28 / 闰年 29） |
| `property OnSegmentMenuPopup` | `procedure(Sender: TObject; Menu: TPopupMenu; X, Y: Integer; var Handled: Boolean)`；在菜单弹出前可增删条目，`Handled := True` 则接管不弹出 |
| `property CaretSlot / Editing / SelStart / SelLength` | 当前槽位（0–7）、是否编辑中、选区信息（用于宿主集成） |

- **右键菜单规则**（以下为未自定义时的内置列表；可用 `YearMenuItems` 等集合属性替换，见“右键菜单自定义”）：
  - **年**：当前年往前 10 年到往后 5 年，共 16 项，当前年加粗；
  - **月**：固定 1–12；
  - **日**：未输入月（`00`）时列出 1–31；已输入月时列出当月实际天数
    （2 月平年 28、闰年 29，按年位判断；4/6/9/11 月 30；其余 31）；
  - 底部默认为 `—`、`清零`（只清当前段）、`全部清零`，可用 `ShowClear` / `ShowClearAll` 隐藏；
  - 通过菜单改年或月后，若原“日”超出当月天数，会自动收敛到当月最后一天。
- **`↑` / `↓`**：对当前分段 `+1` / `-1`（空年从今年开始；空月 `↑` → 1 月、`↓` → 12 月；空日 `↑` → 1 日、`↓` → 当月最后一天），改月后“日”仍按月末收敛。

### 2. `TStWeekEdit` — 星期输入（`StWeekEdit.pas`）

- 显示为 `星期○`（未选）或 `星期一` … `星期日`；默认字体 `Microsoft YaHei UI 22`，默认尺寸 `190 × 78`。
- **右键菜单**：默认为 **星期一、星期二、星期三、星期四、星期五、星期六、星期日**
  （当前选中项加粗），底部分隔符 + `清零`；可用 `WeekMenuItems` 自定义预设、用 `ShowClear` 隐藏清零项。
- 公开成员：

| 成员 | 说明 |
|---|---|
| `property Value: string` | 设计期值 `'0'`–`'7'`：`0` = 未选，`1` = 星期一 … `7` = 星期日 |
| `property ReadOnly: Boolean` | 只读，默认 `False`。为 `True` 时忽略数字键入、`↑`/`↓`、`Delete`/`Backspace` 与右键菜单，点击只聚焦；仍可用 `Ctrl+C` 复制，代码 `SetValue` / `Clear` 不受限 |
| `property ShowClear: Boolean` | 默认 `True`，控制是否显示菜单底部的分隔符与 `清零` |
| `property WeekMenuItems: TStIntMenuItems` | 自定义星期预设，`Value` 范围 1–7（1 = 星期一 … 7 = 星期日），越界自动收敛；留空 = 使用内置星期一至星期日列表。菜单文字仍显示 `星期一`…`星期日`，当前值加粗 |
| `procedure SetValue(const S: string)` | 接受 `'0'`–`'7'`、`''`、占位符 `○`、`星期一`…`星期日`、`周一`…`周日`、单字 `一`…`日`（`天` 也视为星期日）；无法识别则忽略 |
| `property DisplayText: string` | `星期○` 或 `星期一`…`星期日` |
| `property DayOfWeek: Integer` | 可读可写，`0` 未选；`1` 星期一 … `7` 星期日。写入越界值自动收敛到 0 或 7 |
| `property DayName: string` | `星期一`…`星期日`，未选时为空串 |
| `procedure Clear` | 清空为 `星期○` |
| `property OnChange: TNotifyEvent` | 星期值实际变化时触发（键入、右键菜单、`↑`/`↓`、`SetValue` / `DayOfWeek` / `Clear` 等） |
| `property OnSegmentMenuPopup` | 同日期控件签名，可接管/扩展右键菜单 |

- **键盘**：`0` 清空；`1`–`7` 直接对应周一至周日（主键盘与小键盘均可）；
  `↑` / `↓` 前一天 / 后一天循环（未选时 `↑` → 星期一、`↓` → 星期日）；
  `Delete` / `Backspace` 清空；`Enter` 提交、`Esc` 还原；`Ctrl+A/C/X/V` 同其他控件。

### 3. `TStTimeEdit` — 时间输入（`StTimeEdit.pas`）

- 掩码 `00:00:00,000`（时:分:秒,毫秒），默认值 `22:30:00,000`；默认字体 `Consolas 22`，默认尺寸 `300 × 78`。
- 公开成员：

| 成员 | 说明 |
|---|---|
| `property Value: string` | `'hh:mm:ss,mmm'` 或 9 位数字串；越界时间（如 `24:00:00,000`）归零为 `00:00:00,000` |
| `property ReadOnly: Boolean` | 只读，默认 `False`。为 `True` 时忽略键盘录入/删除/粘贴与右键菜单，点击只聚焦；仍可用 `Ctrl+C` 复制，代码 `SetValue` 不受限 |
| `property ShowClear / ShowClearAll: Boolean` | 默认均为 `True`，控制各段菜单底部是否显示 `清零` / `全部清零`（两项都隐藏时，分隔符也不显示） |
| `property HourMenuItems / MinuteMenuItems / SecondMenuItems / MillisecondMenuItems: TStIntMenuItems` | 自定义各段整数预设，集合项仅含 `Value: Integer`。范围：时 0–23、分/秒 0–59、毫秒 0–999，越界自动收敛；留空 = 使用内置预设列表，非空则替换 |
| `procedure SetValue(const S: string)` | 同上；无法识别的字符串被忽略 |
| `property DisplayText: string` | 当前显示文本 |
| `property Hour / Minute / Second / Millisecond: Integer` | 只读，各分段当前数值（如 `09:05:30,250` → `9 / 5 / 30 / 250`） |
| `property AsMilliseconds: Int64` | 可读可写，自 `00:00:00,000` 起的毫秒数；写入负数按 `0` 处理，超过一天按 24 小时取模 |
| `property AsTime: TDateTime` | 可读可写，一天中的时间小数（`AsMilliseconds / 86400000`）；写入负数按 `0`，小数部分四舍五入到毫秒并取模一天 |
| `procedure SetTime(AHour, AMinute, ASecond, AMillisecond: Integer)` | 直接设置四段；越界值收敛（时 0–23、分/秒 0–59、毫秒 0–999） |
| `procedure SetNow` | 填入系统当前时间（`Now` 的时/分/秒/毫秒） |
| `procedure Clear` | 清零为 `00:00:00,000` |
| `procedure StepSegment(Delta: Integer)` | 对当前焦点分段 `+Delta`，时按 24、分/秒按 60、毫秒按 1000 循环回绕 |
| `property OnChange: TNotifyEvent` | 时间实际值变化时触发（键入、菜单选择、`SetValue` / `AsMilliseconds` / `AsTime` / `SetTime` / `Clear` / `SetNow` / `StepSegment` 等） |
| `property OnSegmentMenuPopup` | 同日期控件签名 |

- **右键预设菜单**（以下为内置列表，可用各段 `*MenuItems` 替换为自定义整数预设）：
  - **时**：1、2、3、4、5；
  - **分 / 秒**：1–10、15、20、25、30、35、40、45、50、55；
  - **毫秒**：100、200 … 900；
  - 底部 `清零`（只清当前段）与 `全部清零`，可用 `ShowClear` / `ShowClearAll` 隐藏。
- **`↑` / `↓`**：对当前分段 `+1` / `-1` 并循环回绕（如时 `23` `↑` → `0`，毫秒 `999` `↑` → `0`）。

### 4. `TInlineEdit` — 行内编辑（`InlineEdit_vcl.pas`）

- 标签态自绘 `Text`；单击（或调用 `BeginEdit`）显示内嵌 `TEdit` 并全选文本；
  `Enter` 或失焦提交，`Esc` 取消并还原，`CancelEdit` 取消，`CommitText(S)` 直接提交。
- **`Text` 默认值 = 组件 `Name`**：控件创建后 `Text` 自动跟随 `Name`（放置到窗体时显示
  `InlineEdit1`；在对象观察器里重命名组件时 `Text` 同步变化），直到显式给 `Text` 赋一个
  与 `Name` 不同的值为止；之后再改 `Name` 不会覆盖自定义文本，把 `Text` 设回 `Name` 又恢复跟随。
- **`ReadOnly`**（默认 `False`）：为 `True` 时单击/`BeginEdit` 均不进入编辑态，不能修改文本；
  编辑中被设为只读会按“失焦提交”处理当前文本并退出编辑态。
- **内置右键菜单**（标签态与编辑态均可用，免去宿主自建 `TPopupMenu`）：
  控件自带一个可完全配置的菜单（`Menu` 属性），默认预设 **13 项**：

  | # | 命令（`Command`） | 默认文字 | 说明 |
  |---|---|---|---|
  | 0 | `mcUndo` | 撤销 | 仅编辑态且可撤销时可用 |
  | 1 | `mcCut` | 剪切 | 编辑态有选区且非只读 |
  | 2 | `mcCopy` | 复制 | 编辑态复制选区；标签态复制整段文本 |
  | 3 | `mcPaste` | 粘贴 | 剪贴板有文本且非只读；标签态会进入编辑态并追加 |
  | 4 | `mcDelete` | 删除 | 清除编辑态选区 |
  | 5 | `mcSelectAll` | 全选 | 标签态进入编辑态并全选 |
  | 6 | `mcSeparator` | （分隔线） | |
  | 7 | `mcInsertDate` | 插入日期 | 按 `InsertDateFormat`（默认 `yyyy-mm-dd`）在光标处插入 |
  | 8 | `mcInsertTime` | 插入时间 | 按 `InsertTimeFormat`（默认 `hh:nn:ss`）在光标处插入 |
  | 9 | `mcInsertDateTime` | 插入日期时间 | 日期 + 空格 + 时间 |
  | 10 | `mcInsertDirectories` | 常用目录 ▸ | 子菜单，点击某项把该目录路径插入文本 |
  | 11 | `mcSeparator` | （分隔线） | |
  | 12 | `mcClear` | 清空 | 编辑态清空编辑框；标签态提交空文本 |

  - 常用目录子菜单默认包含：**用户目录、桌面、文档、下载、程序目录、当前目录、临时目录、Windows 目录**，
    每项显示 `标题`，点击后把 `路径` 插入（标签态会先进入编辑态再追加到末尾）。
  - 菜单项随状态自动启用/禁用：未进入编辑态时撤销/剪切/删除不可用；`ReadOnly = True` 时编辑类命令禁用；
    剪贴板没有文本时粘贴不可用；`Clear` 在文本已为空时不可用。
  - 右键优先级：标签态下若指定了旧的 `OnLabelContext` 事件则由事件接管（兼容旧代码）；
    否则使用赋值的 `PopupMenu`；再否则弹出内置菜单。`ShowContextMenu := False` 可整体关闭内置菜单。
  - 编辑态下内嵌 `TEdit` 使用同一个内置菜单（`PopupMenu` 赋值时改用外部菜单）。
- **在对象观察器中配置菜单**：
  - `MenuItems` 是 `TInlineEditMenuItem` 集合，每个条目拥有 `Command`、`Caption`（留空使用内置本地化文字）、
    `InsertText`（`mcCustom` 时插入的文本，也可作为自定义命令的占位）、`Visible`、`Enabled`；可增删、调整顺序，
    与默认预设完全一致时不会写入 DFM。
  - `DirectoryItems`（`TStrings`）自定义“常用目录”子菜单，每行 `标题=路径`（或只写 `路径` 则标题与路径相同），
    默认按当前用户环境自动生成上述 8 项。
  - `InsertDateFormat` / `InsertTimeFormat` 自定义插入格式（留空恢复默认 `yyyy-mm-dd` / `hh:nn:ss`）。
  - `OnMenuItemClick(Sender, Index, var Handled)`：任意菜单项点击时触发，`Index` 为该命令在 `MenuItems`
    中的下标；置 `Handled := True` 可完全接管（例如把内置“清空”改为自定义行为）。
- 公开成员：

| 成员 | 说明 |
|---|---|
| `property Text: string` | 当前文本；默认跟随 `Name`，赋值自定义文本后独立 |
| `property ReadOnly: Boolean` | 只读，默认 `False` |
| `property Alignment: TAlignment` | 文本对齐，默认 `taLeftJustify`；同时作用于标签态自绘文本与内嵌 `TEdit`（D7 通过 Win32 `ES_LEFT/ES_CENTER/ES_RIGHT` 样式实现） |
| `property OnChange: TNotifyEvent` | `Text` 实际发生变化时触发（`Text` 赋值、`Name` 跟随更新、提交新文本）；`SetText` 值未变时不触发 |
| `property OnCommit` | `procedure(Sender: TObject; NewText: string)`，每次提交（包括未改动文本的提交）时触发 |
| `property OnLabelContext` | `procedure(Sender: TObject; X, Y: Integer)`，标签态右键时触发（兼容旧用法，优先级高于内置菜单） |
| `property OnMenuItemClick` | `procedure(Sender: TObject; Index: Integer; var Handled: Boolean)`，内置菜单项点击时触发 |
| `property EditColor / EditBorderColor` | 内嵌编辑框配色，默认 `clWindow` / `clHighlight` |
| `property ShowContextMenu: Boolean` | 是否启用内置右键菜单，默认 `True` |
| `property MenuItems: TInlineEditMenuItems` | 右键菜单项集合（默认 13 项，见上表） |
| `property DirectoryItems: TStrings` | “常用目录”子菜单条目（`标题=路径`），默认自动生成 8 项 |
| `property InsertDateFormat` / `InsertTimeFormat` | 插入日期/时间格式，默认 `yyyy-mm-dd` / `hh:nn:ss` |
| `property Editing: Boolean` | 是否处于编辑态 |
| `property EditingText: string` | 编辑态下返回编辑框文本，否则返回 `Text` |
| `property IsEmpty: Boolean` | `Text = ''` |
| `property Menu: TPopupMenu` | 内置菜单实例（首次弹出时创建） |
| `procedure BeginEdit` / `CancelEdit` / `CommitText(S)` | 进入编辑 / 取消并还原 / 直接提交文本 |
| `procedure Clear` | 清空文本（编辑态清空编辑框；标签态提交空文本） |
| `procedure SelectAll` | 进入编辑态（如需要）并全选 |
| `procedure InsertText(const S: string)` | 在光标处插入 `S`（标签态先进入编辑态并追加到末尾） |
| `procedure InsertDate` / `InsertTime` / `InsertDateTime` | 按当前格式插入日期 / 时间 / 日期时间 |
| `procedure CopyToClipboard` | 编辑态复制选区（无选区时不动作）；标签态复制整段文本 |
| `procedure ResetMenuItems` / `ResetDirectoryItems` | 分别恢复默认菜单项 / 默认常用目录 |
| `procedure BuildContextMenu(AMenu: TPopupMenu)` | 按当前 `MenuItems` 生成菜单到任意 `TPopupMenu`（不弹出） |
| `procedure PopupContextMenu` / `PopupContextMenu(X, Y)` | 在控件右下角 / 指定客户区坐标弹出右键菜单 |
| `procedure ExecuteMenuItem(Index: Integer)` | 直接执行第 `Index` 个菜单项对应的命令 |

### 5. `TStToast` — Toast 通知组件（`StToastManager.pas`）

- **非可视组件**：拖到窗体上即可在设计期通过对象观察器配置全部属性，调用 `Success`、`Info` 等方法弹出通知；
  不依赖第三方库，每个 Toast 是一个无边框、不抢焦点的自绘顶层窗体，由 Win32 定时器驱动入场、停留、退场动画。
- **零配置用法**：`uses StToastManager;` 后直接调用全局单例或快捷函数，无需创建任何对象：

```pascal
ToastSuccess('Saved');
ToastSuccessTitle('Upload', '3 files uploaded');
ToastWarning('Disk space low|Only 120 MB left', 4000);
ToastPersistent('Click to dismiss');

StToast.Position := tpBottomRight;
StToast.ShowIcon := True;
StToast.ShowCloseButton := True;
StToast.ShowProgress := True;
StToast.Success('Operation completed');
```

- **组件用法**：在窗体上放置 `TStToast`（默认名 `StToast1`）：

```pascal
StToast1.Position := tpBottomRight;
StToast1.ShowIcon := True;
StToast1.ShowCloseButton := True;
StToast1.ShowProgress := True;
StToast1.Animation := taSlideUp;

Id := StToast1.Success('Operation completed', 3000);
// ...
if StToast1.IsActive(Id) then
  R := StToast1.ToastBounds(Id);
```

- **文本与换行**：消息中的 `|` 自动替换为换行（`#13#10`），标题中的 `|` 替换为空格；
  有标题时标题独占一行加粗显示，正文在下方。卡片宽度随内容自适应并限制在 `MinWidth`–`Width` 之间，
  高度按换行后的内容自适应；长文本到达 `Width` 自动换行。
- **级别与配色**（`TStToastKind`）：

| 级别 | 默认主色 | 图标（`ShowIcon := True` 且非 `tkNone`） |
|---|---|---|
| `tkNone` | 使用 `InfoColor` | 不绘制图标 |
| `tkInfo` | `RGB(45, 118, 210)` 蓝 | 信息图标 |
| `tkSuccess` | `RGB(34, 158, 96)` 绿 | 对勾 |
| `tkWarning` | `RGB(224, 146, 24)` 橙 | 感叹号 |
| `tkError` | `RGB(214, 62, 62)` 红 | 叉号 |

- **定位**（`TStToastPosition`）：`tpActiveCenterBottom`（默认，当前活动窗体水平居中、约 2/3 高度处）、
  `tpTopLeft` / `tpTopCenter` / `tpTopRight`、`tpBottomLeft` / `tpBottomCenter` / `tpBottomRight`、
  `tpScreenCenter`（整个屏幕工作区按实际卡片总高度垂直居中）、`tpCustom`（使用 `CustomX` / `CustomY`）。
  底部位置自下而上堆叠，顶部位置自上而下堆叠；每张卡片按**自身实际宽度**对齐，自适应宽度不会错位。
- **动画**（`TStToastAnimation`）：`taNone`、`taFade`（默认）、`taSlideUp`、`taSlideDown`、`taSlideLeft`、`taSlideRight`；
  时长由 `FadeDuration` 控制（默认 220 ms）。
- **显示方法**（均返回 Toast 的整数 ID；`ADuration = -1` 表示使用 `Duration` 属性，`0` 表示持久显示）：

| 方法 | 说明 |
|---|---|
| `Show(const AMsg: string): Integer` | 使用当前 `Kind` / `Duration` 属性显示单行消息 |
| `ShowEx(const AMsg: string; AKind: TStToastKind; ADuration: Integer = -1): Integer` | 指定级别与时长 |
| `ShowWithTitle(const ATitle, AMsg: string; AKind: TStToastKind = tkInfo; ADuration: Integer = -1): Integer` | 粗体标题 + 正文两行 |
| `ShowAt(const AMsg: string; const APos: TPoint; AKind = tkInfo; ADuration = -1): Integer` | 在屏幕绝对坐标 `APos` 显示；该卡片固定位置，不参与自动布局，也不会挤动其他卡片 |
| `ShowAt(const ATitle, AMsg: string; const APos: TPoint; AKind = tkInfo; ADuration = -1): Integer` | 带标题的固定位置版本（重载） |
| `Info / Success / Warning / Error(const AMsg: string; ADuration: Integer = -1): Integer` | 各等级快捷方法（单行消息，`overload`） |
| `Info / Success / Warning / Error(const ATitle, AMsg: string; ADuration: Integer = -1): Integer` | 各等级带粗体标题版本（重载） |
| `Persistent(const AMsg: string; AKind: TStToastKind = tkInfo): Integer` | 持久通知，不自动淡出，点击或关闭按钮关闭 |
| `Persistent(const ATitle, AMsg: string; AKind: TStToastKind = tkInfo): Integer` | 带标题的持久通知（重载） |

- **控制与查询**：

| 成员 | 说明 |
|---|---|
| `procedure Close(AToastId: Integer)` | 让指定 Toast 开始淡出并立即移出活动列表，触发 `OnToastClose` |
| `procedure CloseAll` | 让所有活动 Toast 逐张淡出，并逐一触发 `OnToastClose` |
| `function IsActive(AToastId: Integer): Boolean` | 指定 ID 是否仍在活动列表中 |
| `function ToastBounds(AToastId: Integer): TRect` | 指定 Toast 的目标屏幕矩形（`TargetX/Y` + 当前宽高）；未找到返回全 0 矩形 |
| `property Count: Integer` | 当前活动 Toast 数量（只读） |

- **发布属性**：

| 属性 | 默认值 | 说明 |
|---|---|---|
| `Kind: TStToastKind` | `tkInfo` | `Show` 使用的默认级别 |
| `Duration: Integer` | `2400` | 默认停留毫秒数；`0` 表示持久显示 |
| `FadeDuration: Integer` | `220` | 入场 / 退场动画时长（毫秒）；`<= 0` 时无动画直接完成 |
| `Animation: TStToastAnimation` | `taFade` | 入场 / 退场动画类型 |
| `Position: TStToastPosition` | `tpActiveCenterBottom` | 自动布局位置 |
| `CustomX / CustomY: Integer` | `100` / `100` | `Position = tpCustom` 时的屏幕坐标 |
| `Margin: Integer` | `16` | 距屏幕工作区边缘的边距 |
| `Spacing: Integer` | `10` | 相邻卡片的间距（负值按 0 处理） |
| `MaxCount: Integer` | `5` | 最多同时保留的活动卡片数；达到上限时最早的卡片自动淡出并触发 `OnToastClose`；`<= 0` 不限制 |
| `AllowDuplicate: Boolean` | `True` | 为 `False` 时，级别、标题与最终显示文本（`|` 已展开）相同的 Toast 不重复堆叠，而是重置已有卡片倒计时并返回原 ID |
| `SoundEnabled: Boolean` | `False` | 弹出时按级别播放系统提示音（`MessageBeep`） |
| `Paused: Boolean` | `False` | 冻结所有活动卡片（以及之后弹出的卡片）的停留倒计时与进度条；入场/退场动画不受影响。修改立即作用于现有卡片 |
| `ShowIcon: Boolean` | `False` | 在卡片左侧绘制级别图标（`tkNone` 不绘制） |
| `ShowProgress: Boolean` | `False` | 在卡片底部绘制 4 px 剩余时间进度条；仅对定时卡片（`Duration > 0` 且非持久）生效，暂停/悬停暂停时进度同步停住 |
| `ProgressColor: TColor` | `clWhite` | 进度条颜色 |
| `ShowCloseButton: Boolean` | `False` | 在卡片右侧绘制圆形关闭按钮（`×`），左键或右键点击按钮区域即关闭并触发 `OnToastClose`，不触发 `OnToastClick` |
| `ShowCloseHint: Boolean` | `False` | 显示关闭提示文字（默认 `点击关闭`，来自 `StConsts.StToastCloseHint`）；仅在卡片可点击关闭时显示（`ClickToClose := True` 或 `Persistent`），会额外占一行高度 |
| `CloseHintText: string` | `点击关闭` | 自定义关闭提示文字 |
| `ClickToClose: Boolean` | `False` | 左键或右键点击卡片任意非关闭按钮区域即关闭；为 `False` 时点击触发 `OnToastClick` 而不关闭（持久卡片始终可点击关闭） |
| `PauseOnHover: Boolean` | `False` | 鼠标悬停在卡片上时暂停其倒计时（与进度条），移开后继续 |
| `StayOnTop: Boolean` | `False` | 卡片使用 `HWND_TOPMOST` 置顶；默认仅在宿主窗体之上且不抢焦点 |
| `Opacity: Byte` | `235` | 卡片不透明度 `0`–`255` |
| `BorderRadius: Integer` | `14` | 圆角半径（自动限制不超过宽高的一半） |
| `Width: Integer` | `420` | 卡片最大宽度 / 自动换行宽度上限 |
| `MinWidth / MinHeight: Integer` | `160` / `56` | 卡片最小宽 / 高 |
| `UseCustomBackground: Boolean` | `False` | 为 `True` 时所有级别统一使用 `BackgroundColor`，否则按级别使用信息/成功/警告/错误色 |
| `BackgroundColor: TColor` | `clBlue` | `UseCustomBackground = True` 时的背景色 |
| `TextColor: TColor` | `clWhite` | 正文与提示文字颜色 |
| `InfoColor / SuccessColor / WarningColor / ErrorColor: TColor` | 蓝 / 绿 / 橙 / 红 | 各级别背景主色（`tkNone` 用 `InfoColor`） |
| `Font: TFont` | `Tahoma 11 粗体` | 卡片字体（每张卡片弹出时复制一份，之后修改只影响新卡片） |

> 除 `Paused` 会立即同步到现有卡片外，其余视觉/布局属性在 Toast 弹出时生成快照，修改后从下一张卡片开始生效。

- **事件**：
  - `OnToastShow(Sender: TObject; AToastId: Integer)`：卡片成功显示后触发；
  - `OnToastClick(Sender: TObject; AToastId: Integer; AButton: TMouseButton)`：未启用 `ClickToClose` 的卡片被左键（`mbLeft`）或右键（`mbRight`）点击时触发；
  - `OnToastClose(Sender: TObject; AToastId: Integer)`：卡片退出活动列表时触发（超时、点击关闭、关闭按钮、`Close` / `CloseAll`、被 `MaxCount` 淘汰）。
- **全局单例与快捷函数**（`StToastManager` 单元）：`StToast` 与 `ToastManager` 返回同一实例（`ToastManager` 在首次调用时懒创建，
  单元结束时释放；不在 `initialization` 中预先创建，否则设计期包在 IDE 中加载时会在 IDE 进程内创建 VCL 对象而崩溃）；
  需要访问单例属性时请通过 `ToastManager`（或先调用任一 `Toast*` 函数），全局过程 `ToastShow`、`ToastInfo`、`ToastSuccess`、`ToastWarning`、`ToastError`、`ToastPersistent`、`ToastClose`、`ToastClear`，
  以及返回 ID 的 `ToastShowTitle`、`ToastInfoTitle`、`ToastSuccessTitle`、`ToastWarningTitle`、`ToastErrorTitle`。
  全局函数的时长参数默认 `STTOAST_DEFAULT_DURATION`（2400 ms），传 `0` 即持久显示。
- **相对早期 StToastPack 的改进**：
  - 自适应宽度卡片按各自实际宽度对齐，修复右下/居中/自定义位置时的错位；`tpScreenCenter` 改用实际卡片高度垂直居中；
  - `ShowAt` 改为真正的固定坐标卡片，不再临时改写全局 `Position` / `CustomX/Y`，不挤动其他卡片；
  - `CloseAll` 逐张淡出并逐一触发 `OnToastClose`；`MaxCount` 淘汰最早卡片时也触发 `OnToastClose`；
  - `AllowDuplicate := False` 按 `|` 展开后的最终标题/正文比较，`ResetHold` 会重新定位卡片并刷新进度；
  - 左键与右键均可点击/关闭；新增关闭按钮独立命中区、标题重载、`Paused`、`ShowProgress` / `ProgressColor`、`ShowCloseButton`、`IsActive`、`ToastBounds`、`ToastClose` 与标题版全局函数。

### 通用键盘操作

| 按键 | 日期 / 时间 | 星期 |
|---|---|---|
| 数字键（含小键盘） | 在当前槽位键入；超出范围（如 2 月 30 日、24 时）被拒绝 | `0` 清空；`1`–`7` 选择周一至周日 |
| `←` `→` `Home` `End` | 在数字槽间移动光标 | 退出“全选”状态，光标落在星期字符前 |
| `Delete` `Backspace` | 全选时全部清零，否则清零当前槽（Backspace 同时左移一槽） | 清空星期 |
| `↑` `↓` | 当前分段 `+1` / `-1`（日期：年 1–9999 夹取，月/日循环并收敛月末；时间：时/分/秒/毫秒循环） | 前一天 / 后一天循环 |
| `Enter` / `Esc` | 提交 / 还原进入编辑前的值 | 同左 |
| `Ctrl+A` `C` `X` `V` | 全选 / 复制 / 剪切 / 粘贴（粘贴经 `SetValue` 解析） | 同左 |
| `Tab` | 交给 VCL 切换焦点 | 同左 |

鼠标：左键点击进入编辑态（日期/时间同时定位到点击的槽位）；右键在日期/时间/星期上弹出对应分段菜单。
鼠标悬停时高亮当前分段，并在右上角显示分段徽标（如“年”“毫秒”“星期”）。

> 四个可视控件的发布属性 `ReadOnly: Boolean`（默认 `False`）为 `True` 时：上表所有会改值的按键
> 与右键菜单全部失效（仅保留 `Ctrl+C` 复制与 `Tab` 切换焦点），鼠标点击只获取焦点，
> 行内编辑的 `BeginEdit` 也无效；代码赋值（`Value` / `SetValue` / `Text`，日期/时间/星期的 `Clear`、
> `AsDate` / `AsTime` / `DayOfWeek` 等）不受影响，并会按值变化正常触发 `OnChange`。

### 右键菜单自定义（日期 / 星期 / 时间）

三个带分段菜单的控件都把数值预设项与清零项做成了**发布属性**，全部可在设计期通过对象观察器配置：

| 控件 | 数值预设集合属性 | 单项类型与范围 | 清零开关 |
|---|---|---|---|
| `TStDateEdit` | `YearMenuItems`、`MonthMenuItems`、`DayMenuItems` | `TStIntMenuItem.Value: Integer`；年 1–9999、月 1–12、日 1–31 | `ShowClear`、`ShowClearAll` |
| `TStWeekEdit` | `WeekMenuItems` | `TStIntMenuItem.Value: Integer`；1–7（1 = 星期一 … 7 = 星期日） | `ShowClear` |
| `TStTimeEdit` | `HourMenuItems`、`MinuteMenuItems`、`SecondMenuItems`、`MillisecondMenuItems` | `TStIntMenuItem.Value: Integer`；时 0–23、分/秒 0–59、毫秒 0–999 | `ShowClear`、`ShowClearAll` |

- **只能填整数**：集合项只发布 `Value: Integer`，对象观察器里只能输入整数；超出该段合法范围时
  自动收敛到最近边界（例如月份填 `13` 变 `12`、毫秒填 `-1` 变 `0`）。
- **留空 = 使用内置列表**：集合为空时保持原有动态菜单（年份“今年−10 ~ 今年+5”、日期按当月天数、
  时间预设值、星期固定星期一至星期日），且集合内容不会写入 DFM；一旦添加了项，该段菜单只显示
  自定义列表，顺序即添加（或插入）顺序。自定义“日”列表仍按当前年月过滤，如 2 月里的 `30`、`31`
  不显示。
- **当前值加粗**：自定义列表中与当前段值相同的项以粗体显示（星期控件同样如此）。
- **清零 / 全部清零的处理**：清零是动作而不是数值，不放进整数集合，由控件在菜单底部按开关自动追加。
  `ShowClear` 控制 `清零`（日期/时间只清当前段，星期为清空），`ShowClearAll` 控制 `全部清零`
  （日期/时间），默认均为 `True`；隐藏后对应项不出现，两项都隐藏时前面的分隔符也不显示。
  星期控件只有星期一个字段，`清零` 即清空全部，因此只提供 `ShowClear`。
- **运行时示例**：

```pascal
// 日期：年份只保留三年，并隐藏“清零”
StDateEdit1.YearMenuItems.Clear;
StDateEdit1.YearMenuItems.Add.Value := 2026;
StDateEdit1.YearMenuItems.Add.Value := 2027;
StDateEdit1.YearMenuItems.Add.Value := 2028;
StDateEdit1.ShowClear := False;

// 时间：小时只保留 9、12、18
StTimeEdit1.HourMenuItems.Add.Value := 9;
StTimeEdit1.HourMenuItems.Add.Value := 12;
StTimeEdit1.HourMenuItems.Add.Value := 18;

// 星期：只保留工作日，并隐藏清零
StWeekEdit1.WeekMenuItems.Add.Value := 1;
StWeekEdit1.WeekMenuItems.Add.Value := 2;
StWeekEdit1.WeekMenuItems.Add.Value := 3;
StWeekEdit1.WeekMenuItems.Add.Value := 4;
StWeekEdit1.WeekMenuItems.Add.Value := 5;
StWeekEdit1.ShowClear := False;
```

- **设计期操作**：在对象观察器中展开 `YearMenuItems` 等属性，点击 **Add** 新增一项，把 `Value`
  改成所需整数即可；删除项或清空集合后恢复内置列表。
- **`TInlineEdit` 的右键菜单**：通过 `MenuItems` 集合属性配置（默认已内置撤销/剪切/复制/粘贴/删除/全选、
  分隔线、插入日期/时间/日期时间、常用目录子菜单、清空），常用目录列表用 `DirectoryItems` 配置；
  仍可用 `OnMenuItemClick` 接管菜单项行为，或赋 `PopupMenu` / `OnLabelContext` 完全替换内置菜单。

---

## 多版本同源设计

- **源码只在根目录存一份**，`.pas` 全部为纯 ASCII（英文注释），在任意 Windows 代码页下都能被
  D7 与新版 Delphi 正确读取；中文界面字符串集中在 `StConsts.pas`：
  - `RTLVersion >= 20.0`（Delphi 2009+）：使用 Unicode 码点字面量（如 `#$5E74` = 年）；
  - 否则（Delphi 7 / 2007）：使用 GBK（CP936）字节字面量（如 `#$C4#$EA` = 年）。
- **条件编译点**：
  - 单元引用：`RTLVersion >= 23.0`（XE2+）使用 `Winapi.Windows` / `Vcl.Controls` 等命名空间单元，
    旧版使用 `Windows` / `Controls`；因此新版 `dcc32` 无需额外 `-NS` 参数即可直接编译（Toast 三个单元同样如此）；
  - `OnMouseEnter` / `OnMouseLeave` 发布属性：`RTLVersion >= 18.0`（Delphi 2006+）才发布，D7 自动省略；
  - Toast 定时器 ID 类型按版本区分（`UINT_PTR` / `UINT`）；
  - 时间控件预设值使用 `SetLength` + 逐项赋值，不使用 D7 不支持的动态数组字面量；`TInlineEdit.Alignment` 在 D7 用 `GetWindowLong` / `SetWindowLong` 设置编辑框样式。
- **包目录分离**：`packages/Delphi7`、`packages/Delphi2007`、`packages/Delphi10.3`、`packages/Delphi13`
  各自拥有独立的包工程与 `build.bat`，通过 `..\..\*.pas` 引用根目录源码；编译产物留在各自目录，互不干扰。
  其中 Delphi 13 的包名为 `StControlsRun_13` / `StControlsDsgn_13`（带版本后缀，避免与 Delphi 7 等版本的
  同名 BPL 在 PATH 中相互遮蔽），其余版本沿用 `StControlsRun` / `StControlsDsgn`。

---

## 图标资源

五个 24×24 16 色位图由 `gen_bmp.py` 生成（`clock.bmp` 时钟、`date.bmp` 日历、
`week.bmp` 星期条、`edit.bmp` 编辑标签、`toast.bmp` 通知气泡），再由资源脚本 `icons.rc`
编译为 `icons.res`：

```bat
python gen_bmp.py
brcc32 icons.rc
```

`icons.rc` 的资源名必须与组件类名大写一致：`TSTDATEEDIT`、`TSTWEEKEDIT`、`TSTTIMEEDIT`、`TINLINEEDIT`、`TSTTOAST`。

---

## 常见问题

- **能否把 A 版本编译的 `.bpl` 拷到 B 版本使用？** 不能。Delphi 各版本的包格式不兼容，请用对应
  `packages/<版本>/` 重新编译。
- **运行时包链接还是静态链接？** 安装设计期包后，把控件拖到窗体时 IDE 会提示加入
  运行时包（Delphi 13 为 `StControlsRun_13`，其余版本为 `StControlsRun`）；发布程序时随附对应 `.bpl`
  或改为静态链接均可。
- **还能同时安装原来的 StToastPack 吗？** 不能。StToastPack 的功能已全部合并进 StControls
  （`StToastTypes.pas`、`StToastCore.pas`、`StToastManager.pas`）并做过增强；旧包与本包存在同名单元，
  同时安装会导致重复注册或路径冲突。请先卸载旧的 StToast 设计期包并移除旧
  `StToastPack_*.bpl` / `.dcp`，再安装 StControls。
- **Delphi 13 安装设计期包报错 `Cannot load package 'StControlsDsgn_13'. It contains unit 'StControlsReg', which is also contained in package '...'`？**
  同一台机器上注册了两个都包含 `StControlsReg` 等单元的 Delphi 13 包：例如合并前的旧 `StControlsDsgn_13.bpl`
  与当前包，或者旧的不带后缀的 `StControlsDsgn.bpl` 与新包同时存在。关闭 Delphi 13，运行
  `packages\Delphi13\cleanup_old_registration.bat`（清理不带后缀的旧包注册/文件与 `Disabled Packages` 残留），
  再把当前的 `StControlsRun_13.bpl`、`StControlsDsgn_13.bpl` 覆盖到
  `C:/Users/Public/Documents/Embarcadero/Studio/37.0/Bpl`（旧 `_13` 包同名，覆盖即替换），
  重新打开 IDE 即可；当前包名统一带 `_13` 后缀，不再与 Delphi 7 等版本的 `StControlsDsgn.bpl` / `StControlsRun.bpl` 冲突。
- **安装或启动 Delphi 13 报 `Access violation at address 400026E1 in module 'bds.exe' ... Read of address 00000010`（`Can't load package ...`）？**
  可能由两个原因引起，当前版本均已修复：
  1. 早期 `StToastManager.pas` 在 `initialization` 中执行 `StToast := TStToast.Create(nil)`（内部创建 `TFont`），
     设计期包在 IDE 内加载时会在 IDE 进程里创建 VCL 对象导致访问违例；现已改为由 `ToastManager` 懒创建；
  2. 早期 D13 包不带版本后缀，运行时包 `StControlsRun.bpl` 与 Delphi 7 装在 `Projects\Bpl` 下的同名 BPL 冲突，
     D13 设计期包按名称加载依赖时被 PATH 中靠前的 D7 版 BPL 遮蔽；现 D13 包统一为 `StControlsRun_13` / `StControlsDsgn_13`。
  另：加载失败后 IDE 会把该包写入 `HKCU\Software\Embarcadero\BDS\37.0\Disabled Packages`，导致之后启动直接跳过。
  处理：更新到最新源码重新编译安装；如仍装过旧的不带后缀包，先运行 `packages\Delphi13\cleanup_old_registration.bat`
  （会移除不带后缀的旧注册与 `Disabled Packages` 残留，并把旧文件备份到 `%TEMP%`）。
- **为什么星期控件的 `Value` 是数字字符串？** 便于 DFM 持久化与跨版本传递（`'0'`–`'7'` 为纯 ASCII）；
  界面显示请读取 `DisplayText` / `DayName`，代码中也可直接读写 `DayOfWeek: Integer`。
- **为什么组件面板顺序不是“日期、星期、时间、编辑框、Toast”？** Delphi 7 会把组件面板各页的顺序
  缓存在注册表 `HKCU\Software\Borland\Delphi\7.0\Palette`（值名 `StControls`）。若之前装过
  旧版包，IDE 会沿用旧顺序并把新增控件追加到末尾，不会按 `RegisterComponents` 的新顺序重排。
  解决：关闭 Delphi 7，删除该 `StControls` 值（或改为
  `StDateEdit.TStDateEdit;StWeekEdit.TStWeekEdit;StTimeEdit.TStTimeEdit;InlineEdit_vcl.TInlineEdit;StToastManager.TStToast;`），
  再启动 IDE 即按注册顺序显示。全新安装无需处理。
- **有完整的使用示例吗？** 有，两套任选。[`Demo/`](Demo/README.md) 是纯代码构建窗体的完整示例工程，
  按“日期 / 星期 / 时间 / 行内编辑 / Toast”五个页签演示全部属性、方法、事件与全局函数，
  并内置 `--selftest` 自检（210 项断言，D7 与 D13 均全部通过）；[`DemoDFM/`](DemoDFM/README.md)
  界面与覆盖范围相同，但全部控件与组件在 `.dfm` 中设计期声明、运行期不创建组件、属性均在代码中赋值或修改
  （219 项自检断言，D7 与 D13 均全部通过）。
- **自动测试**：仓库发布前使用独立测试程序在 Delphi 7 与 Delphi 13 上分别运行同一套
  482 项断言（覆盖日期联动、闰年、菜单条目与点击、自定义菜单集合与越界收敛、`ShowClear` /
  `ShowClearAll` 开关、星期选择、时间预设、行内编辑提交/取消、`ReadOnly` 只读行为、
  `Text` 跟随 `Name`、DFM 流持久化、绘制与命中测试，以及新增的 `OnChange`、`AsDate` / `AsTime` /
  `AsMilliseconds`、`Hour` 等分段属性、`Clear` / `SetToday` / `SetNow` / `SetTime` / `StepSegment`、
  `DayOfWeek` 写入、`Alignment`，Toast 的进度条、暂停、换行、左右键与关闭按钮、重复合并、
  `MaxCount` 淘汰、各定位与固定坐标、`CloseAll` / 事件通知、全局函数与释放清理），两个版本均全部通过。

---

## 许可

[MIT License](LICENSE)。可自由用于商业与非商业项目。
