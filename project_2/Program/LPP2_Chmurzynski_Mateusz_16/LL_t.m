function [L, L_t] = LL_t(A)
% Autor: Mateusz Chmurzynski 304021
% Funkcja LL_t rozklada macierz A przy pomocy algorytmu 
% Cholesky'ego - Banachiewicza na iloczyn macierzy A = L*L_t
% WEJSCIE:
%     A - macierz
% WYJSCIE:
%     L - macierz dolnotrojkatna
%   L_t - macierz gornotrojkatna, taka ze L_t=L'

% Dlugosc macierzy
n = length(A);

% Alokacja pamieci dla macierzy L
L = zeros(n);

% Pierwszy minor wiodacy
w1 = A(1,1);
L(1,1) = sqrt(w1);
L(2:n,1) = (A(2:n,1))/L(1,1);

% Algorytm
for k=2:n
    w2 = det(A(1:k,1:k));
    L(k,k) = sqrt(w2/w1);
    w1 = w2;
    s = sum(L((k+1):n,1:(k-1)).*L(k,1:(k-1)),2);
    L((k+1):n,k) = (A((k+1):n,k)-s)/L(k,k);
end % for

% Transpozycja
L_t=L';

end % function