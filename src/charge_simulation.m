%% Charge Simulation
% Simulates charging with constant current I = -2.3A

clc; clear; close all;

%% Parameters
Cn = 2.3 * 3600;     % Nominal capacity (As)
I = -2.3;            % Charge current (A)
dt = 1;              % Time step (s)
t_end = 3600;        % Simulation time (s)

%% OCV-SOC lookup (typical Li-Ion)
SOC_lut = [0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0];
OCV_lut = [3.0, 3.3, 3.5, 3.6, 3.65, 3.7, 3.75, 3.8, 3.9, 4.1, 4.2];
R_chg_lut = [0.025, 0.024, 0.023, 0.022, 0.021, 0.020, 0.020, 0.021, 0.022, 0.023, 0.025];

%% Initialization
SOC = 0;
t = 0:dt:t_end;
SOC_out = zeros(size(t));
V_out = zeros(size(t));

%% Simulation loop
for k = 1:length(t)
    OCV = interp1(SOC_lut, OCV_lut, SOC, 'linear', 'extrap');
    R   = interp1(SOC_lut, R_chg_lut, SOC, 'linear', 'extrap');
    V   = OCV - I * R;
    SOC_out(k) = SOC * 100;
    V_out(k)   = V;
    SOC = SOC - (I * dt) / Cn;
    SOC = max(0, min(1, SOC));
end

%% Plot
figure;
subplot(2,1,1);
plot(t, SOC_out, 'b', 'LineWidth', 1.5);
xlabel('Time (s)'); ylabel('SOC (%)');
title('Charge Simulation — SOC'); grid on;

subplot(2,1,2);
plot(t, V_out, 'r', 'LineWidth', 1.5);
xlabel('Time (s)'); ylabel('Voltage (V)');
title('Charge Simulation — Terminal Voltage'); grid on;
