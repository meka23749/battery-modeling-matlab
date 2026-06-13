%% OCV-SOC Curve Analysis
% Plots the relationship between SOC and Open Circuit Voltage

clc; clear; close all;

%% Sample OCV-SOC data (typical Li-Ion cell)
SOC = [0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0];
OCV = [3.0, 3.3, 3.5, 3.6, 3.65, 3.7, 3.75, 3.8, 3.9, 4.1, 4.2];

R_chg = [0.025, 0.024, 0.023, 0.022, 0.021, 0.020, 0.020, 0.021, 0.022, 0.023, 0.025];
R_dis = [0.030, 0.028, 0.026, 0.025, 0.024, 0.023, 0.023, 0.024, 0.026, 0.028, 0.032];

%% Plot
figure;
subplot(2,1,1);
plot(SOC*100, OCV, 'b-o', 'LineWidth', 1.5);
xlabel('SOC (%)'); ylabel('OCV (V)');
title('OCV vs SOC'); grid on;

subplot(2,1,2);
plot(SOC*100, R_chg*1000, 'g-o', 'LineWidth', 1.5); hold on;
plot(SOC*100, R_dis*1000, 'r-o', 'LineWidth', 1.5);
xlabel('SOC (%)'); ylabel('Resistance (mOhm)');
title('Internal Resistance vs SOC');
legend('R_chg','R_dis'); grid on;
