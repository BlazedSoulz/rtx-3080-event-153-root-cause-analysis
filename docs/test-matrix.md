# Diagnostic Test Matrix

| Test ID | Test Area | Action | Expected Result | Actual Result | Conclusion |
|---|---|---|---|---|---|
| T-001 | Driver | DDU clean install | Driver corruption removed | Crashes persisted across versions | Not only driver corruption |
| T-002 | Driver | Tested 566.14 | Stable GPU behavior | Crashes persisted | Driver did not solve |
| T-003 | Driver | Tested 591.86 | Stable GPU behavior | Temporary improvement | Driver interaction possible but not root cause |
| T-004 | Driver | Tested 595.79 | Stable GPU behavior | Stutters/crashes observed | Unstable configuration |
| T-005 | Driver | Tested 596.02 Hotfix | Stable GPU behavior | Crashes persisted | Hotfix did not resolve |
| T-006 | OS | Windows 11 repair | OS corruption resolved | Crashes persisted | Windows repair insufficient |
| T-007 | OS | Clean Windows 10 install | OS-level issue eliminated | Crashes persisted | Not isolated to Windows 11 |
| T-008 | BIOS | Updated motherboard BIOS | Platform compatibility improved | Some improvement, not full fix | BIOS not root cause |
| T-009 | Chipset | Updated AMD chipset drivers | Platform drivers current | Some improvement, not full fix | Chipset not root cause |
| T-010 | Display | Single monitor test | Multi-monitor issue eliminated | Crashes still occurred | Not only multi-monitor |
| T-011 | Display | G-SYNC disabled | G-SYNC eliminated | Crashes persisted | Not only G-SYNC |
| T-012 | Display | Refresh rate lowered | Reduced display load | Crashes persisted | Not only refresh rate |
| T-013 | API | DX11 testing | Stable rendering | Crashes frequent | DX11 path unstable |
| T-014 | API | DX12 testing | Stable rendering | More stable in some games | API-dependent behavior |
| T-015 | API | Vulkan testing | Stable rendering | Valheim improved | Vulkan reduced instability |
| T-016 | API | OpenGL testing | Stable rendering | `nvoglv64.dll` faults observed | OpenGL path affected |
| T-017 | RAM | MemTest86 | No RAM errors | Passed | RAM unlikely root cause |
| T-018 | CPU | OCCT CPU test | No CPU failure | Passed/no decisive CPU failure | CPU unlikely root cause |
| T-019 | GPU | OCCT GPU test | Stable GPU load | Mixed results | GPU instability suspected |
| T-020 | Power | OCCT power test | Stable power delivery | GPU power dropped after fault | GPU or power path suspicious |
| T-021 | Storage | Move games to NVMe | Storage issue eliminated | Crashes persisted | Storage unlikely root cause |
| T-022 | Hardware | Reseat GPU | Contact issue eliminated | Crashes persisted | Seating not root cause |
| T-023 | Hardware | Verify dual PCIe cables | Power cabling issue eliminated | Crashes persisted | Cabling unlikely root cause |
| T-024 | Hardware | Install GTX 960 | Control GPU should be stable | GTX 960 stable | RTX 3080 isolated |
| T-025 | Clock | Underclock RTX 3080 to 1605 MHz | Stability improves if boost instability exists | Stability improved temporarily | Supports degradation hypothesis |
| T-026 | Vendor | NVIDIA Level 2 review | Independent review | Hardware degradation confirmed | Final root cause supported |
