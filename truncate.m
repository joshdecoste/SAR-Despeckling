% Truncate the ACS matrix to retain the central portion

function trunc_matrix = truncate(X, T_M, T_N)
[M,N] = size(X);                 

% Find the center indices
row_center = (M+1)/2;
row_start = row_center - (T_M-1); % First retained row
row_end = row_center + (T_M-1);   % Last retained row

col_center = (N+1)/2;
col_start = col_center - (T_N-1); % First retained column
col_end = col_center + (T_N-1);   % Last retained column

% Extract the central portion of the ACS matrix
trunc_matrix = X(row_start:row_end, col_start:col_end);
end