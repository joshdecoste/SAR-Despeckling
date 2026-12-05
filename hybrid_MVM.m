function result = hybrid_MVM(x, trunc_level, sub_img, overlap)

[M,N] = size(x);

% Check divisibility
rem_M = mod(M,sub_img);
rem_N = mod(N,sub_img);

if rem_M ~= 0 || rem_N ~= 0

    if rem_M ~= 0
        fprintf('M is not divisible by sub_image_size. Remainder: %d\n', rem_M);
    end

    if rem_N ~= 0
        fprintf('N is not divisible by sub_image_size. Remainder: %d\n', rem_N);
    end

    result = [];
    return;

end

% Pad image to accommodate overlap
x_pad = padarray(x, [overlap overlap],"symmetric","both");

% Initialize PSD estimate
MVM_estimate = zeros(M,N);

% Partition image into subimages
for m = 1:sub_img:M

    for n = 1:sub_img:N

        % Output region boundaries
        row_end = m + sub_img - 1;
        col_end = n + sub_img - 1;

        % Extract subimage including overlap
        sub_image = x_pad(m:(row_end + 2*overlap), n:(col_end + 2*overlap));
        sub_image_ifft = ifftshift(ifft2(sub_image));

        % Calculate PSD
        window = MVM(sub_image_ifft, trunc_level);

        % Remove overlap
        mid_rows = (overlap+1):(overlap+sub_img);
        mid_cols = (overlap+1):(overlap+sub_img);

        % Stitch PSD estimate
        window_mid = window(mid_rows, mid_cols);
        
        MVM_estimate(m:row_end, n:col_end) = window_mid;

    end
end

result = MVM_estimate;

end