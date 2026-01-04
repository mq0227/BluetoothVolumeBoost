# Bluetooth Volume Boost v1.8

[English](#english) | [中文](#中文)

---

## English

KernelSU/Magisk module: Bluetooth volume unlock + 192kHz Hi-Res audio support.

### Features

**Volume Control**
- 150-step fine volume control
- Disable Bluetooth absolute volume (independent phone/BT device volume)
- Bypass safe media volume warning
- Attempt to disable LowPerfMode (RedMagic auto-gain feature)

**Hi-Res Audio (192kHz)**
- Local audio sample rate up to 192kHz
- High-quality resampler (VHQ: 194dB stopband, 520 half-length)
- USB DAC support up to 384kHz direct output
- Wired headphones support 192kHz Hi-Res

**Bluetooth Codec Support**
- LDAC, LHDC v5, aptX HD, aptX Adaptive
- SBC high bitrate mode
- A2DP Offload optimization
- AAC VBR frame control

**USB Audio Optimization**
- USB transfer period optimization (2ms)
- Reduced DAC jitter

### Audio Flow

```
App Audio (any sample rate)
         ↓
AudioFlinger (192kHz mixing)
         ↓
┌──────────┬──────────┬──────────┐
│          │          │          │
Speaker   BT A2DP   USB DAC   Wired
(48kHz)   (96kHz)   (384kHz)  (192kHz)
```

### Use Cases

- Bluetooth volume too low when connected to car audio
- Need finer volume control
- USB DAC Hi-Res playback
- Wired headphone high-resolution audio

### Installation

1. Install module via KernelSU or Magisk
2. Reboot device
3. For Bluetooth: Set phone volume to max, adjust volume on BT device

### Technical Details

**Modified Files**
- `/vendor/etc/audio_policy_volumes.xml`
- `/vendor/etc/audio/sku_kalama_qssi/audio_policy_configuration.xml`

**System Properties**
- `ro.config.media_vol_steps=150` - 150-step volume
- `persist.bluetooth.disableabsvol=true` - Disable BT absolute volume
- `audio.safemedia.bypass=true` - Bypass safe volume
- `ro.audio.resampler.psd.enable_at_samplerate=192000` - 192kHz resampling

### Compatibility

- Android 10+
- KernelSU / Magisk
- Tested: NX729J (RedMagic 8/8s Pro), Qualcomm Kalama (SM8550)

### Notes

- Enable DTS audio effect when using speaker (avoids LowPerfMode noise)
- May conflict with other audio modules

---

## 中文

KernelSU/Magisk 模块：蓝牙音量解锁 + 192kHz Hi-Res 音频支持。

### 功能

**音量控制**
- 150 级音量精细控制
- 禁用蓝牙绝对音量（手机和蓝牙设备音量独立控制）
- 绕过安全音量警告
- 尝试禁用 LowPerfMode（红魔自动增益功能）

**高清音频 (192kHz)**
- 本地音频采样率支持 192kHz
- 高质量重采样器 (VHQ: 194dB stopband, 520 half-length)
- USB DAC 支持 384kHz 直通
- 有线耳机支持 192kHz Hi-Res

**蓝牙编解码器支持**
- LDAC, LHDC v5, aptX HD, aptX Adaptive
- SBC 高比特率模式
- A2DP Offload 优化
- AAC VBR 帧控制

**USB 音频优化**
- USB 传输周期优化 (2ms)
- 减少 DAC 抖动

### 音频流程

```
App 音频 (任意采样率)
         ↓
AudioFlinger (192kHz 混音)
         ↓
┌──────────┬──────────┬──────────┐
│          │          │          │
喇叭      蓝牙A2DP   USB DAC   有线耳机
(48kHz)   (96kHz)   (384kHz)  (192kHz)
```

### 适用场景

- 蓝牙连接汽车音响时音量不足
- 需要更精细的音量控制
- USB DAC Hi-Res 播放
- 有线耳机高清音频

### 安装

1. 通过 KernelSU 或 Magisk 安装模块
2. 重启设备
3. 蓝牙使用：手机音量调到最大，用蓝牙设备调节音量

### 技术说明

**修改的文件**
- `/vendor/etc/audio_policy_volumes.xml`
- `/vendor/etc/audio/sku_kalama_qssi/audio_policy_configuration.xml`

**System Properties**
- `ro.config.media_vol_steps=150` - 150 级音量
- `persist.bluetooth.disableabsvol=true` - 禁用蓝牙绝对音量
- `audio.safemedia.bypass=true` - 绕过安全音量
- `ro.audio.resampler.psd.enable_at_samplerate=192000` - 192kHz 采样

### 兼容性

- Android 10+
- KernelSU / Magisk
- 已测试：NX729J (红魔8/8s Pro), Qualcomm Kalama (SM8550)

### 注意事项

- 喇叭播放建议开启 DTS 音效（避免 LowPerfMode 导致的底噪）
- 与其他音频模块可能存在冲突

---

## License

MIT
