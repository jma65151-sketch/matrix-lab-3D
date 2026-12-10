# 三维矩阵实验室（Matrix Lab 3D）

一个矩阵可视化的教学工具：三维线性代数互动应用。拖动画面旋转坐标系，观察行列式、矩阵乘法、线性方程组、向量空间、特征向量、相似变换、施密特正交化、初等变换和二次型。九个标签页可改矩阵元素、拖动画进度，canvas 绘制三维基向量/列向量与平行六面体。

## 下载

到本仓库的 **Releases** 页面下载 v1.0：

- **Android APK**（`三维矩阵实验室.apk`，21,380 字节）：Android 8.0（API 26）以上可直接安装，debug 签名。
- **Windows x64 安装包**（`三维矩阵实验室-Setup-x64.exe`，115,970,427 字节，约 111 MB）：双击安装到 Program Files，创建桌面/开始菜单快捷方式与卸载项。安装包未签名，Windows SmartScreen 可能拦截，点「更多信息 → 仍要运行」即可。

## 源码结构

- `index.html` — 应用本体：单个 HTML 文件，CSS/JS 全部内联，无外部资源、无网络请求，纯离线运行。打包版在原页面外加了可见加载提示与 window error / unhandledrejection 报错浮层，出错时显示到屏幕上而不是白屏。Android 与 Windows 版共用这一份页面（Windows 的 `windows/app/index.html` 与根目录 `index.html` 相同，故不重复入库，构建时复制过去即可）。
- `android/` — 安卓壳：单个 `MainActivity`，用 WebView 加载打包进 assets 的 `www/index.html`，全屏沉浸。包名 `com.majx.matrixlab3d`，v1.0（versionCode 1）。
- `windows/` — Electron 45.7.0 主进程（`app/main.js`、`app/package.json`）与 NSIS 安装脚本 `installer.nsi`。

## 构建

### APK

1. 把 `index.html` 放进 `android/assets/www/`。
2. 工具链：JDK 17 + Android SDK platform 34 / build-tools 34。
3. 手工流水线：`aapt2 compile/link`（带 `-A assets`）→ `javac -encoding UTF-8` → `d8` → 把 `classes.dex` 塞进 apk → `zipalign` → `apksigner sign`。图标为 `android/res/mipmap-*/ic_launcher.png`（二进制，未随源码入库，需自备）。

### Windows

1. 把根目录 `index.html` 复制为 `windows/app/index.html`。
2. 用 @electron/packager 打 win32-x64 目录。
3. 用 makensis 编译 `windows/installer.nsi` 生成安装程序。

## 注意事项

- **不要外链脚本**：从 `file://` 加载外链 `<script type="module">` 会被 Android WebView 以 CORS 为由拦截，页面一片黑。本应用 JS/CSS 本就是单文件内联，保持这样即可。
- APK 与 exe 均为二进制，未随源码放在仓库里，只在 Releases 中发布。
