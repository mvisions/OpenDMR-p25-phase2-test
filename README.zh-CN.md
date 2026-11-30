# OpenDMR P25 Phase 2 —— 测试版本

适用于 Baofeng DM-32/DM-32UV 的实验性固件。

> **重要警告**
>
> 这是非官方、实验性且不提供支持的软件，按“现状”提供，不作任何保证。
> 作者和贡献者不对设备变砖、校准丢失、频道或配置丢失、数据丢失、音频故障、
> 设备损坏或安装后产生的任何其他问题负责。
>
> 只有在完全接受所有风险的情况下才可以安装。请勿将此版本用于紧急或关键通信。

## 安装前

1. 确认设备是兼容的 Baofeng DM-32/DM-32UV。
2. 阅读对应型号的编程器和恢复说明。
3. 完整备份原厂固件。
4. 备份频道、区域、联系人、校准数据和 CPS 设置。
5. 将备份保存到设备之外，并确认可以恢复。
6. 使用电量充足的电池，不要中断电源、数据线或写入过程。
7. 未经设备所有者明确许可，不要更新他人的设备。

只能使用与设备型号匹配的更新工具和流程。本仓库不能替代厂商或编程器说明。

## 固件文件

DM-32UV 常规升级流程使用：

```text
firmware/opendmr_BFUV32.bin
```

同时提供不含封装头的二进制文件：

```text
firmware/opendmr.bin
```

安装前请校验 SHA-256：

```text
47c1f68cf02032a61acb289bfcb9fe661cc42a21d32cfd9da62a3b4196001f46  firmware/opendmr_BFUV32.bin
8451212a30b187b94ec489c31cbaed5e981994803a89801c0e3464f0fd9a9733  firmware/opendmr.bin
```

版本：`v0.10.2-p25-phase2-rc1`

## Phase 2 完成的内容

本版本包含隔离的、实验性的 P25 Phase 2 接收架构：

- 通过 `IDEN_UP_TDMA` 跟踪 TDMA 频率计划。
- 使用 Golay 校正解码 ISCH。
- 超帧同步。
- 准备差分 H-DQPSK 支持。
- 子帧提取和 slot type 分类。
- 分离 voice、MAC、PTT、END、IDLE 和 signaling。
- Group grant 及 grant 更新。
- 按 slot 和 talkgroup 管理 TDMA 呼叫状态。
- 解析 Network Status Broadcast。
- 网络身份和 PN44 初始状态处理。
- PN44 加扰和解扰。
- 参数化 trellis 解码。
- 六位符号 Reed-Solomon 适配器。
- 使用外部表的 deinterleaver。
- 可配置的 MAC 流程：

```text
dibits -> PN44 解扰 -> deinterleave -> trellis
       -> Reed-Solomon 符号 -> MAC 打包
```

没有凭空固定 Phase 2 的具体几何参数。必须通过有效的无线电捕获或可靠规范确认
同步、交织、PN 偏移和 FEC 几何参数后，才能确认硬件接收。

## 必须保持正常的功能

测试时请确认以下功能仍然正常：

- FM 广播和普通 FM。
- DMR。
- P25 Phase 1。
- P25 Phase 1 Trunking。
- 原有发射功能。
- 已保存的频道、区域和配置。

P25 Phase 2 发射功能未启用。

## 如何反馈

请在仓库中创建 Issue，并尽可能填写：

```text
设备型号：
固件版本：
测试日期：
国家/城市：
模式：FM / DMR / P25 Phase 1 / P25 Trunk / P25 Phase 2
频率：
NAC：
WACN：
System ID：
Talkgroup：
结果：
FM 是否正常：
DMR 是否正常：
P25 Phase 1 是否正常：
频道或设置是否丢失：
是否重启或死机：
```

屏幕截图、设备照片、完整视频、升级视频、编程器日志、RF/IQ 捕获以及固件
SHA-256 都非常有帮助。请不要公开序列号、密钥、个人信息或私有配置备份。

本项目不是 Baofeng 官方固件。
