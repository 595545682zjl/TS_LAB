%% Part 1c: Phase(A) + Magnitude(B)
clear; close all; clc;

% --- Read images ---
A = im2double(imread('cameraman.tif'));
B = im2double(imread('coins.png'));


if ndims(A)==3, A = rgb2gray(A); end
if ndims(B)==3, B = rgb2gray(B); end

% --- Resize to same size (important!) ---
A = imresize(A, [256 256]);
B = imresize(B, [256 256]);

% --- FFT ---
FA = fft2(A);
FB = fft2(B);

magA = abs(FA);    phA = angle(FA);
magB = abs(FB);    phB = angle(FB);

% --- Construct new spectra ---
Fnew1 = magB .* exp(1j * phA);   % Mag(B) + Phase(A)
Fnew2 = magA .* exp(1j * phB);   % (可选对照) Mag(A) + Phase(B)

% --- Inverse FFT to get images ---
Inew1 = real(ifft2(Fnew1));
Inew2 = real(ifft2(Fnew2));

% --- Display (use [] to auto-scale) ---
figure('Name','Part 1c: Phase/Magnitude Swap');

subplot(3,3,1); imshow(A,[]); title('A (spatial)');
subplot(3,3,2); imshow(B,[]); title('B (spatial)');
subplot(3,3,3); axis off; text(0,0.5,'Compare results below','FontSize',12);

subplot(3,3,4); imshow(log(1+abs(fftshift(FA))),[]); title('log|FFT(A)|');
subplot(3,3,5); imshow(log(1+abs(fftshift(FB))),[]); title('log|FFT(B)|');
subplot(3,3,6); axis off;

subplot(3,3,7); imshow(Inew1,[]); title('Mag(B) + Phase(A)');
subplot(3,3,8); imshow(Inew2,[]); title('Mag(A) + Phase(B)');
subplot(3,3,9); axis off; text(0,0.5,'Usually looks like phase source','FontSize',12);
