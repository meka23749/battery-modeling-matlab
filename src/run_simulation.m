%% Run Battery Simulation
% Loads parameters and runs the Simulink model

clc; clear; close all;

%% Load parameters
run('battery_params.m');

%% Run Simulink model
sim('battery_model.slx');

%% Plot results
figure;
subplot(2,1,1);
plot(tout, SOC_out * 100, 'b', 'LineWidth', 1.5);
xlabel('Time (s)'); ylabel('SOC (%)');
title('State of Charge'); grid on;

subplot(2,1,2);
plot(tout, V_out, 'r', 'LineWidth', 1.5);
xlabel('Time (s)'); ylabel('Voltage (V)');
title('Terminal Voltage'); grid on;
