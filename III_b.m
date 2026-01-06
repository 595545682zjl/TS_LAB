% Part III(B): Block-based DCT thresholding with ZeroPct/PSNR/SSIM
X  = imread('autumn.tif');
Iu = im2gray(X);          % reference image (uint8)
Id = double(Iu);          % for DCT/IDCT

blockSizes = [32 16 8];
Ts = [5 10 20];

Tcol = [];
Bcol = [];
ZeroPct = [];
PSNRv = [];
SSIMv = [];

for b = 1:numel(blockSizes)
    B = blockSizes(b);

    figure;
    sgtitle(sprintf('Block DCT: %dx%d', B, B));

    fprintf('\nBlock DCT results (B=%dx%d):\n', B, B);
    fprintf('%6s %10s %10s %10s\n', 'T', 'ZeroPct(%)', 'PSNR(dB)', 'SSIM');

    for k = 1:numel(Ts)
        T = Ts(k);

        % Block-wise reconstruction (hard-threshold in the DCT domain)
        funRecon = @(blk) idct2( ...
            (abs(dct2(blk.data)) >= T) .* dct2(blk.data) );

        Kd = blockproc(Id, [B B], funRecon);
        Ku = uint8(min(max(Kd, 0), 255));

        % Count non-zero coefficients after thresholding (for ZeroPct)
        funNZ = @(blk) nnz( (abs(dct2(blk.data)) >= T) .* dct2(blk.data) );
        nzMat = blockproc(Id, [B B], funNZ);

        nz_total = sum(nzMat(:));
        total_coeff = numel(Id);
        zeroPct = 100 * (1 - nz_total / total_coeff);

        % Quality metrics
        ps = psnr(Ku, Iu);
        ss = ssim(Ku, Iu);

        fprintf('%6d %10.2f %10.2f %10.4f\n', T, zeroPct, ps, ss);

        Tcol(end+1,1) = T;
        Bcol(end+1,1) = B;
        ZeroPct(end+1,1) = zeroPct;
        PSNRv(end+1,1) = ps;
        SSIMv(end+1,1) = ss;

        subplot(1, numel(Ts), k), imshow(Ku), ...
            title(sprintf('T=%d | Z=%.1f%% | P=%.1f | S=%.3f', ...
            T, zeroPct, ps, ss));
    end
end

TBL = table(Bcol, Tcol, ZeroPct, PSNRv, SSIMv, ...
    'VariableNames', {'BlockSize','T','ZeroPct_percent','PSNR_dB','SSIM'});
disp(TBL);
