% ---- Read image robustly ----
[X, map] = imread('trees.tif');
if ~isempty(map)
    X = ind2rgb(X, map);
end
I = im2gray(X);

% ---- (1) run given edge detectors ----
figure;
subplot(2,2,1), imshow(edge(I,'sobel')),   title('Sobel');
subplot(2,2,2), imshow(edge(I,'roberts')), title('Roberts');
subplot(2,2,3), imshow(edge(I,'prewitt')), title('Prewitt');
subplot(2,2,4), imshow(edge(I,'log')),     title('LoG');

% ---- (2) keep only edges with orientation ±45° ----
Id = im2double(I);

[Gx, Gy] = imgradientxy(Id, 'sobel');
[mag, gradDir] = imgradient(Gx, Gy);   % gradient direction in degrees [-180,180]

edgeDir = mod(gradDir + 90, 180);      % edge direction in [0,180)

tol = 10;                               % direction tolerance (degrees)
orientMask = (abs(edgeDir - 45) <= tol) | (abs(edgeDir - 135) <= tol);

T = prctile(mag(:), 90);                % magnitude threshold
magMask = mag >= T;

E45 = orientMask & magMask;
E45 = bwmorph(E45, 'thin', Inf);

figure;
imshow(E45);
title('Edges near \pm45^\circ');
