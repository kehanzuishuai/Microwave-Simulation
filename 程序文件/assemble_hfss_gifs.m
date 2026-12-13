clear; clc;

root = 'C:\Users\PC\Documents\Codex\2026-12-13\kan-k\work\final_figures';
frameRoot = fullfile(root, 'anim_frames');
gifRoot = fullfile(root, 'animations');
if ~exist(gifRoot, 'dir')
    mkdir(gifRoot);
end

names = {
    '01_10GHz_P3_E'
    '02_10GHz_P1P2_0deg_E'
    '03_10GHz_P1P2_180deg_E'
    '04_14GHz_P3_Mode1_E'
    '05_14GHz_P3_Mode2_E'
    '06_10GHz_P3_E_vector'
    '07_10GHz_P3_H_vector'
};

for k = 1:numel(names)
    srcDir = fullfile(frameRoot, names{k});
    dstFile = fullfile(gifRoot, [names{k} '.gif']);
    frameFiles = dir(fullfile(srcDir, '*.png'));
    frameFiles = sort({frameFiles.name});

    for i = 1:numel(frameFiles)
        img = imread(fullfile(srcDir, frameFiles{i}));
        [ind, map] = rgb2ind(img, 256, 'dither');
        if i == 1
            imwrite(ind, map, dstFile, 'gif', ...
                'LoopCount', Inf, 'DelayTime', 0.10, 'WriteMode', 'overwrite');
        else
            imwrite(ind, map, dstFile, 'gif', ...
                'DelayTime', 0.10, 'WriteMode', 'append');
        end
    end
    fprintf('GIF_DONE=%s\n', dstFile);
end
