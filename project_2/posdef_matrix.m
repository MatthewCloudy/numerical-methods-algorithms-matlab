function C = posdef_matrix(n)
% Autor: Mateusz Chmurzynski 304021
% Funckja posdef_matrix generuje losowa symetryczna macierz 
% dodatnio okreslona. Funkcja dziala dobrze dla malych rozmiarow n.
% WEJSCIE:
%          n - wielkosc macierzy kwadratowej
% WYJSCIE:
%          C - macierz symetryczna i dodatnio okreslona n x n

% Losowa macierz i ziarno
A = 10*randi(n,n);

% Poszukiwanie macierzy nieosobliwej
while (det(A) == 0)
    A = rand(n,n);
end % while

% Znoralizowana macierz AA' bedzie zawsze symetryczna i dodatnio 
% okreslona, gdy det(A)~=0
C = A*A'/norm(A*A');

end % function