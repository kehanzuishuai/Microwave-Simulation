clear; clc;

resultDir = 'C:\Users\PC\Documents\Codex\2026-12-13\kan-k\work\results';

single = readmatrix(fullfile(resultDir, 'SParams_dB.csv'), 'NumHeaderLines', 1);
f = single(:, 1);
s13 = single(:, 8);
s23 = single(:, 9);
s33 = single(:, 10);

fig = figure('Visible', 'off', 'Color', 'w', 'Position', [100 100 1200 760]);
plot(f, s13, 'LineWidth', 2.2); hold on;
plot(f, s23, 'LineWidth', 2.2);
plot(f, s33, 'LineWidth', 1.8);
grid on;
xlim([8.2 12.4]);
ylim([-20 0]);
xlabel('Frequency (GHz)');
ylabel('Magnitude (dB)');
title('H-plane tee: branch-port excitation P3');
legend({'S_{P1,P3}', 'S_{P2,P3}', 'S_{P3,P3}'}, 'Location', 'southwest');
exportgraphics(fig, fullfile(resultDir, 'SingleMode_SParams_dB.png'), 'Resolution', 180);
close(fig);

phase = readmatrix(fullfile(resultDir, 'BranchPhaseDifference_deg.csv'), 'NumHeaderLines', 1);
fig = figure('Visible', 'off', 'Color', 'w', 'Position', [100 100 1200 700]);
plot(phase(:, 1), phase(:, 2), 'LineWidth', 2.2);
grid on;
xlim([8.2 12.4]);
xlabel('Frequency (GHz)');
ylabel('Phase difference (deg)');
title('Output phase difference: angle(S_{P1,P3}) - angle(S_{P2,P3})');
exportgraphics(fig, fullfile(resultDir, 'SingleMode_PhaseDifference.png'), 'Resolution', 180);
close(fig);

power = readmatrix(fullfile(resultDir, 'PowerBalance_P3.csv'), 'NumHeaderLines', 1);
fig = figure('Visible', 'off', 'Color', 'w', 'Position', [100 100 1200 700]);
plot(power(:, 1), power(:, 2), 'LineWidth', 2.2); hold on;
yline(1, '--k', 'Ideal lossless limit');
grid on;
xlim([8.2 12.4]);
ylim([0.95 1.05]);
xlabel('Frequency (GHz)');
ylabel('|S_{P1,P3}|^2 + |S_{P2,P3}|^2 + |S_{P3,P3}|^2');
title('P3-input power balance');
exportgraphics(fig, fullfile(resultDir, 'SingleMode_PowerBalance_P3.png'), 'Resolution', 180);
close(fig);

dual = readmatrix(fullfile(resultDir, 'Dual_SParams_dB.csv'), 'NumHeaderLines', 1);
fd = dual(:, 1);
p3m1_to_p1m1 = dual(:, 14);
p3m1_to_p2m1 = dual(:, 15);
p3m1_to_p3m1 = dual(:, 16);
p3m1_to_p1m2 = dual(:, 17);
p3m1_to_p2m2 = dual(:, 18);
p3m1_to_p3m2 = dual(:, 19);

fig = figure('Visible', 'off', 'Color', 'w', 'Position', [100 100 1200 760]);
plot(fd, p3m1_to_p1m1, 'LineWidth', 2.1); hold on;
plot(fd, p3m1_to_p2m1, 'LineWidth', 2.1);
plot(fd, p3m1_to_p3m1, 'LineWidth', 1.8);
plot(fd, p3m1_to_p1m2, 'LineWidth', 2.1);
plot(fd, p3m1_to_p2m2, 'LineWidth', 2.1);
plot(fd, p3m1_to_p3m2, 'LineWidth', 1.8);
grid on;
xlim([13.5 14.5]);
ylim([-30 0]);
xlabel('Frequency (GHz)');
ylabel('Magnitude (dB)');
title('Dual-mode design: P3 Mode 1 excitation');
legend({'P1 M1', 'P2 M1', 'P3 M1', 'P1 M2', 'P2 M2', 'P3 M2'}, ...
    'Location', 'southwest', 'NumColumns', 2);
exportgraphics(fig, fullfile(resultDir, 'DualMode_P3M1_SParams.png'), 'Resolution', 180);
close(fig);

disp('PLOTS_DONE');
