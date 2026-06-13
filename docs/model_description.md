# OCV-R Battery Model — Technical Description

## Overview
The OCV-R model is the simplest equivalent circuit model for a Lithium-Ion cell.
It consists of an ideal voltage source (OCV) in series with an internal resistance (R).

## Equations

### SOC Integration
SOC(t) = SOC_0 - (1/Cn) * integral(I(t) dt)

### Terminal Voltage
V = OCV(SOC) - I * R(SOC)

### Resistance Selection
R(SOC) = R_dis(SOC)  if I > 0  (discharging)
R(SOC) = R_chg(SOC)  if I < 0  (charging)

## Parameters
| Parameter | Value | Unit |
|-----------|-------|------|
| Cn        | 2.3   | Ah   |
| I_chg     | -2.3  | A    |
| I_dis     | +2.3  | A    |
| t_sim     | 3600  | s    |

## Limitations
- No dynamic effects (diffusion, double-layer capacitance)
- No temperature dependency
- No aging model (SOH)

## Next Steps
- Thevenin model (RC branches)
- SOC estimation with Extended Kalman Filter (EKF)
- Validation with real measurement data
