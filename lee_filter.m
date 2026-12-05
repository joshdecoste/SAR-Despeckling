function filtered_image = lee_filter(img, window_size, speckle_mean, speckle_sd)

pad_size = floor(window_size/2);

img_padded = padarray(img, [pad_size pad_size], 'symmetric');

mean = ones(window_size) / window_size^2;

% Calculate the local mean and variance for the original image.
local_mean = conv2(img_padded,mean,"valid");

local_variance = conv2(img_padded.^2, mean, "valid") - local_mean.^2;

% Calculate the approximated mean and variance for the filtered image.
x_mean = local_mean/speckle_mean;

x_variance = max((local_variance - speckle_sd^2 .* x_mean.* x_mean) ./ (speckle_sd^2 + speckle_mean^2), 0);

% Calculate the filtered image
k = (speckle_mean * x_variance) ./ ( x_mean.^2 * speckle_sd^2  + speckle_mean^2 * x_variance);

filtered_image = x_mean + k .* (img - local_mean);

end


% Load image
%I = im2double(imread('test.png'));

% Convert to grayscale if RGB
%if size(I,3) == 3
%    I = rgb2gray(I);
%end

% Extract NxN center section
%N = 64;  % Desired crop size

%[rows, cols] = size(I);

%rowStart = floor((rows - N)/2) + 1;
%colStart = floor((cols - N)/2) + 1;

%I = I(rowStart:rowStart+N-1, colStart:colStart+N-1);

% Apply Lee filter
%windowSize = 7;

%leeImage = leeFilter(I, windowSize, 1, 0.2);

% Display results
%figure;

%subplot(1,2,1);
%imagesc(I);
%axis image;
%colormap gray;
%title('Original SAR Image (Center Crop)');

%subplot(1,2,2);
%imagesc(leeImage);
%axis image;
%colormap gray;
%title('Lee Filtered Image');