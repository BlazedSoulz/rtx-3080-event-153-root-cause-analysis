# Executive Summary

This case study documents a multi-week investigation into persistent NVIDIA RTX 3080 Founders Edition crashes.

The system had been stable for approximately five years before suddenly developing black-screen crashes, frozen audio, driver resets, and `nvlddmkm Event ID 153` errors during gaming workloads.

The investigation followed a structured root cause analysis process. Testing included:

- Multiple NVIDIA driver versions
- Windows 11 and Windows 10
- BIOS and chipset updates
- DDU clean driver installation
- G-SYNC and refresh-rate testing
- DX11, DX12, Vulkan, and OpenGL testing
- OCCT GPU and power stress testing
- MemTest86 RAM validation
- GPU-Z telemetry logging
- LatencyMon DPC monitoring
- Hardware substitution using a GTX 960

The strongest isolation result came from replacing the RTX 3080 with a GTX 960 in the same system. The GTX 960 remained stable under load, while the RTX 3080 continued to exhibit TDR crashes and instability.

NVIDIA Level 2 support reviewed the submitted evidence and concluded that the failure pattern was consistent with GPU hardware degradation.
