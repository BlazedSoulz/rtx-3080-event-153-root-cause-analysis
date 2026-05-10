# Diagnostic Timeline

## Phase 1: Initial Failure

The system was stable for nearly five years before gaming workloads began causing black-screen crashes and system freezes.

Initial symptoms included black screen with audio, frozen system state, `nvlddmkm Event ID 153`, `DXGI_ERROR_DEVICE_REMOVED`, and crashes during game launch or early gameplay.

## Phase 2: Driver Isolation

Multiple NVIDIA drivers were tested after clean installation using DDU.

Drivers tested included 566.14, 591.86, 595.79, and 596.02 Hotfix.

Result: Some driver versions appeared temporarily more stable, especially 591.86, but crashes eventually persisted.

## Phase 3: Windows and OS Configuration

The system was repaired and later moved from Windows 11 to a clean Windows 10 installation.

Actions performed:

- Windows repair/in-place upgrade
- Clean Windows 10 installation
- Windows updates checked
- `sfc /scannow` performed
- Fast Startup disabled
- MPO disabled
- HAGS disabled
- Windowed optimizations disabled
- TDR delay values adjusted

Result: Crashes persisted across both Windows 11 and Windows 10.

## Phase 4: BIOS and Chipset Updates

The motherboard BIOS was updated from an older 2020 version to a 2024 release. AMD chipset drivers were also updated to a 2026 version.

Result: Some short-term stability improvements were observed, but the problem was not fully resolved.

## Phase 5: Display and Monitor Testing

Single-monitor, dual-monitor, G-SYNC enabled, G-SYNC disabled, 165 Hz, 120 Hz, DisplayPort, and HDMI configurations were tested.

Result: Crashes were not fully explained by multi-monitor or G-SYNC configuration.

## Phase 6: Rendering API Testing

| API | Result |
|---|---|
| DX11 | Frequently unstable |
| DX12 | More stable in some cases |
| Vulkan | Improved Valheim stability |
| OpenGL | Stalcraft-related faults observed through `nvoglv64.dll` |

Result: API changes affected stability but did not eliminate the underlying failure.

## Phase 7: Stress Testing

OCCT GPU, CPU, and power tests were used. MemTest86 was used to validate RAM. LatencyMon was used to identify DPC latency spikes.

Result: RAM passed validation. CPU testing did not confirm CPU failure. GPU-related driver spikes and power/clock anomalies remained suspicious.

## Phase 8: Storage Isolation

Games were moved from a SATA SSD to the NVMe drive. Storage controller configuration was adjusted.

Result: Storage changes did not resolve the crashes.

## Phase 9: Control GPU Test

The RTX 3080 was removed and replaced with an EVGA GTX 960.

Result: The system was completely stable with the GTX 960 under the same system conditions.

This was the strongest evidence that the RTX 3080 was the failing variable.

## Phase 10: Clock Behavior and Underclocking

GPU-Z logs showed suspicious clock behavior. The RTX 3080 was observed boosting to approximately 1950 MHz.

Manual clock limiting through MSI Afterburner to approximately 1605 MHz improved stability temporarily.

Result: The card appeared unstable at higher boost states, consistent with degraded silicon or board-level power instability.

## Phase 11: Vendor Escalation

NVIDIA Level 2 support reviewed logs, telemetry, and the troubleshooting history.

Final vendor conclusion: The evidence was consistent with hardware degradation. Warranty replacement was declined because the card was out of warranty.
