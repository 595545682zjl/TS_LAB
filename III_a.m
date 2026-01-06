% Part III(A): Full-image DCT thresholding with ZeroPct/PSNR/SSIM
X  = imread('autumn.tif');
Iu = im2gray(X);                 % reference image (uint8)
Id = double(Iu);                 % for DCT/IDCT

J = dct2(Id);

Ts = [5 10 20 40];

ZeroPct = zeros(numel(Ts), 1);
PSNRv   = zeros(numel(Ts), 1);
SSIMv   = zeros(numel(Ts), 1);

figure;
subplot(2,3,1), imshow(Iu), title('Original');

fprintf('Full-image DCT results:\n');
fprintf('%6s %12s %10s %10s\n', 'T', 'ZeroPct(%)', 'PSNR(dB)', 'SSIM');

for k = 1:numel(Ts)
    T = Ts(k);

    % Hard-threshold DCT coefficients
    Jt = J;
    Jt(abs(Jt) < T) = 0;

    % Reconstruct
    Kd = idct2(Jt);
    Ku = uint8(min(max(Kd, 0), 255));

    % Metrics
    ZeroPct(k) = 100 * (1 - nnz(Jt) / numel(Jt));
    PSNRv(k)   = psnr(Ku, Iu);
    SSIMv(k)   = ssim(Ku, Iu);

    fprintf('%6d %12.2f %10.2f %10.4f\n', T, ZeroPct(k), PSNRv(k), SSIMv(k));

    subplot(2,3,1+k), imshow(Ku), ...
        title(sprintf('T=%d | Z=%.1f%% | P=%.1f | S=%.3f', ...
        T, ZeroPct(k), PSNRv(k), SSIMv(k)));
end

TBL = table(Ts(:), ZeroPct, PSNRv, SSIMv, ...
    'VariableNames', {'T','ZeroPct_percent','PSNR_dB','SSIM'});
disp(TBL);
