clear; close all; clc;

I = imread('cameraman.tif');
I = im2gray(I);

binsList = [4 8 16 32 64 128 256];

%% Figure 1: Images (Original + Equalized)
figure('Name','Histogram Equalization - Images','Color','w');
tiledlayout(2,4,'TileSpacing','compact','Padding','compact');

nexttile; imshow(I); title('Original');

for k = 1:numel(binsList)
    b = binsList(k);
    J = histeq(I,b);
    nexttile; imshow(J); title(sprintf('histeq (bins=%d)', b));
end

%% Figure 2: Histograms (use same x-range; optional same y-limits)
figure('Name','Histogram Equalization - Histograms','Color','w');
tiledlayout(2,4,'TileSpacing','compact','Padding','compact');

% 原图直方图（256 bins 便于对比）
nexttile;
imhist(I,256);
xlim([0 255]);
title('Original hist (256 bins)');

% 先算出所有直方图最大值，用统一 y 轴（更好比较）
hmax = 0;
for k = 1:numel(binsList)
    b = binsList(k);
    J = histeq(I,b);
    h = imhist(J,256);          
    hmax = max(hmax, max(h));
end

for k = 1:numel(binsList)
    b = binsList(k);
    J = histeq(I,b);

    nexttile;
    imhist(J,256);             
    xlim([0 255]);
    ylim([0 hmax]);            
    title(sprintf('Equalized hist (bins=%d)', b));
end
