%% Part I - Q3 Hadamard Transform
clear; close all; clc;

% --- read a standard image (robust path) ---
imgName = 'cameraman.tif';
p = which(imgName);
if isempty(p)
    p = fullfile(matlabroot,'toolbox','images','imdata',imgName);
end

I = imread(p);
if ndims(I)==3, I = rgb2gray(I); end
I = im2double(I);

% --- Hadamard needs size = power of 2 (choose 128 or 256) ---
N = 256;
I = imresize(I,[N N]);

% --- Build normalized Hadamard matrix ---
H = hadamard(N);
Hn = H / sqrt(N);           % orthonormal

% --- 2D Hadamard transform ---
T = Hn * I * Hn';

% --- Visualize coefficients (dynamic range is huge, so log is used) ---
S = log(1 + abs(T));

% --- Inverse transform (reconstruction) ---
Irec = Hn' * T * Hn;

% --- Show results ---
figure('Name','Hadamard Transform');
subplot(1,3,1); imshow(I,[]);    title('Original');
subplot(1,3,2); imshow(S,[]);    title('log(1+|Hadamard coeff|)');
subplot(1,3,3); imshow(Irec,[]); title('Reconstructed');

fprintf('RMSE = %.4g\n', sqrt(mean((I(:)-Irec(:)).^2)));
