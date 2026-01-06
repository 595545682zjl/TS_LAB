%% Part 1(b) — FFT of synthetic signals
clear; close all; clc;

N = 256;

% 1) Impulse grid
Ps = [8 16 32];
for k = 1:numel(Ps)
    P = Ps(k);
    imp = zeros(N);
    imp(1:P:end, 1:P:end) = 1;
    show_img_and_spectrum(imp, sprintf('Impulse grid (P=%d)', P));
end

% 2) Sinusoidal stripes
[x, y] = meshgrid(0:N-1, 0:N-1);

fx = 8/N;
sin_vert = 0.5 + 0.5*cos(2*pi*fx*x);
show_img_and_spectrum(sin_vert, 'Sinusoidal stripes (vertical)');

fdiag = 8/N;
sin_diag = 0.5 + 0.5*cos(2*pi*fdiag*(x + y));
show_img_and_spectrum(sin_diag, 'Sinusoidal stripes (diagonal)');

% 3) Checkerboard pattern
cb = checkerboard(8, N/16, N/16) > 0.5;
cb = double(cb);
show_img_and_spectrum(cb, 'Checkerboard');

% 4) Gaussian noise (non-periodic)
noise_img = randn(N);
show_img_and_spectrum(noise_img, 'Gaussian noise');

% -------- Helper function --------
function show_img_and_spectrum(I, nameStr)
    F = fft2(I);
    S = log(1 + abs(fftshift(F)));

    figure('Name', nameStr);
    subplot(1,2,1);
    imshow(I, []); colormap gray; axis image;
    title(['Image: ', nameStr]);

    subplot(1,2,2);
    imshow(S, []); colormap gray; axis image;
    title('log(1 + |fftshift(FFT)|)');
end
