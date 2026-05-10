# System Environment

## Primary Hardware

| Component | Specification |
|---|---|
| GPU | NVIDIA RTX 3080 Founders Edition 10 GB |
| Control GPU | EVGA GTX 960 4 GB |
| Motherboard | ASUS TUF X570-PLUS Wi-Fi |
| PSU | EVGA SuperNOVA P2 850W 80+ Platinum |
| Monitor 1 | Dell 165 Hz DisplayPort |
| Monitor 2 | Acer 60 Hz HDMI |

## Operating Systems Tested

| OS | Purpose |
|---|---|
| Windows 11 25H2 | Original environment where instability appeared |
| Windows 10 Home | Clean install used to rule out Windows 11 kernel or OS corruption issues |

## NVIDIA Drivers Tested

| Driver Version | Result |
|---|---|
| 566.14 | Crashes persisted |
| 591.86 | Temporarily more stable |
| 595.79 | Crashes and stutters observed |
| 596.02 Hotfix | Crashes persisted |

## Diagnostic Tools

| Tool | Purpose |
|---|---|
| DDU | Clean NVIDIA driver removal |
| Event Viewer | Crash and TDR log review |
| GPU-Z | Clock, temperature, and sensor telemetry |
| OCCT | GPU, CPU, and power stability testing |
| MemTest86 | RAM stability validation |
| LatencyMon | DPC latency and driver spike monitoring |
| MSINFO32 | System configuration capture |
| DxDiag | DirectX and display diagnostics |
