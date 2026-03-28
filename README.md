# 桌面小组件 (Desktop Widget)

## 功能特性

- ✅ **实时时钟** - 显示当前时间和日期
- ✅ **天气预报** - 使用 Open-Meteo API 获取实时天气（无需 API Key）
- ✅ **透明度调节** - 10-100% 透明度可调
- ✅ **拖动移动** - 点击任意位置拖动
- ✅ **调整大小** - 拖动右下角调整尺寸
- ✅ **主题颜色** - 自定义主题色
- ✅ **倒计时** - 设置事件倒计时
- ✅ **倒数日** - 记录重要日期
- ✅ **置底显示** - 始终在其他窗口下方

## 使用说明

### 启动程序
- 双击 `DesktopWidgetQt.exe` 或 `启动.bat`

### 基本操作
| 操作 | 说明 |
|------|------|
| 右键点击 | 打开设置菜单 |
| 拖动任意位置 | 移动窗口 |
| 拖动右下角 | 调整大小 |
| 双击窗口 | 显示设置信息 |

### 菜单选项
- 🎨 **Change Theme Color** - 更改主题颜色
- 👁️ **Change Transparency** - 调节透明度 (10-100)
- ⏱️ **Set Countdown** - 设置倒计时事件
- 📅 **Set Important Date** - 设置倒数日
- ⚙️ **Settings** - 查看当前设置
- ❌ **Exit** - 退出程序

### 倒计时设置
1. 右键 → Set Countdown
2. 输入事件名称（如："生日"、"新年"）
3. 输入目标时间（格式：YYYY-MM-DD HH:MM，如 2026-12-31 23:59）

### 倒数日设置
1. 右键 → Set Important Date
2. 输入日期名称（如："纪念日"、"考试日"）
3. 输入日期（格式：YYYY-MM-DD，如 2026-06-01）

## 文件结构

```
E:\jrzq\desktop\
├── DesktopWidgetQt.exe      # 主程序
├── 启动.bat                 # 启动脚本
├── Qt6Core.dll              # Qt 核心库
├── Qt6Gui.dll               # Qt GUI 库
├── Qt6Widgets.dll           # Qt 控件库
├── Qt6Network.dll           # Qt 网络库
├── Qt6Svg.dll               # Qt SVG 库
├── platforms/               # 平台插件
├── imageformats/            # 图片格式插件
├── iconengines/             # 图标引擎
├── networkinformation/      # 网络信息插件
├── tls/                     # TLS/SSL 插件
└── translations/            # 翻译文件
```

## 技术说明

- **框架**: Qt 6.10.2 + C++17
- **天气 API**: Open-Meteo (免费，无需 API Key)
- **编译器**: MinGW-w64 13.1.0
- **系统**: Windows 10/11 64位

## 天气数据说明

默认显示北京天气（39.9042°N, 116.4074°E）。
如需更改城市位置，请修改源代码中的 `lat` 和 `lon` 坐标。

## 故障排除

### 程序无法启动
1. 确保所有 DLL 文件在同一目录
2. 检查 Windows Defender 是否拦截
3. 右键 → 以管理员身份运行

### 天气显示"offline"
- 检查网络连接
- Open-Meteo 服务可能暂时不可用（每 10 分钟自动重试）

### 找不到窗口
- 窗口默认在底层（其他窗口下方）
- 尝试最小化其他窗口
- 按任务栏图标切换

## 编译说明

如需重新编译：
```powershell
cd DesktopWidgetQt
$env:Path = "D:/jrzq/qt/Tools/mingw1310_64\bin;" + $env:Path
qmake DesktopWidgetQt.pro
mingw32-make
windeployqt release/DesktopWidgetQt.exe
```

## 保存位置

程序设置保存在：
`%APPDATA%\DesktopWidget\Settings.ini`

---

**Made with Qt 6 & C++** ❤️
