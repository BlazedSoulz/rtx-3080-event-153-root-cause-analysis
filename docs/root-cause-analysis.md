# Root Cause Analysis

## Problem Statement

The RTX 3080 Founders Edition began producing persistent black-screen crashes, driver timeouts, and system instability during gaming workloads after several years of stable operation.

## Most Likely Root Cause

Progressive hardware degradation of the RTX 3080 GPU and/or supporting power delivery components.

## Evidence Supporting Root Cause

### 1. Cross-Operating-System Failure

The issue reproduced on both Windows 11 and a clean Windows 10 installation.

This reduced the likelihood that the root cause was a single corrupted Windows environment.

### 2. Cross-Driver Failure

Multiple NVIDIA drivers were tested, including 566.14, 591.86, 595.79, and 596.02.

Some versions changed the symptom profile, but no driver fully resolved the fault.

### 3. Cross-Game Failure

The failure appeared across several games and engines, including DirectX, Vulkan, and OpenGL workloads.

This reduced the probability that a single game defect was responsible.

### 4. Known-Good GPU Control Test

A GTX 960 was installed in the same system and remained stable.

This strongly isolated the RTX 3080 as the failing variable.

### 5. Underclocking Improved Stability

The RTX 3080 became more stable when manually limited to approximately 1605 MHz.

This suggests the card could no longer reliably sustain normal boost behavior.

### 6. Vendor Confirmation

NVIDIA Level 2 support reviewed the logs and diagnostic evidence and concluded that the behavior was consistent with hardware degradation.

## Rejected Hypotheses

| Hypothesis | Reason Rejected |
|---|---|
| Windows 11 issue | Reproduced on Windows 10 |
| Single bad NVIDIA driver | Reproduced across multiple drivers |
| RAM instability | MemTest86 passed |
| CPU instability | CPU testing did not confirm CPU failure |
| Storage issue | Moving games to NVMe did not solve |
| Monitor/G-SYNC issue | Crashes persisted across display configurations |
| PSU cabling issue | Two independent PCIe cables were confirmed |
| Single game bug | Multiple games and APIs affected |

## Final Conclusion

The RTX 3080 was the root cause. The fault pattern is most consistent with aging-related GPU hardware degradation, likely affecting boost-clock stability or board-level power delivery behavior.
