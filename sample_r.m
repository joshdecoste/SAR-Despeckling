% Calculate the Biased Autocovariance Sequence (ACS)

function acs_matrix = sample_r(x)
[M,N] = size(x);                 % Get the dimensions of the input image
K = 2*M-1;                       % Number of ACS rows
L = 2*N-1;                       % Number of ACS columns

acs_matrix = zeros(K,L,'like',x);

for k = 1:K

    row_shift = k - M;            % Re-index from [1, 2M-1] to [-(M-1), M-1]
    for l = 1:L

        col_shift = l - N;        % Re-index from [1, 2N-1] to [-(N-1), N-1]
        acs_sum = 0;
        for m = 1:M
            for n = 1:N

                % Include only samples that remain within the image boundaries
                if m-row_shift >= 1 && m-row_shift <= M && n-col_shift >= 1 && n-col_shift <= N

                    % Compute the summation
                    acs_sum = acs_sum + x(m,n)*conj(x(m-row_shift,n-col_shift));
                end
            end
        end

        % Store the biased ACS estimate
        acs_matrix(k,l) = (1/(M*N))*acs_sum;
    end
end

end