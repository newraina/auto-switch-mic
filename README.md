# auto-switch-mic

macOS 菜单栏应用，自动将默认麦克风切换到指定设备（默认 DJI Mic Mini）。

通过监听 CoreAudio 设备变更事件，在目标设备接入或默认输入被切换时自动切回，无需轮询，CPU 占用为零。

## 功能

- 菜单栏常驻麦克风图标，图标状态反映当前工作状态
- 点击菜单可查看当前输入设备、启用/停用自动切换、选择目标麦克风
- 配置自动保存，重启后恢复

## 编译

```bash
swiftc auto_switch_mic.swift -framework AppKit -framework CoreAudio -o auto_switch_mic
```

## 使用

直接运行：

```bash
./auto_switch_mic
```

程序启动后会在菜单栏显示麦克风图标，点击即可配置目标设备和开关。

## 开机自启

将 plist 文件放到 `~/Library/LaunchAgents/`：

```bash
cp com.auto-switch-mic.plist ~/Library/LaunchAgents/
launchctl load ~/Library/LaunchAgents/com.auto-switch-mic.plist
```

停止服务：

```bash
launchctl unload ~/Library/LaunchAgents/com.auto-switch-mic.plist
```

查看日志：

```bash
cat /tmp/auto-switch-mic.log
```
