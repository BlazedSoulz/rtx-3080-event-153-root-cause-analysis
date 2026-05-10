# RTX 3080 Event ID 153 Root Cause Analysis - GitHub Repository Setup
# Run this script in PowerShell from the folder where you want the project created.

$RepoName = "rtx-3080-event-153-root-cause-analysis"

Write-Host "Creating repository folder: $RepoName"
New-Item -ItemType Directory -Force -Path $RepoName | Out-Null
Set-Location $RepoName

$Folders = @(
    "docs",
    "evidence",
    "evidence/event-viewer",
    "evidence/gpu-z",
    "evidence/occt",
    "evidence/memtest86",
    "evidence/screenshots",
    "templates"
)

foreach ($Folder in $Folders) {
    New-Item -ItemType Directory -Force -Path $Folder | Out-Null
}

@'
# RTX 3080 Event ID 153 Root Cause Analysis

## Project Overview

This repository documents a structured technical troubleshooting case study involving persistent black-screen crashes, NVIDIA driver resets, and `nvlddmkm Event ID 153` errors on an NVIDIA RTX 3080 Founders Edition.

The investigation used a controlled diagnostic process across operating systems, driver versions, rendering APIs, BIOS/chipset versions, stress-testing tools, telemetry logs, and hardware substitution.

The final conclusion, confirmed through NVIDIA Level 2 support review, was that the RTX 3080 was experiencing progressive hardware degradation.

## Purpose

This project demonstrates practical skills relevant to:

- Game QA
- Technical Support
- Hardware Diagnostics
- Driver Troubleshooting
- Root Cause Analysis
- Vendor Escalation
- Technical Documentation

## Key Symptoms

- Black screen with frozen audio
- System-wide freezes
- `nvlddmkm Event ID 153`
- `DXGI_ERROR_DEVICE_REMOVED`
- `Application blocked from accessing graphics hardware`
- GPU instability under game load
- Later-stage instability at desktop idle

## Environment Summary

| Component | Details |
|---|---|
| GPU | NVIDIA RTX 3080 Founders Edition 10 GB |
| Control GPU | EVGA GTX 960 4 GB |
| Motherboard | ASUS TUF X570-PLUS Wi-Fi |
| PSU | EVGA SuperNOVA P2 850W 80+ Platinum |
| OS Tested | Windows 11 25H2, Windows 10 |
| Drivers Tested | 566.14, 591.86, 595.79, 596.02 |
| Tools Used | Event Viewer, GPU-Z, OCCT, MemTest86, LatencyMon, DDU |

## Repository Contents

| Folder/File | Purpose |
|---|---|
| `docs/executive-summary.md` | Short summary of the case |
| `docs/system-environment.md` | Hardware, OS, and software environment |
| `docs/symptom-profile.md` | Crash symptoms and error signatures |
| `docs/diagnostic-timeline.md` | Chronological troubleshooting timeline |
| `docs/test-matrix.md` | Structured diagnostic test matrix |
| `docs/root-cause-analysis.md` | Final technical conclusion |
| `docs/vendor-correspondence-summary.md` | Summary of NVIDIA support interaction |
| `docs/lessons-learned.md` | Technical and QA lessons |
| `docs/resume-linkedin-material.md` | Resume and LinkedIn content |
| `evidence/` | Placeholder folders for logs, screenshots, and telemetry |
| `templates/` | Reusable QA and troubleshooting templates |

## Final Root Cause

The evidence indicated progressive hardware degradation of the RTX 3080. This was supported by:

1. Failure across multiple operating systems.
2. Failure across multiple NVIDIA driver versions.
3. Temporary stability improvement when manually underclocked.
4. Full stability when using a known-good GTX 960 in the same system.
5. NVIDIA Level 2 support confirming that logs and diagnostic evidence were consistent with GPU hardware degradation.

## Skills Demonstrated

- Structured technical troubleshooting
- Hardware/software variable isolation
- Driver regression testing
- GPU telemetry interpretation
- Event Viewer log review
- Stress testing
- Controlled test planning
- Documentation
- Vendor escalation
- Root cause analysis

## Resume Bullet

Conducted a multi-week root cause analysis of NVIDIA RTX 3080 `nvlddmkm Event ID 153` crashes using driver regression testing, BIOS and chipset updates, stress testing, GPU telemetry, and hardware substitution, culminating in vendor-confirmed hardware degradation.

## LinkedIn Project Description

Led a structured technical investigation into RTX 3080 black-screen crashes and TDR failures across Windows 11 and Windows 10. Used Event Viewer, GPU-Z, LatencyMon, OCCT, MemTest86, and cross-hardware validation to isolate the GPU as the failing component. Findings were confirmed by NVIDIA Level 2 support as progressive hardware degradation.

'@ | Set-Content -Path "README.md" -Encoding UTF8

@'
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

'@ | Set-Content -Path "docs/executive-summary.md" -Encoding UTF8

@'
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

'@ | Set-Content -Path "docs/system-environment.md" -Encoding UTF8

@'
# Symptom Profile

## Primary Symptoms

- Black screen during game launch or gameplay.
- Audio sometimes continued briefly before freezing.
- System-wide freezes.
- Display driver resets.
- Gaming became impossible while desktop usage was initially stable.
- Later failures appeared even during desktop idle.

## Error Signatures

| Error | Meaning |
|---|---|
| `nvlddmkm Event ID 153` | NVIDIA display driver timeout/reset condition |
| `DXGI_ERROR_DEVICE_REMOVED` | DirectX device lost or GPU became unavailable |
| `Application blocked from accessing graphics hardware` | Windows blocked application GPU access after driver/GPU fault |
| Event 141 / 153 | Display driver or GPU hang condition |
| `nvoglv64.dll` fault | NVIDIA OpenGL driver component fault |

## Games Affected

| Game | Behavior |
|---|---|
| Valheim | Crashes under DX11; improved under Vulkan and config changes |
| War Thunder | Driver hung errors and Event 153 |
| Deep Rock Galactic | Crashes during mission launch |
| Warframe | Crashes reported |
| Stalcraft X | OpenGL-related instability |
| Star Citizen | Used during later testing |

## Important Pattern

The issue was not isolated to one game. Crashes appeared across multiple rendering paths, drivers, and workloads, suggesting a lower-level GPU stability issue rather than a single game bug.

'@ | Set-Content -Path "docs/symptom-profile.md" -Encoding UTF8

@'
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

'@ | Set-Content -Path "docs/diagnostic-timeline.md" -Encoding UTF8

@'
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

'@ | Set-Content -Path "docs/test-matrix.md" -Encoding UTF8

@'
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

'@ | Set-Content -Path "docs/root-cause-analysis.md" -Encoding UTF8

@'
# Vendor Correspondence Summary

## Vendor

NVIDIA Customer Care

## Case Topic

RTX 3080 Founders Edition black-screen crashes, `nvlddmkm Event ID 153`, and display driver timeout behavior.

## Information Provided to Vendor

- System specifications
- Driver versions tested
- BIOS and chipset update status
- Event Viewer logs
- MSINFO32
- DxDiag
- GPU-Z telemetry
- OCCT results
- MemTest86 results
- GTX 960 control test result
- Underclocking test result

## NVIDIA Recommendations Tested

| Recommendation | Status |
|---|---|
| DDU clean driver installation | Completed |
| Test single-monitor configuration | Completed |
| Disable G-SYNC / Adaptive Sync | Completed |
| Lower refresh rate | Completed |
| Set NVIDIA Power Management to Prefer Maximum Performance | Completed |
| Disable HAGS | Completed |
| Update BIOS and chipset drivers | Completed |
| Check PCIe power cabling | Completed |
| Run OCCT GPU/power tests | Completed |
| Run MemTest86 | Completed |
| Test another GPU | Completed using GTX 960 |
| Clean Windows installation | Completed |

## Final Vendor Position

NVIDIA Level 2 support reviewed the submitted evidence and stated that the data from logs, GPU-Z sessions, and diagnostic tools pointed toward GPU hardware degradation.

NVIDIA declined replacement because the RTX 3080 Founders Edition was outside the warranty period.

## Professional Value of This Case

This correspondence demonstrates clear vendor communication, detailed reporting, evidence collection, follow-through on support instructions, escalation management, and professional technical documentation.

'@ | Set-Content -Path "docs/vendor-correspondence-summary.md" -Encoding UTF8

@'
# Lessons Learned

## Technical Lessons

1. GPU failures can initially look like driver issues.
2. Temporary stability after driver rollback does not prove the driver is the root cause.
3. Cross-hardware testing is one of the strongest isolation methods.
4. Underclocking can reveal degradation-related instability.
5. Event Viewer errors should be interpreted with full system context.
6. Rendering API changes can mask symptoms without resolving root cause.
7. Stable desktop behavior does not guarantee GPU stability under load.
8. A failing GPU may eventually degrade into idle-state instability.

## QA Lessons

1. Always document the baseline environment.
2. Change one variable at a time when possible.
3. Record expected versus actual results.
4. Keep a timeline of configuration changes.
5. Use a control component when available.
6. Separate temporary mitigation from true resolution.
7. Escalate with evidence, not guesses.
8. Use reproducible test cases to reduce ambiguity.

## Career-Relevant Takeaway

This case demonstrates the ability to investigate a complex technical failure using structured testing, controlled isolation, clear documentation, and vendor escalation.

'@ | Set-Content -Path "docs/lessons-learned.md" -Encoding UTF8

@'
# Resume and LinkedIn Material

## Resume Bullet

Conducted a multi-week root cause analysis of persistent NVIDIA RTX 3080 `nvlddmkm Event ID 153` crashes using driver regression testing, BIOS and chipset updates, stress testing, GPU telemetry, and hardware substitution, culminating in vendor-confirmed hardware degradation.

## Short Resume Version

Diagnosed RTX 3080 GPU instability through structured driver, OS, hardware, and telemetry testing, isolating the failing component and confirming hardware degradation through NVIDIA Level 2 support.

## LinkedIn Project Description

Led a structured technical investigation into NVIDIA RTX 3080 black-screen crashes and TDR failures across Windows 11 and Windows 10.

The investigation used Event Viewer, GPU-Z, OCCT, MemTest86, LatencyMon, DDU, BIOS/chipset updates, rendering API testing, and GPU substitution to isolate the failure.

A known-good GTX 960 was stable in the same system, while the RTX 3080 continued to produce `nvlddmkm Event ID 153` errors. NVIDIA Level 2 support reviewed the evidence and confirmed the failure pattern was consistent with hardware degradation.

## Skills

- Root Cause Analysis
- Game/Hardware QA
- Technical Troubleshooting
- Event Viewer Analysis
- GPU Telemetry Review
- Driver Regression Testing
- Hardware Substitution Testing
- Vendor Escalation
- Technical Documentation

'@ | Set-Content -Path "docs/resume-linkedin-material.md" -Encoding UTF8

@'
# Event Viewer Evidence

This folder is intended to store exported Windows Event Viewer logs related to the incident.

Recommended files:

```text
application-errors.evtx
system-errors.evtx
nvlddmkm-event-153-screenshots/
```

## Relevant Error Types

- `nvlddmkm Event ID 153`
- Display driver reset events
- Application blocked from accessing graphics hardware
- DistributedCOM errors following system instability
- AppModel-Runtime errors following crash state

## Notes

Do not upload private system logs publicly unless reviewed for personal information. Screenshots with personal data should be redacted before publication.

'@ | Set-Content -Path "evidence/event-viewer/README.md" -Encoding UTF8

@'
# GPU-Z Evidence

This folder is intended to store GPU-Z telemetry logs and screenshots.

Recommended files:

```text
gpu-z-crash-session.csv
gpu-z-stable-underclock-session.csv
gpu-z-clock-drop-screenshot.png
```

## Key Observations

- RTX 3080 boost behavior reached approximately 1950 MHz.
- Crash behavior was associated with clock instability.
- Manual clock limiting to approximately 1605 MHz improved stability temporarily.
- Later failure behavior returned even with mitigation.

## Notes

GPU-Z logs are useful because they preserve clock, temperature, power, and sensor behavior before and after a crash.

'@ | Set-Content -Path "evidence/gpu-z/README.md" -Encoding UTF8

@'
# OCCT Evidence

This folder is intended to store OCCT test screenshots and result exports.

Recommended files:

```text
occt-gpu-3d-standard-result.png
occt-power-test-result.png
occt-cpu-test-result.png
```

## Tests Performed

- GPU 3D Adaptive Test
- Power Test
- CPU Extreme Test

## Observations

OCCT results did not conclusively prove PSU failure. GPU-related behavior and power/clock drops remained suspicious during fault conditions.

'@ | Set-Content -Path "evidence/occt/README.md" -Encoding UTF8

@'
# MemTest86 Evidence

This folder is intended to store MemTest86 screenshots or reports.

Recommended files:

```text
memtest86-pass-result.png
```

## Result

RAM testing passed.

## Conclusion

RAM was considered unlikely to be the root cause of the RTX 3080 crash pattern.

'@ | Set-Content -Path "evidence/memtest86/README.md" -Encoding UTF8

@'
# Screenshots

This folder is intended to store redacted screenshots related to the case.

Recommended screenshots:

```text
event-153-error.png
gpu-z-clock-drop.png
nvidia-control-panel-debug-mode.png
occt-result.png
memtest86-pass.png
nvidia-support-final-response-redacted.png
```

## Redaction Checklist

Before uploading screenshots publicly, remove full name, email address, serial number, case number, home directory paths, IP addresses, and unrelated personal data.

'@ | Set-Content -Path "evidence/screenshots/README.md" -Encoding UTF8

@'
# Hardware Troubleshooting Case Template

## Case Title

## Executive Summary

## System Environment

| Component | Specification |
|---|---|
| CPU | |
| GPU | |
| RAM | |
| Motherboard | |
| PSU | |
| Storage | |
| OS | |
| Driver Version | |

## Problem Description

## Symptoms

## Error Messages

## Timeline

## Tests Performed

| Test ID | Test | Result | Conclusion |
|---|---|---|---|

## Hypotheses

| Hypothesis | Evidence For | Evidence Against | Status |
|---|---|---|---|

## Root Cause

## Final Resolution or Outcome

## Lessons Learned

'@ | Set-Content -Path "templates/hardware-troubleshooting-template.md" -Encoding UTF8

@'
# QA Incident Report Template

## Incident ID

## Title

## Environment

## Summary

## Preconditions

## Steps to Reproduce

1.
2.
3.

## Expected Result

## Actual Result

## Frequency

## Severity

## Priority

## Evidence

## Workarounds Tested

## Root Cause Hypothesis

## Final Finding

## Status

'@ | Set-Content -Path "templates/qa-incident-report-template.md" -Encoding UTF8

@'
# Windows
Thumbs.db
Desktop.ini

# Logs and raw diagnostic files
*.log
*.etl
*.dmp
*.evtx
*.nfo

# Large videos
*.mp4
*.mkv
*.mov
*.avi

# Personal/private files
private/
raw-logs/
unredacted/

'@ | Set-Content -Path ".gitignore" -Encoding UTF8

Write-Host "Repository files created."
Write-Host "Opening folder in VS Code..."
code .

Write-Host "Next steps:"
Write-Host "1. Review files in VS Code."
Write-Host "2. Add redacted evidence screenshots if available."
Write-Host "3. Run: git init"
Write-Host "4. Run: git add ."
Write-Host "5. Run: git commit -m 'Add RTX 3080 root cause analysis case study'"
Write-Host "6. Create GitHub repo named rtx-3080-event-153-root-cause-analysis"
Write-Host "7. Run the remote add and push commands shown in the guide."
