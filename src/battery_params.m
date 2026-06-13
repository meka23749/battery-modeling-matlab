%% Battery Parameters
% OCV-R Model — Lithium-Ion Cell

%% Load parameters from Excel
Data = xlsread('../data/Battery_Parameters.xlsx');

%% Battery capacity
Cn = 2.3 * 3600;   % Nominal capacity (Ah -> As)

%% Simulation time
Sim_Time = 3600;   % Simulation duration (s)

%% Initial SOC
SOC_init = 0;      % 0 = empty, 1 = full
