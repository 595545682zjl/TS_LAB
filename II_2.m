% --- Core: histogram specification (matching) ---
X = imread('cameraman.tif');
if size(X,3)==3, I = rgb2gray(X); else, I = X; end

L = 256;
hI = imhist(I, L);          % original histogram (counts)
pI = hI / sum(hI);          % normalised histogram (probabilities)
cdfI = cumsum(pI);          % CDF of the original image

% pT is provided by (a) or (b) below (length L and sum(pT)=1)
pT = ...

cdfT = cumsum(pT);          % CDF of the target distribution

% Build the look-up table (LUT) by CDF matching
LUT = zeros(L,1,'uint8');
for r = 1:L
    [~, z] = min(abs(cdfT - cdfI(r)));
    LUT(r) = uint8(z-1);
end

% Apply LUT to obtain the histogram-specified image
J = LUT(double(I)+1);

figure;
subplot(2,2,1), imshow(I),  title('Original');
subplot(2,2,2), imhist(I),  title('Original histogram');
subplot(2,2,3), imshow(J),  title('Modified');
subplot(2,2,4), imhist(J),  title('Modified histogram');

%% (a) Target histogram provided as a file
hT = load('target_hist.txt');   % target histogram data (counts or probabilities)
hT = hT(:);
pT = hT / sum(hT);              % normalise to a probability histogram

%% (b) Target histogram provided as a function
z = (0:255)';                   % grey levels 0..255
mu = 120; 
sigma = 30;
f = exp(-0.5*((z-mu)/sigma).^2);  % target distribution (unnormalised)
pT = f / sum(f);                  % normalise to a probability histogram
