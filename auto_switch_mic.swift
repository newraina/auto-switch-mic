import CoreAudio
import Foundation

let target = "Wireless Mic Rx"

func switchToTarget() {
    var propAddr = AudioObjectPropertyAddress(
        mSelector: kAudioHardwarePropertyDevices,
        mScope: kAudioObjectPropertyScopeGlobal,
        mElement: kAudioObjectPropertyElementMain
    )
    var dataSize: UInt32 = 0
    AudioObjectGetPropertyDataSize(AudioObjectID(kAudioObjectSystemObject), &propAddr, 0, nil, &dataSize)
    let count = Int(dataSize) / MemoryLayout<AudioDeviceID>.size
    var devices = [AudioDeviceID](repeating: 0, count: count)
    AudioObjectGetPropertyData(AudioObjectID(kAudioObjectSystemObject), &propAddr, 0, nil, &dataSize, &devices)

    // 先检查当前默认输入设备
    var defaultAddr = AudioObjectPropertyAddress(
        mSelector: kAudioHardwarePropertyDefaultInputDevice,
        mScope: kAudioObjectPropertyScopeGlobal,
        mElement: kAudioObjectPropertyElementMain
    )
    var currentDevice: AudioDeviceID = 0
    var currentSize = UInt32(MemoryLayout<AudioDeviceID>.size)
    AudioObjectGetPropertyData(AudioObjectID(kAudioObjectSystemObject), &defaultAddr, 0, nil, &currentSize, &currentDevice)

    for device in devices {
        var nameAddr = AudioObjectPropertyAddress(
            mSelector: kAudioDevicePropertyDeviceNameCFString,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: kAudioObjectPropertyElementMain
        )
        var name: CFString = "" as CFString
        var size = UInt32(MemoryLayout<CFString>.size)
        AudioObjectGetPropertyData(device, &nameAddr, 0, nil, &size, &name)

        if (name as String).contains(target) {
            if device == currentDevice {
                NSLog("Already using: \(name)")
                return
            }
            var id = device
            AudioObjectSetPropertyData(
                AudioObjectID(kAudioObjectSystemObject),
                &defaultAddr, 0, nil,
                UInt32(MemoryLayout<AudioDeviceID>.size), &id
            )
            NSLog("Switched input to: \(name)")
            return
        }
    }
}

// 监听设备列表变化（插拔事件）
var listAddr = AudioObjectPropertyAddress(
    mSelector: kAudioHardwarePropertyDevices,
    mScope: kAudioObjectPropertyScopeGlobal,
    mElement: kAudioObjectPropertyElementMain
)

AudioObjectAddPropertyListenerBlock(
    AudioObjectID(kAudioObjectSystemObject),
    &listAddr,
    nil
) { _, _ in
    switchToTarget()
}

// 监听默认输入设备变化（被其他程序或系统切换时自动切回）
var defaultInputAddr = AudioObjectPropertyAddress(
    mSelector: kAudioHardwarePropertyDefaultInputDevice,
    mScope: kAudioObjectPropertyScopeGlobal,
    mElement: kAudioObjectPropertyElementMain
)

AudioObjectAddPropertyListenerBlock(
    AudioObjectID(kAudioObjectSystemObject),
    &defaultInputAddr,
    nil
) { _, _ in
    switchToTarget()
}

// 启动时也执行一次
switchToTarget()

NSLog("auto_switch_mic running, watching for: \(target)")

// 保持运行
RunLoop.current.run()
