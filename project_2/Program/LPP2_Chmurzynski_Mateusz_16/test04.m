function [] = test04
% Autor: Mateusz Chmurzynski 304021
%
% Funkcja test04 testuje funkcje matrix_condMain na macierzach
% diagonalnych o roznej wielkosci. Elementy z glownej przekatnej to 
% wartosci wlasne macierzy (ktore wybieramy losowo). Te dokladne wartosci
% (najwieksza i najmniejsza) bedziemy porownywac z wartosciami obliczonymi
% funkcja matrix_condMain.

% Wielkosci testowanych macierzy
N = [5,10,20,40,80,100,200,500];

% Liczba testow
M = length(N);

% Warunek stopu
st = 1e-14;

% Maksymalna liczba iteracji
it = 100000;

% Wektor wskaznikow uwarunkowania z funkcji matrix_condMain
condF = zeros(1,M);

% Wektor najwiekszych wartosci wlasnych (dokladnych)
lammaxM = zeros(1,M);

% Wektor najwiekszych wartosci wlasnych z funkcji matrix_condMain
lammaxF = zeros(1,M);

% Wektor najmniejszych wartosci wlasnych (dokladnych)
lamminM = zeros(1,M);

% Wektor najmniejszych wartosci wlasnych z funkcji matrix_condMain
lamminF = zeros(1,M);

% Wektor wykonanych iteracji przy liczeniu lammax
itr1 = zeros(1,M);

% Wektor wykonanych iteracji przy liczeniu lammin
itr2 = zeros(1,M);

% Testowanie
for i=1:M
    d = rand(1,N(i));
    A = diag(d);
    [cd, lmax, lmin, it1, it2] = matrix_condMain(A,st,it);
    condF(i) = cd;
    lammaxF(i) = lmax;
    lammaxM(i) = max(d);
    lamminF(i) = lmin;
    lamminM(i) = min(d);
    itr1(i) = it1;
    itr2(i) = it2;
end % for

% Wektor wskaznikow uwarunkowania obliczony na podstawie dokladnych 
% wartosci wlasnych

condM = lammaxM./lamminM;

% Bledy
cond_RERR = abs(condF - condM)./condM;
lammax_ERR = abs(lammaxF - lammaxM);
lammin_ERR = abs(lamminF - lamminM);

% Wyswietlenie wynikow
disp(['---------------------------------------------------******----'...
    '-----------------------------------------------']);
disp(['---------------------------------------------------test04----'...
    '-----------------------------------------------']);
disp(['Funkcja test04 testuje funkcje matrix_condMain na macierzach '...
    'diagonalnych o roznej wielkosci.']);
disp(['Elementy z glownej przekatnej to wartosci wlasne macierzy'...
    ' (ktore wybieramy losowo). Te dokladne wartosci']);
disp(['(najwieksza i najmniejsza) bedziemy porownywac z wartosciami'...
    ' obliczonymi funkcja matrix_condMain.']);
disp('                                                       ');
disp(['Testowano macierzy: ', num2str(M)]);
disp('Wektor wielkosci macierzy: ');
disp(N);
disp(['Warunek stopu: ', num2str(st)]);
disp('                                                       ');
disp('Wektor bledow bezwzglednych dla najwiekszej wartosci wlasnej: ');
disp(lammax_ERR);
disp('Odpowiadajaca liczba iteracji');
disp(itr1);
disp('                                                       ');
disp('Wektor bledow bezwzglednych dla najmniejszej wartosci wlasnej: ');
disp(lammin_ERR);
disp('Odpowiadajaca liczba iteracji');
disp(itr1);
disp('                                                       ');
disp('Wektor bledow wzglednych dla wskaznika uwarunkowania macierzy');
disp(cond_RERR);
disp('                                                       ');
disp(['---------------------------------------------------test04----'...
    '-----------------------------------------------']);
disp(['---------------------------------------------------******----'...
    '-----------------------------------------------']);

end % function