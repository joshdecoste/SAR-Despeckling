% Construct the covariance matrix from the truncated ACS

function cov_matrix = sample_cov(x, T_M, T_N)
vec_length = T_M*T_N;                % Number of elements in the vectorized image

% Calculate the full ACS and truncate
acs = sample_r(x);
truncated_acs = truncate(acs, T_M, T_N);


cov_matrix = zeros(vec_length, vec_length, 'like', acs);

for p = 1:vec_length
    for q = 1:vec_length

        % Map vector indices back to their corresponding row and column
        % indices
        row = T_M + mod(p-1,T_M) - mod(q-1,T_M);
        col = T_M + floor((p-1)/T_M) - floor((q-1)/T_M);

        cov_matrix(p,q) = truncated_acs(row, col);
    end
end

end
