X = imread('autumn.tif');
I = im2gray(X);

% Add salt-and-pepper noise (density d can be specified)
d = 0.05;    % noise density in [0, 1]; larger values produce more impulses

J = imnoise(I, 'salt & pepper', d);

wins = [3 3; 5 5; 7 7; 9 9];

figure;
subplot(2,3,1), imshow(I), title('Original');
subplot(2,3,2), imshow(J), title(sprintf('S&P noise, d=%.2f', d));

for k = 1:size(wins,1)
    K = medfilt2(J, wins(k,:));
    subplot(2,3,2+k), imshow(K), title(sprintf('Median %dx%d', wins(k,1), wins(k,2)));
end
