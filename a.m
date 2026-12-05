function result = a(M,N,omega_1,omega_2)
a_matrix = ones(M,N);

for m = 1:M
    for n = 1:N
        a_matrix(m,n) = exp(1j*omega_1*(m-1)) * exp(1j*omega_2*(n-1));
    end
end

result = a_matrix(:);

end