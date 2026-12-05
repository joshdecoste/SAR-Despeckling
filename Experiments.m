%% Open SICD file

%filename = 'Semisopochnoi_SICD.nitf';
filename = 'Indiana_SAR_SICD.nitf';
%filename = '2023-11-19-16-12-16_UMBRA-05_SICD.nitf';

readerobj = open_reader(filename);
meta = read_sicd_meta(filename);

row_ss = meta.Grid.Row.SS;
col_ss = meta.Grid.Col.SS;
%% Semisopochnoi SAR Image Section

% Mountain Ridge
col_start = 19651;
col_end = 20002;

row_start =  18251;
row_end = 18750;

% Extract SAR patch
complex_data = readerobj.read_chip( ...
    [col_start col_end], ...
    [row_start row_end]);

% Check dimensions
size(complex_data)

readerobj.close();
%% Indiana SAR Image Sections

% Farm Field
col_start = 26751;
col_end = 27750;

row_start = 16561;
row_end = 17060;

% Farm Building
%col_start = 25251;
%col_end = 26250;

%row_start = 16561;
%row_end = 17060;

% Corner Reflector
%col_start = 25251 + 400 + 100 + 50 - 2;
%col_end = 26250 - 300 - 100 + 2 + 2;

%row_start = 16561 + 350 + 70 - 5 + 2;
%row_end = 17060 - 50 + 2 - 1 - 2;

% Extract SAR patch
complex_data = readerobj.read_chip( ...
    [col_start col_end], ...
    [row_start row_end]);

% Check dimensions
size(complex_data)

%readerobj.close();
%% Road SAR Image Section

%Road Image
%col_start = 2500;
%col_end   = 2799;

%row_start = 2500;
%row_end   = 2999;

% Corner Reflector
col_start = 3070;
col_end   = 3105-4;

row_start = 2900;
row_end   = 2959-8;

% Extract SAR patch
complex_data = readerobj.read_chip( ...
    [col_start col_end], ...
    [row_start row_end]);

% Check dimensions
size(complex_data)

%readerobj.close();
%% Calculate Intensity

intensity = abs(complex_data).^2;

intensity_dB = 10*log10(intensity);
%% Uniform Region of Interest (ROI)

% Mountain Ridge Uniform ROI
% Define top-left 100x100 region
%roi_rows = 1:100;
%roi_cols = 1:100;

% Farm Field Uniform ROI
% Define top-left 100x100 region
roi_rows = 1:100;
roi_cols = 1:100;

% Farm Building Uniform ROI
% Define bottom-left 100x100 region
%roi_rows = size(intensity, 1)-99:size(intensity, 1);
%roi_cols = size(intensity, 2)-99:size(intensity, 2);

% Road Image Uniform ROI
% Define top-right 100x100 region
%roi_rows = 1:100;
%roi_cols = size(intensity, 2)-99:size(intensity, 2);

%% Apply Lee filter Measured Standard Deviation
windowSize = 7;

% SD of the Uniform ROI
std_roi = intensity(roi_rows, roi_cols);

lee_std = std(std_roi(:));

disp(lee_std)

% Apply Filter
lee_intensity_m = lee_filter(intensity, windowSize, 1, lee_std);

lee_intensity_m_dB = 10*log10(lee_intensity_m + eps);
%% Apply Lee filter 0.3 Standard Deviation
windowSize = 7;

lee_intensity_3 = lee_filter(intensity, windowSize, 1, 0.3);

lee_intensity_3_dB = 10*log10(lee_intensity_3 + eps);
%% Apply Lee filter 0.7 Standard Deviation
windowSize = 7;

lee_intensity_7 = lee_filter(intensity, windowSize, 1, .7);

lee_intensity_7_dB = 10*log10(lee_intensity_7 + eps);
%% Calculate MVM Estimate 100%
trunc_level = 1.0;
sub_img = 4;
overlap = 4;

MVM_100 = hybrid_MVM(complex_data, trunc_level, sub_img, overlap);

MVM_100_int = abs(MVM_100).^2;
MVM_100_int_dB = 10*log10(MVM_100_int);
%% Calculate MVM Estimate 50%
trunc_level = .5;
sub_img = 4;
overlap = 4;

MVM_50 = hybrid_MVM(complex_data, trunc_level, sub_img, overlap);

MVM_50_int = abs(MVM_50).^2;
MVM_50_int_dB = 10*log10(MVM_50_int);
%% Display intensity (dB)

figure;

imshow(intensity_dB, []);

daspect([col_ss, row_ss, 1]);
axis on

colormap gray;
c = colorbar;
limits = clim;
c.Ticks = unique([ceil(limits(1)), c.Ticks, floor(limits(2))]);

title('Intensity (dB)');
%% Display Lee Filtered Measured SD Intensity (dB)

figure;

imshow(lee_intensity_m_dB, []);

daspect([col_ss, row_ss, 1]);
axis on

colormap gray;
c = colorbar;
limits = clim;
c.Ticks = unique([ceil(limits(1)), c.Ticks, floor(limits(2))]);

title(sprintf('Lee Filter SD = %g Intensity (dB)', lee_std));
%% Display Lee Filtered 0.3 Intensity (dB)

figure;

imshow(lee_intensity_3_dB, []);

daspect([col_ss, row_ss, 1]);
axis on

colormap gray;
c = colorbar;
limits = clim;
c.Ticks = unique([ceil(limits(1)), c.Ticks, floor(limits(2))]);

title('Lee Filter SD = 0.3 Intensity (dB)');
%% Display Lee Filtered 0.7 Intensity (dB)

figure;

imshow(lee_intensity_7_dB, []);

daspect([col_ss, row_ss, 1]);
axis on;

colormap gray;
c = colorbar;
limits = clim;
c.Ticks = unique([ceil(limits(1)), c.Ticks, floor(limits(2))]);

title('Lee Filter SD = 0.7 Intensity (dB)');
%% Plot MVM 100% Intensity (dB)

figure;

imshow(MVM_100_int_dB, []);

daspect([col_ss, row_ss, 1]);
axis on;

colormap gray;
c = colorbar;
limits = clim;
c.Ticks = unique([ceil(limits(1)), c.Ticks, floor(limits(2))]);

title('MVM 100% Intensity (dB)');
%% Plot MVM 50% Intensity (dB)

figure;

imshow(MVM_50_int_dB, []);

daspect([col_ss, row_ss, 1]);
axis on;

colormap gray;
c = colorbar;
limits = clim;
c.Ticks = unique([ceil(limits(1)), c.Ticks, floor(limits(2))]);

title('MVM 50% Intensity (dB)');
%% Compare Estimates - ROI

Method = ["Original"; "Lee M"; "Lee 0.3"; "Lee 0.7"; "MVM 100%"; "MVM 50%"];

% Define top-right 50x50 region
%rows = size(intensity, 1)-49:size(intensity, 1);
rows = 1:50;
cols = size(intensity, 2)-49:size(intensity, 2);

% Extract the Uniform ROI
original_roi = intensity(roi_rows, roi_cols);
lee_m_roi = lee_intensity_m(roi_rows, roi_cols);
lee_3_roi = lee_intensity_3(roi_rows, roi_cols);
lee_7_roi = lee_intensity_7(roi_rows, roi_cols);
MVM_100_roi = MVM_100_int(roi_rows, roi_cols);
MVM_50_roi = MVM_50_int(roi_rows, roi_cols);

CC1 = corrcoef(intensity(:), intensity(:));
CC2 = corrcoef(intensity(:), lee_intensity_m(:));
CC3 = corrcoef(intensity(:), lee_intensity_3(:));
CC4 = corrcoef(intensity(:), lee_intensity_7(:));
CC5 = corrcoef(intensity(:), MVM_100_int(:));
CC6 = corrcoef(intensity(:), MVM_50_int(:));

cc = [CC1(1,2); CC2(1,2); CC3(1,2); CC4(1,2); CC5(1,2); CC6(1,2)];

% Calculate equivalent number of looks (ENL)
enl = [ENL(original_roi);
    ENL(lee_m_roi);
    ENL(lee_3_roi);
    ENL(lee_7_roi);
    ENL(MVM_100_roi);
    ENL(MVM_50_roi)];

% Calculate structural similarity index (SSI)
ssi = [SSI(original_roi, original_roi);
    SSI(original_roi, lee_m_roi);
    SSI(original_roi, lee_3_roi);
    SSI(original_roi, lee_7_roi);
    SSI(original_roi, MVM_100_roi);
    SSI(original_roi, MVM_50_roi)];

% Calculate edge saving index (ESI)
esi = [ESI(intensity, intensity);
    ESI(intensity, lee_intensity_m);
    ESI(intensity, lee_intensity_3);
    ESI(intensity, lee_intensity_7);
    ESI(intensity, MVM_100_int);
    ESI(intensity, MVM_50_int)];

% Display results
values = table(Method, cc, enl, ssi, esi);
disp(values);

%% Moving average filter comparison - 3-dB

filter_sizes = [1 3 5 7];

% Store results
diameters = zeros(length(filter_sizes), 1);
max_values = zeros(length(filter_sizes), 1);
radii = zeros(length(filter_sizes), 1);

for k = 1:length(filter_sizes)

    N = filter_sizes(k);

    % Apply moving average filter
    avg_int = imboxfilt(intensity, N);

    % Convert to dB
    avg_int_dB = 10*log10(avg_int);

    % Find global maximum
    [max_value, idx] = max(avg_int_dB(:));
    [r_max, c_max] = ind2sub(size(avg_int_dB), idx);

    % Define 3 dB threshold
    threshold = max_value - 10*log10(2);

    % Find pixels within 3 dB
    [row, col] = find(avg_int_dB >= threshold);

    % Calculate circle center and radius
    center_col = (min(col) + max(col)) / 2;
    center_row = (min(row) + max(row)) / 2;

    radius = max(sqrt((col - center_col).^2 + ...
        (row - center_row).^2));

    % Calculate diameter
    diameter = 2 * radius;

    % Store results
    diameters(k) = diameter;
    max_values(k) = max_value;
    radii(k) = radius;

    % Display image
    figure;
    imagesc(avg_int_dB);
    colormap turbo;
    axis image;
    colorbar;
    hold on;

    % Draw 3 dB circle
    viscircles([center_col, center_row], radius, ...
        'Color', 'b', 'LineWidth', 1.5);

    % Mark maximum pixel
    plot(c_max, r_max, 'r.', 'MarkerSize', 25);

    title(sprintf('%dx%d Filter | 3 dB Diameter = %.2f pixels', ...
        N, N, diameter));

    hold off;

end

% Display comparison table
results = table(filter_sizes', max_values, radii, diameters, ...
    'VariableNames', {'Filter_Size', 'Maximum_dB', ...
    'Radius_pixels', 'Diameter_pixels'});

disp(results);
%% MVM Filter Comparison - 3-dB

trunc_levels = [1.0 0.5 0.2 0.1];

sub_img = 4;
overlap = 8;

% Store results
diameters = zeros(length(trunc_levels), 1);
radii = zeros(length(trunc_levels), 1);
max_values = zeros(length(trunc_levels), 1);
execution_times = zeros(length(trunc_levels), 1);

for k = 1:length(trunc_levels)

    trunc_level = trunc_levels(k);

    % Start timing filter execution
    tic;

    % Calculate MVM Estimate
    MVM = hybrid_MVM(complex_data, trunc_level, sub_img, overlap);

    % Record filter execution time
    execution_times(k) = toc;

    % Convert to intensity and dB
    MVM_int = abs(MVM).^2;
    MVM_int_dB = 10*log10(MVM_int);

    % Find global maximum
    [max_value, idx] = max(MVM_int_dB(:));
    [r_max, c_max] = ind2sub(size(MVM_int_dB), idx);

    % Define 3 dB threshold
    threshold = max_value - 10*log10(2);

    % Find pixels within 3 dB
    [row, col] = find(MVM_int_dB >= threshold);

    % Calculate circle center and radius
    center_col = (min(col) + max(col)) / 2;
    center_row = (min(row) + max(row)) / 2;

    radius = max(sqrt((col - center_col).^2 + ...
        (row - center_row).^2));

    % Calculate diameter
    diameter = 2 * radius;

    % Store results
    diameters(k) = diameter;
    radii(k) = radius;
    max_values(k) = max_value;

    % Display image
    figure;
    imagesc(MVM_int_dB);
    colormap turbo;
    axis image;
    colorbar;
    hold on;

    % Draw 3 dB circle
    viscircles([center_col, center_row], radius, ...
        'Color', 'b', 'LineWidth', 1.5);

    % Mark maximum pixel
    plot(c_max, r_max, 'r.', 'MarkerSize', 25);

    title(sprintf(['MVM %.0f%% | 3 dB Diameter = %.2f pixels ' ...
        '| Time = %.4f s'], ...
        trunc_level*100, diameter, execution_times(k)));

    hold off;

end

% Display comparison table
results = table(trunc_levels', max_values, radii, diameters, ...
    execution_times, ...
    'VariableNames', {'Truncation_Level', 'Maximum_dB', ...
    'Radius_pixels', 'Diameter_pixels', 'Execution_Time_s'});

disp(results);

%% MVM Filter Comparison - Correlation vs. Overlap

trunc_level = 0.5;
overlap_values = [0 2 4 8 10 16];

sub_img = 4;

% Store results
CC_values = zeros(length(overlap_values), 1);
execution_times = zeros(length(overlap_values), 1);

for k = 1:length(overlap_values)

    overlap = overlap_values(k);

    % Start timing filter execution
    tic;

    % Calculate MVM Estimate
    MVM = hybrid_MVM(complex_data, trunc_level, sub_img, overlap);

    % Record filter execution time
    execution_times(k) = toc;

    % Convert to intensity
    MVM_50_int = abs(MVM).^2;

    % Calculate correlation coefficient
    C = corrcoef(intensity(:), MVM_50_int(:));
    CC_values(k) = C(1,2);

    % Display image
    figure;
    imagesc(10*log10(MVM_50_int));
    colormap turbo;
    axis image;
    colorbar;

    title(sprintf('MVM | Overlap = %d | CC = %.4f | Time = %.4f s', ...
        overlap, CC_values(k), execution_times(k)));

end

% Display comparison table
results = table(overlap_values', CC_values, execution_times, ...
    'VariableNames', {'Overlap', 'Correlation_Coefficient', 'Execution_Time_s'});

disp(results);

%% Display image
figure;
imagesc(10*log10(abs(complex_data).^2));
colormap turbo;
axis image;
colorbar;

title('Original');
