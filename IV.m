% ---------- Part IV: Design Study for 4:1 DCT Block Compression ----------
X  = imread('autumn.tif');
Iu = im2gray(X);                       % uint8
Iu = imresize(Iu, [128 128]);          % approx 128x128 as required
I0 = im2double(Iu);                    % [0,1] for noise

% Gaussian noise setting (choose one; keep it fixed for the "noisy case")
sigma = 0.05;                          % std in [0,1], adjust if needed
In = I0 + sigma * randn(size(I0));
In = min(max(In,0),1);                 % clip to [0,1]
In_u = uint8(round(In*255));           % uint8 noisy image

blockSizes = [8 16];

% Two cases: noiseless and noisy
cases = {
    struct('name','Noiseless','img_u',Iu,'ref_u',Iu), ...
    struct('name','Noisy (Gaussian)','img_u',In_u,'ref_u',Iu) ...
};

for ci = 1:numel(cases)
    caseName = cases{ci}.name;
    img_u = cases{ci}.img_u;           % image to be transmitted (uint8)
    ref_u = cases{ci}.ref_u;           % reference for quality (use clean image)

    fprintf('\n===== %s =====\n', caseName);

    for bi = 1:numel(blockSizes)
        B = blockSizes(bi);

        % --- 1) Block DCT of the to-be-transmitted image ---
        Id = double(img_u);
        C  = blockproc(Id, [B B], @(blk) dct2(blk.data));

        % --- 2) Choose a GLOBAL threshold T so that ~25% coefficients remain ---
        absC = abs(C(:));
        absC_sorted = sort(absC, 'descend');

        keepRatio = 0.25;                              % 4:1 requirement
        Kkeep = max(1, round(keepRatio * numel(absC_sorted)));
        T = absC_sorted(Kkeep);                        % keep abs(C) >= T

        % Thresholding
        Cth = C;
        Cth(abs(Cth) < T) = 0;

        % --- 3) Reconstruct ---
        Krec_d = blockproc(Cth, [B B], @(blk) idct2(blk.data));
        Krec_u = uint8(min(max(Krec_d,0),255));

        % --- 4) Metrics ---
        ZeroPct = 100*(1 - nnz(Cth)/numel(Cth));
        P = psnr(Krec_u, ref_u);
        S = ssim(Krec_u, ref_u);

        fprintf('B=%2d  T=%8.2f  ZeroPct=%6.2f%%  PSNR=%6.2f dB  SSIM=%6.4f\n', ...
            B, T, ZeroPct, P, S);

        % --- 5) Visualisation ---
        figure;
        subplot(1,3,1), imshow(img_u), title(sprintf('%s input', caseName));
        subplot(1,3,2), imshow(Krec_u), title(sprintf('Reconstructed (B=%d)', B));
        subplot(1,3,3), imshow(abs(double(Krec_u)-double(ref_u)), []), title('|Error| vs clean');
        sgtitle(sprintf('%s | B=%d | T=%.2f | Zero=%.1f%% | PSNR=%.1f | SSIM=%.3f', ...
            caseName, B, T, ZeroPct, P, S));
    end
end
