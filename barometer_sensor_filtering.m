% UAV Barometer Sensor Noise Filtering Simulation
clear; clc; close all;

% 1. Generate time vector and true altitude profile
time_s = 0:0.1:60;                              % 60 seconds, 10 Hz sampling rate
true_altitude = 50 * (1 - exp(-0.1 * time_s));  % Climb to 50m target altitude

% 2. Add Gaussian sensor noise
rng(42);                                        % Fixed seed for reproducibility
noisy_data = true_altitude + 2.5 * randn(size(time_s));

% 3. Apply Exponential Low-Pass Filter
alpha = 0.15;                                   % Smoothing factor (0 to 1)
filtered_data = zeros(size(time_s));
filtered_data(1) = noisy_data(1);

for i = 2:length(time_s)
    filtered_data(i) = alpha * noisy_data(i) + (1 - alpha) * filtered_data(i - 1);
end

% 4. Error Analysis (Root Mean Square Error - RMSE)
rmse_raw = sqrt(mean((noisy_data - true_altitude).^2));
rmse_filtered = sqrt(mean((filtered_data - true_altitude).^2));
improvement_pct = ((rmse_raw - rmse_filtered) / rmse_raw) * 100;

fprintf('Raw Sensor RMSE: %.2f m\n', rmse_raw);
fprintf('Filtered Data RMSE: %.2f m\n', rmse_filtered);
fprintf('Noise Reduction: %.1f%%\n', improvement_pct);

% 5. Plot Comparison and Save
figure;
plot(time_s, noisy_data, 'Color', [0.7 0.7 0.7], 'DisplayName', 'Noisy Sensor Data');
hold on;
plot(time_s, true_altitude, 'k--', 'LineWidth', 1.5, 'DisplayName', 'True Altitude');
plot(time_s, filtered_data, 'b-', 'LineWidth', 1.8, 'DisplayName', 'Low-Pass Filtered Output');
xlabel('Time (s)');
ylabel('Altitude (m)');
title('UAV Barometer Sensor Noise Filtering');
legend('Location', 'southeast');
grid on;

saveas(gcf, 'barometer_filtering_plot.png');
