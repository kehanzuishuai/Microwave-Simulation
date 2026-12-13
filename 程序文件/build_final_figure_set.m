clear; clc;

root = 'C:\Users\PC\Documents\Codex\2026-12-13\kan-k\work';
staticDir = fullfile(root, 'final_figures', 'static');
outDir = fullfile(root, 'final_figures', 'deliverables');
if ~exist(outDir, 'dir')
    mkdir(outDir);
end

function export_fig(fig, file)
    set(fig, 'Color', 'w');
    exportgraphics(fig, file, 'Resolution', 160);
    close(fig);
end

% 01 Overview
modelPath = fullfile(root, 'results', 'HPlaneTee_Model.png');
model = imread(modelPath);
% Remove HFSS scale bar and the duplicate triad so the report figure stays clean.
model(835:end, 330:1120, :) = 255;
model(690:end, 1:175, :) = 255;
model = imresize(model, [1080 1920]);
imwrite(model, fullfile(outDir, '01_Model_Overview.png'));

% 02 Annotated dimensions and ports
fig = figure('Visible', 'off', 'Position', [100 100 1600 900], 'Color', 'w');
axInfo = axes('Position', [0.025 0.13 0.245 0.72], 'Color', 'w');
axis off;
text(0.02, 0.95, 'Waveguide dimensions', 'FontSize', 24, 'FontWeight', 'bold', ...
    'VerticalAlignment', 'top');
text(0.02, 0.78, 'a = 22.86 mm', 'FontSize', 20, 'VerticalAlignment', 'top');
text(0.02, 0.68, 'b = 10.16 mm', 'FontSize', 20, 'VerticalAlignment', 'top');
text(0.02, 0.58, 'Main arm length = 35 mm', 'FontSize', 19, 'VerticalAlignment', 'top');
text(0.02, 0.48, 'Branch length = 35 mm', 'FontSize', 19, 'VerticalAlignment', 'top');
text(0.02, 0.33, 'Port map', 'FontSize', 21, 'FontWeight', 'bold', ...
    'VerticalAlignment', 'top');
text(0.02, 0.24, 'P1: red, collinear end', 'Color', 'r', 'FontSize', 18, ...
    'FontWeight', 'bold', 'VerticalAlignment', 'top');
text(0.02, 0.16, 'P2: green, collinear end', 'Color', [0 0.55 0], ...
    'FontSize', 18, 'FontWeight', 'bold', 'VerticalAlignment', 'top');
text(0.02, 0.08, 'P3: blue, H-plane branch', 'Color', 'b', 'FontSize', 18, ...
    'FontWeight', 'bold', 'VerticalAlignment', 'top');

axModel = axes('Position', [0.30 0.06 0.67 0.86]);
imshow(model);
axis off;
title(axModel, 'WR-90 H-plane tee: dimensions and port mapping', ...
    'FontSize', 22, 'FontWeight', 'bold');
text(axModel, 1185, 110, 'P1', 'Color', 'r', 'FontSize', 25, ...
    'FontWeight', 'bold', 'BackgroundColor', 'w', 'Margin', 2);
text(axModel, 930, 690, 'P2', 'Color', [0 0.55 0], 'FontSize', 25, ...
    'FontWeight', 'bold', 'BackgroundColor', 'w', 'Margin', 2);
text(axModel, 145, 430, 'P3', 'Color', 'b', 'FontSize', 25, ...
    'FontWeight', 'bold', 'BackgroundColor', 'w', 'Margin', 2);
export_fig(fig, fullfile(outDir, '02_Model_Dimensions_Ports.png'));

% 03 Wave port settings
fig = figure('Visible', 'off', 'Position', [100 100 1600 900], 'Color', 'w');
axis off;
text(0.05, 0.93, 'Wave Port Settings', 'FontSize', 30, 'FontWeight', 'bold');
portText = sprintf([ ...
    'Common aperture: 22.86 mm x 10.16 mm\n\n' ...
    'P1: red port, collinear arm end, plane x = -35 mm\n' ...
    '     Saved alignment setting: UseIntLine = false (HFSS automatic alignment)\n\n' ...
    'P2: green port, opposite collinear arm, plane x = 57.86 mm\n' ...
    '     Saved alignment setting: UseIntLine = false (HFSS automatic alignment)\n\n' ...
    'P3: blue H-plane branch port, plane y = -35 mm\n' ...
    '     Saved alignment setting: UseIntLine = false (HFSS automatic alignment)\n\n' ...
    '14 GHz design: Mode 1 = TE10, Mode 2 = TE20, two modes per port\n' ...
    'Reference conductor: HFSS default PEC waveguide wall']);
text(0.08, 0.82, portText, 'FontName', 'Consolas', 'FontSize', 18, ...
    'VerticalAlignment', 'top', 'Interpreter', 'none');
export_fig(fig, fullfile(outDir, '03_WavePort_Settings.png'));

% 04 Solver and sweep settings
fig = figure('Visible', 'off', 'Position', [100 100 1600 900], 'Color', 'w');
axis off;
text(0.05, 0.93, 'Adaptive Solve and Frequency Sweep Settings', ...
    'FontSize', 28, 'FontWeight', 'bold');
solverText = sprintf([ ...
    'Single-mode design\n' ...
    '  Adaptive frequency      10 GHz\n' ...
    '  Maximum Delta S         0.02\n' ...
    '  Maximum passes          12\n' ...
    '  Minimum converged pass  1\n' ...
    '  Refinement              30%%\n' ...
    '  Sweep                   8.2-12.4 GHz, 0.1 GHz, 43 points, Discrete\n\n' ...
    'Dual-mode design\n' ...
    '  Adaptive frequency      14 GHz\n' ...
    '  Maximum Delta S         0.02\n' ...
    '  Maximum passes          12\n' ...
    '  Refinement              30%%\n' ...
    '  Sweep                   13.5-14.5 GHz, 0.1 GHz, 11 points, Discrete\n' ...
    '  Port modes              2 per port, full 6 x 6 modal S matrix']);
text(0.08, 0.82, solverText, 'FontName', 'Consolas', 'FontSize', 17, ...
    'VerticalAlignment', 'top', 'Interpreter', 'none');
export_fig(fig, fullfile(outDir, '04_Solver_Sweep_Settings.png'));

% 05 Mesh
mesh = imread(fullfile(staticDir, 'Mesh_3D_10GHz.png'));
mesh = imresize(mesh, [1080 1920]);
imwrite(mesh, fullfile(outDir, '05_Mesh_3D.png'));

% 06 Convergence
passS = [1 2];
elemS = [1030 995];
dS = [NaN 1.68542503288e-2];
passD = [1 2];
elemD = [1737 2265];
dD = [NaN 1.36445544910e-2];

fig = figure('Visible', 'off', 'Position', [100 100 1500 850], 'Color', 'w');
yyaxis left;
plot(passS, elemS, '-o', 'LineWidth', 2.2, 'MarkerSize', 8); hold on;
plot(passD, elemD, '-s', 'LineWidth', 2.2, 'MarkerSize', 8);
ylabel('Solved tetrahedra');
yyaxis right;
semilogy(passS, dS, '--o', 'LineWidth', 2, 'MarkerSize', 7); hold on;
semilogy(passD, dD, '--s', 'LineWidth', 2, 'MarkerSize', 7);
yline(0.02, ':k', 'Delta S target = 0.02', 'LineWidth', 1.8);
ylim([5e-3 5e-2]);
ylabel('Max Delta S');
xlabel('Adaptive pass');
grid on;
xlim([0.8 2.2]);
xticks(1:2);
title('HFSS Adaptive Convergence');
legend({'Single mode elements', 'Dual mode elements', ...
    'Single mode Delta S', 'Dual mode Delta S'}, 'Location', 'southwest');
export_fig(fig, fullfile(outDir, '06_Adaptive_Convergence.png'));

% True port-plane mode maps from field-calculator grids.
plot_port_mode_grids();

% Copy mandatory 3D and compare figures
copies = {
    '10GHz_P3_Mode1_MagE.png', '13_10GHz_P3_MagE.png';
    '10GHz_P3_Mode1_VectorE.png', '14_10GHz_P3_VectorE.png';
    '14GHz_P3_Mode1_MagE.png', '15_14GHz_P3_Mode1_MagE.png';
    '14GHz_P3_Mode1_VectorE.png', '16_14GHz_P3_Mode1_VectorE.png';
    '14GHz_P3_Mode2_MagE.png', '17_14GHz_P3_Mode2_MagE.png';
    '14GHz_P3_Mode2_VectorE.png', '18_14GHz_P3_Mode2_VectorE.png';
    '10GHz_P1_P2_0deg_MagE.png', '19_10GHz_SamePhase_MagE.png';
    '10GHz_P1_P2_0deg_VectorE.png', '20_10GHz_SamePhase_VectorE.png';
    '10GHz_P1_P2_180deg_MagE.png', '21_10GHz_OppPhase_MagE.png';
    '10GHz_P1_P2_180deg_VectorE.png', '22_10GHz_OppPhase_VectorE.png';
    '10GHz_P3_MagH.png', '23_10GHz_P3_MagH.png';
    '10GHz_P3_VectorH.png', '24_10GHz_P3_VectorH.png';
    '10GHz_P3_RealPoynting.png', '25_10GHz_RealPoynting.png';
    '10GHz_AllFaces_Jsurf.png', '26_10GHz_InnerWall_Jsurf.png'
};
for k = 1:size(copies,1)
    img = imread(fullfile(staticDir, copies{k,1}));
    img = imresize(img, [1080 1920]);
    imwrite(img, fullfile(outDir, copies{k,2}));
end

% 27 True horizontal center-plane field
plot_cut_plane_grid();

% 28 T-junction zoom
zoom = imread(fullfile(staticDir, '10GHz_P3_Mode1_MagE.png'));
zoom = local_crop(zoom, [620 260 720 520]);
zoom = imresize(zoom, [900 1240]);
fig = figure('Visible', 'off', 'Position', [100 100 900 1000], 'Color', 'w');
imshow(zoom); title('T-junction local E-field', 'FontSize', 20);
export_fig(fig, fullfile(outDir, '28_10GHz_TJunction_Zoom_MagE.png'));

% 29 T-junction mesh zoom
mzoom = imread(fullfile(staticDir, 'Mesh_3D_10GHz.png'));
mzoom = local_crop(mzoom, [520 240 780 560]);
mzoom = imresize(mzoom, [900 1240]);
fig = figure('Visible', 'off', 'Position', [100 100 900 1000], 'Color', 'w');
imshow(mzoom); title('T-junction local adaptive mesh', 'FontSize', 20);
export_fig(fig, fullfile(outDir, '29_10GHz_TJunction_Mesh_Zoom.png'));

disp('FINAL_FIGURES_DONE');

function out = local_crop(img, rect)
    x1 = max(1, round(rect(1)));
    y1 = max(1, round(rect(2)));
    x2 = min(size(img, 2), x1 + round(rect(3)) - 1);
    y2 = min(size(img, 1), y1 + round(rect(4)) - 1);
    out = img(y1:y2, x1:x2, :);
end
