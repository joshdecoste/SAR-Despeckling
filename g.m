function result = g(x, K, L, omega_1, omega_2)

[M, N] = size(x);

% Initialize the matrix that will accumulate the weighted patches
g_matrix = zeros(L, K, 'like', x);

% Sum over all valid sliding-window positions
for k = K:M
    for l = L:N

        % Extract the sliding patch in the arrangement of Equation (15)
        x_window = x(k:-1:k-K+1, l:-1:l-L+1).';

        % Weight the entire patch by the exponential terms
        g_matrix = g_matrix + x_window .* exp(-1j*omega_1*(k-1)) .* exp(-1j*omega_2*(l-1));

    end
end

% Normalize by the number of sliding-window positions
g_matrix = g_matrix / ((M-K+1)*(N-L+1));

% Reorder the matrix into a column vector
result = g_matrix(:);

end