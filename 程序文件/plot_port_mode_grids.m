function plot_port_mode_grids()

root = 'C:\Users\PC\Documents\Codex\2026-12-13\kan-k\work';
gridDir = 'C:\Users\PC\AppData\Local\Temp\hfss_export\port_grids';
outDir = fullfile(root, 'final_figures', 'deliverables');
if ~exist(outDir, 'dir')
    mkdir(outDir);
end

specs = {
    'P1M1.fld', '07_P1_Mode1.png', 'P1', 'Mode 1 (TE10)'
    'P1M2.fld', '08_P1_Mode2.png', 'P1', 'Mode 2 (TE20)'
    'P2M1.fld', '09_P2_Mode1.png', 'P2', 'Mode 1 (TE10)'
    'P2M2.fld', '10_P2_Mode2.png', 'P2', 'Mode 2 (TE20)'
    'P3M1.fld', '11_P3_Mode1.png', 'P3', 'Mode 1 (TE10)'
    'P3M2.fld', '12_P3_Mode2.png', 'P3', 'Mode 2 (TE20)'
};

for k = 1:size(specs, 1)
    data = readmatrix(fullfile(gridDir, specs{k,1}), ...
        'FileType', 'text', 'NumHeaderLines', 2);
    plane = specs{k,3};

    ex = data(:,4) + 1i * data(:,5);
    ey = data(:,6) + 1i * data(:,7);
    ez = data(:,8) + 1i * data(:,9);
    emag = sqrt(abs(ex).^2 + abs(ey).^2 + abs(ez).^2);

    if any(strcmp(plane, {'P1', 'P2'}))
        [~, ~, iy] = unique(data(:,2));
        [~, ~, iz] = unique(data(:,3));
        h = max(iy, [], 'all');
        v = max(iz, [], 'all');
        M = zeros(v, h);
        Ex = complex(M);
        Ey = complex(M);
        Ez = complex(M);
        ind = sub2ind([v h], iz, iy);
        M(ind) = emag;
        Ex(ind) = ex;
        Ey(ind) = ey;
        Ez(ind) = ez;
        axis1 = unique(data(:,2)) * 1000;
        axis2 = unique(data(:,3)) * 1000;
        xLabel = 'y (mm)';
        yLabel = 'z (mm)';
    else
        [~, ~, ix] = unique(data(:,1));
        [~, ~, iz] = unique(data(:,3));
        h = max(ix, [], 'all');
        v = max(iz, [], 'all');
        M = zeros(v, h);
        Ex = complex(M);
        Ey = complex(M);
        Ez = complex(M);
        ind = sub2ind([v h], iz, ix);
        M(ind) = emag;
        Ex(ind) = ex;
        Ey(ind) = ey;
        Ez(ind) = ez;
        axis1 = unique(data(:,1)) * 1000;
        axis2 = unique(data(:,3)) * 1000;
        xLabel = 'x (mm)';
        yLabel = 'z (mm)';
    end

    [X, Y] = meshgrid(axis1, axis2);
    peak = max(M, [], 'all');

    fig = figure('Visible', 'off', 'Position', [100 100 1600 820], 'Color', 'w');
    ax = axes(fig, 'Position', [0.08 0.13 0.78 0.75]);
    imagesc(axis1, axis2, M);
    axis xy;
    axis equal tight;
    colormap(ax, turbo(256));
    clim([0 peak * 1.02]);
    cb = colorbar(ax, 'eastoutside');
    cb.Label.String = '|E| (V/m)';
    cb.FontSize = 13;
    cb.LineWidth = 0.8;
    xlabel(xLabel, 'FontSize', 15);
    ylabel(yLabel, 'FontSize', 15);
    title([specs{k,3} ' - ' specs{k,4} ', 14 GHz'], ...
        'FontSize', 23, 'FontWeight', 'bold');
    set(ax, 'FontSize', 13, 'LineWidth', 0.9, 'TickDir', 'out');
    grid on;
    box on;

    % Fixed-length arrows show local polarity without obscuring the field map.
    stepA = max(1, round(numel(axis1) / 20));
    stepB = max(1, round(numel(axis2) / 10));
    sx = 4:stepA:(numel(axis1) - 3);
    sy = 3:stepB:(numel(axis2) - 2);
    [SX, SY] = meshgrid(sx, sy);
    idx = sub2ind(size(M), SY, SX);
    mag = M(idx);
    valid = mag > 0.08 * peak;
    u = zeros(size(mag));
    w = zeros(size(mag));
    u(valid) = real(Ey(idx(valid))) ./ mag(valid);
    w(valid) = real(Ez(idx(valid))) ./ mag(valid);
    u = u * 0.42;
    w = w * 0.42;
    hold(ax, 'on');
    quiver(ax, X(idx), Y(idx), u, w, 0, 'k', ...
        'LineWidth', 0.8, 'MaxHeadSize', 0.35);

    exportgraphics(fig, fullfile(outDir, specs{k,2}), 'Resolution', 200);
    close(fig);
    fprintf('PORT_MODE_DONE=%s peak=%.4g V/m\n', specs{k,2}, peak);
end

end
