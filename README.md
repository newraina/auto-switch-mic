# auto-switch-mic

macOS 菜单栏应用，自动将默认麦克风切换到指定设备（默认 DJI Mic Mini）。

通过监听 CoreAudio 设备变更事件，在目标设备接入或默认输入被切换时自动切回，无需轮询，CPU 占用为零。

## 功能

- 菜单栏常驻麦克风图标，图标状态反映当前工作状态
- 点击菜单可查看当前输入设备、启用/停用自动切换、选择目标麦克风
- 开机自动启动（通过 SMAppService，可在系统设置 > 登录项中查看）
- 配置自动保存，重启后恢复

## 编译

```bash
make
```

## 使用

```bash
open AutoSwitchMic.app
```

程序启动后会在菜单栏显示麦克风图标，点击即可配置目标设备和开关。

## 安装到 /Applications

```bash
make install
```
