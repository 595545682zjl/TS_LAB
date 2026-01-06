I = im2double(imread('cameraman.tif'));
F = fft2(I);
S = log(1 + abs(fftshift(F)));
imshow(I);
figure;
imshow(S,[]); title('log magnitude spectrum');
