# auto-switch-mic

macOS 下自动将默认麦克风切换到 DJI Mic Mini（Wireless Mic Rx）的小工具。

通过监听 CoreAudio 设备变更事件，在接收器接入时自动切换，无需轮询，CPU 占用为零。

## 编译

```bash
swiftc auto_switch_mic.swift -framework CoreAudio -o auto_switch_mic
```

## 使用

直接运行：

```bash
./auto_switch_mic
```

如需切换到其他设备，修改源码中的 `target` 变量即可。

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
