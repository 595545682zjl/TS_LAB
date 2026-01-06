X = imread('autumn.tif');
I = im2gray(X);

densities = [0.02 0.05 0.10 0.20];  
w = [3 3];                          

for i = 1:numel(densities)
    d = densities(i);
    J = imnoise(I, 'salt & pepper', d);
    K = medfilt2(J, w);

    subplot(4,2,2*i-1), imshow(J), title(sprintf('Noise d=%.2f', d));
    subplot(4,2,2*i),   imshow(K), title(sprintf('Median %dx%d', w(1), w(2)));
end
