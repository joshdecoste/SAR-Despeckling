function result = MVM(x, trunc_level)

[M,N] = size(x);
T_M = floor(M*trunc_level);
T_N = floor(N*trunc_level);

% Frequency vectors
omega_1 = linspace(0, M-1, M)*2*pi/M;
omega_2 = linspace(0, N-1, N)*2*pi/N;

% Calculate sample covariance matrix
cov_matrix = sample_cov(x, T_M,T_N);

% Initialize estimates
PSD_MVM_matrix = zeros(M,N);
%X_MVM_matrix = complex(zeros(M,N));

for i = 1:M
    for j = 1:N

        % Steering vector
        a_MN = a(T_M,T_N,omega_1(i),omega_2(j));
        %g_MN = g(x, T_M, T_N, omega_1(i), omega_2(j));

        % Calculate beta and gamma
        beta = a_MN' * (cov_matrix \ a_MN);
        %gamma = a_MN' * (cov_matrix \ g_MN);

        % Equation (19): MVM PSD
        PSD_MVM_matrix(i,j) = real(1 / beta);

        % Equation (20): MVM amplitude spectrum
        %X_MVM_matrix(i,j) = gamma / beta;

    end
end

% Equation (26): RMS spectrum
S_MVM = sqrt(max(PSD_MVM_matrix, 0));

% Equation (28): Combine RMS magnitude with AS phase
result = S_MVM; %.* exp(1j * angle(X_MVM_matrix));

end