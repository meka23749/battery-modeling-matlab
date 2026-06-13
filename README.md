# Battery Modeling in MATLAB/Simulink

OCV-R equivalent circuit model for a Lithium-Ion cell.
Simulates charge and discharge behavior with SOC estimation.

## Model
- OCV-R model (Open Circuit Voltage + Internal Resistance)
- SOC computed via current integration
- Parameters loaded from Excel (lookup tables)

## Structure
- src/        MATLAB scripts and Simulink model
- data/       Battery parameters (Excel)
- results/    Simulation plots
- docs/       Documentation

## Requirements
- MATLAB R2021a or later
- Simulink
- Signal Processing Toolbox

## Author
Steve Meka
