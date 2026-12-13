function plot_cut_plane_grid()

root = 'C:\Users\PC\Documents\Codex\2026-12-13\kan-k\work';
gridFile = 'C:\Users\PC\AppData\Local\Temp\hfss_gridrun\cut_z5p08.fld';
outFile = fullfile(root, 'final_figures', 'deliverables', ...
    '27_10GHz_CenterPlane_MagE.png');

data = readmatrix(gridFile, 'FileType', 'text', 'NumHeaderLines', 2);
ex = data(:,4) + 1i * data(:,5);
ey = data(:,6) + 1i * data(:,7);
ez = data(:,8) + 1i * data(:,9);
emag = sqrt(abs(ex).^2 + abs(ey).^2 + abs(ez).^2);

x = unique(data(:,1)) * 1000;
y = unique(data(:,2)) * 1000;
[~, ~, ix] = unique(data(:,1));
[~, ~, iy] = unique(data(:,2));
M = zeros(numel(y), numel(x));
M(sub2ind(size(M), iy, ix)) = emag;

[X, Y] = meshgrid(x, y);
outlineX = [-35, 57.86, 57.86, 22.86, 22.86, 0, 0, -35];
outlineY = [0, 0, 22.86, 22.86, -35, -35, 0, 0];
inside = inpolygon(X, Y, outlineX, outlineY);
M(~inside) = NaN;

fig = figure('Visible', 'off', 'Position', [100 100 1600 900], 'Color', 'w');
ax = axes(fig, 'Position', [0.08 0.13 0.77 0.75]);
imagesc(x, y, M, 'AlphaData', ~isnan(M));
set(ax, 'YDir', 'normal');
axis equal tight;
colormap(ax, turbo(256));
clim([0 4500]);
cb = colorbar(ax, 'eastoutside');
cb.Label.String = '|E| (V/m)';
cb.FontSize = 13;
xlabel('x (mm)', 'FontSize', 15);
ylabel('y (mm)', 'FontSize', 15);
title('E magnitude on the Z = 5.08 mm plane, 10 GHz', ...
    'FontSize', 22, 'FontWeight', 'bold');
set(ax, 'FontSize', 13, 'LineWidth', 0.9, 'TickDir', 'out');
grid on;
box on;
hold(ax, 'on');
plot(ax, outlineX, outlineY, 'k-', 'LineWidth', 1.4);

exportgraphics(fig, outFile, 'Resolution', 200);
close(fig);
disp('CENTER_PLANE_DONE');

end
