# Bluetooth Volume Boost v1.9

[English](#english) | [中文](#中文)

---

## English

KernelSU/Magisk module: Bluetooth volume unlock + Hi-Res audio support with optimized speaker output.

### Features

**Volume Control**
- 150-step fine volume control
- Disable Bluetooth absolute volume (independent phone/BT device volume)
- Bypass safe media volume warning
- Attempt to disable LowPerfMode (RedMagic auto-gain feature)

**Optimized Audio Architecture**
- Speaker: 48kHz native output (no unnecessary resampling)
- Hi-Res players (HiBy, UAPP): up to 384kHz via direct_pcm
- USB DAC: up to 384kHz direct output
- Wired headphones: up to 192kHz Hi-Res
- Bluetooth A2DP: up to 192kHz (LDAC/LHDC)

**Bluetooth Codec Support**
- LDAC, LHDC v5, aptX HD, aptX Adaptive
- SBC high bitrate mode
- A2DP Offload optimization
- AAC VBR frame control

### Audio Flow

```
App Audio
    ↓
┌───────────────────────────────────────────┐
│ Regular Apps (YouTube, etc.)              │
│ → deep_buffer (48kHz) → Speaker (48kHz)   │  ← No resampling!
├───────────────────────────────────────────┤
│ Hi-Res Players (HiBy, UAPP)               │
│ → direct_pcm (384kHz) → USB DAC (384kHz)  │  ← Bit-perfect!
│ → direct_pcm (192kHz) → Wired (192kHz)    │
│ → direct_pcm (96kHz) → BT LDAC (96kHz)    │
└───────────────────────────────────────────┘
```

### Installation

1. Install module via KernelSU or Magisk
2. Reboot device
3. For Bluetooth: Set phone volume to max, adjust volume on BT device

### Compatibility

- Android 10+
- KernelSU / Magisk
- Tested: NX729J (RedMagic 8 Pro), Qualcomm Kalama (SM8550)

### Notes

- Enable DTS audio effect when using speaker (avoids LowPerfMode noise)
- Hi-Res playback requires apps that support direct_pcm output (HiBy, UAPP, Neutron, etc.)

---

## 中文

KernelSU/Magisk 模块：蓝牙音量解锁 + Hi-Res 音频支持，优化喇叭输出。

### 功能

**音量控制**
- 150 级音量精细控制
- 禁用蓝牙绝对音量（手机和蓝牙设备音量独立控制）
- 绕过安全音量警告
- 尝试禁用 LowPerfMode（红魔自动增益功能）

**优化的音频架构**
- 喇叭：48kHz 原生输出（无需降采样）
- Hi-Res 播放器（海贝、UAPP）：通过 direct_pcm 支持 384kHz
- USB DAC：支持 384kHz 直通
- 有线耳机：支持 192kHz Hi-Res
- 蓝牙 A2DP：支持 192kHz（LDAC/LHDC）

**蓝牙编解码器支持**
- LDAC, LHDC v5, aptX HD, aptX Adaptive
- SBC 高比特率模式
- A2DP Offload 优化

### 音频流程

```
App 音频
    ↓
┌───────────────────────────────────────────┐
│ 普通 App（YouTube 等）                     │
│ → deep_buffer (48kHz) → 喇叭 (48kHz)      │  ← 无需降采样！
├───────────────────────────────────────────┤
│ Hi-Res 播放器（海贝、UAPP）                │
│ → direct_pcm (384kHz) → USB DAC (384kHz)  │  ← 比特完美！
│ → direct_pcm (192kHz) → 有线耳机 (192kHz) │
│ → direct_pcm (96kHz) → 蓝牙 LDAC (96kHz)  │
└───────────────────────────────────────────┘
```

### 安装

1. 通过 KernelSU 或 Magisk 安装模块
2. 重启设备
3. 蓝牙使用：手机音量调到最大，用蓝牙设备调节音量

### 兼容性

- Android 10+
- KernelSU / Magisk
- 已测试：NX729J (红魔8 Pro), Qualcomm Kalama (SM8550)

### 注意事项

- 喇叭播放建议开启 DTS 音效（避免 LowPerfMode 导致的底噪）
- Hi-Res 播放需要支持 direct_pcm 输出的 App（海贝、UAPP、Neutron 等）

---

## License

MIT
