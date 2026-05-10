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
