% --- Read autumn.tif (robust path) ---
imgName = 'autumn.tif';
p = which(imgName);
if isempty(p)
    p = fullfile(matlabroot,'toolbox','images','imdata',imgName);
end

X = imread(p);
I = rgb2gray(X);            
I = im2double(I);           

% --- 2D DCT ---
J = dct2(I);

% --- Display log magnitude of DCT coefficients ---
figure;
imagesc(log(1 + abs(J)));   
axis image; colorbar;
colormap(jet(64));
title('log(1+|DCT2(I)|)');

% 
K = idct2(J);
fprintf('Reconstruction RMSE = %.4g\n', sqrt(mean((I(:)-K(:)).^2)));
