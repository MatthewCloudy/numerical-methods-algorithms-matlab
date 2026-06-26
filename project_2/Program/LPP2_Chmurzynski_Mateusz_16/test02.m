function [] = test02
% Autor: Mateusz Chmurzynski 304021
%
% Funkcja test02 bada wskaznik uwarunkowania, najwieksza i najmniejsza
% wartosc wlasna macierzy "minij" z galerii macierzy testowych, 
% ktore obliczane sa na podstawie wzoru 0.25*sec(r*pi/(2*n+1)).^2, 
% gdzie n jest wielkoscia macierzy, a r=1:r i porownuje te wartosci
% z wartosciami uzyskanymi za pomoca funkcji matrix_condMain.

% Wielkosci testowanych macierzy
N = [1,5,10,20,40,80,100,130];

% Liczba testow
M = length(N);

% Warunek stopu
st = 1e-15;

% Maksymalna liczba iteracji
it = 100000;

% Wektor wskaznikow uwarunkowania z funkcji matrix_condMain
condF = zeros(1,M);

% Wektor najwiekszych wartosci wlasnych obliczonych ze wzoru
lammaxM = zeros(1,M);

% Wektor najwiekszych wartosci wlasnych z funkcji matrix_condMain
lammaxF = zeros(1,M);

% Wektor najmniejszych wartosci wlasnych obliczonych ze wzoru
lamminM = zeros(1,M);

% Wektor najmniejszych wartosci wlasnych z funkcji matrix_condMain
lamminF = zeros(1,M);

% Wektor wykonanych iteracji przy liczeniu lammax
itr1 = zeros(1,M);

% Wektor wykonanych iteracji przy liczeniu lammin
itr2 = zeros(1,M);

% Testowanie
for i=1:M
    A = gallery('minij',N(i));
    [cd, lmax, lmin, it1, it2] = matrix_condMain(A,st,it);
    condF(i) = cd;
    r = 1:N(i);
    b = 0.25*sec(r*pi/(2*N(i)+1)).^2;
    lammaxF(i) = lmax;
    lammaxM(i) = max(b);
    lamminF(i) = lmin;
    lamminM(i) = min(b);
    itr1(i) = it1;
    itr2(i) = it2;
end % for

% Wektor wskaznikow uwarunkowania obliczony na podstawie wartosci wlasnych
% z jawnego wzoru, podanego w specyfikacji tej funkcji
condM = lammaxM./lamminM;

% Bledy
cond_RERR = abs(condF - condM)./condM;
lammax_ERR = abs(lammaxF - lammaxM);
lammin_ERR = abs(lamminF - lamminM);

% Wyswietlenie wynikow
disp(['---------------------------------------------------******----'...
    '-----------------------------------------------']);
disp(['---------------------------------------------------test02----'...
    '-----------------------------------------------']);
disp('                                                       ');
disp(['Funkcja test02 bada wskaznik uwarunkowania,'...
    ' najwieksza i najmniejsza wartosc wlasna macierzy "minij"']);
disp(['z galerii macierzy testowych, ktore obliczane sa na podstawie'...
    ' wzoru 0.25*sec(r*pi/(2*n+1)).^2,']);
disp(['gdzie n jest wielkoscia macierzy, a r=1:r i porownuje te '...
    ' z wartosciami uzyskanymi za pomoca']);
disp('funkcji matrix_condMain.');
disp('                                                       ');
disp(['Testowano macierzy: ', num2str(M)]);
disp('Wektor wielkosci macierzy: ');
disp(N);
disp(['Warunek stopu: ', num2str(st)]);
disp('                                                       ');
disp('Wektor bledow bezwzglednych dla najwiekszej wartosci wlasnej: ');
disp(lammax_ERR);
disp('Odpowiadajaca liczba iteracji: ');
disp(itr1);
disp('                                                       ');
disp('Wektor bledow bezwzglednych dla najmniejszej wartosci wlasnej: ');
disp(lammin_ERR);
disp('Odpowiadajaca liczba iteracji: ');
disp(itr1);
disp('                                                       ');
disp('Wektor bledow wzglednych dla wskaznika uwarunkowania macierzy');
disp(cond_RERR);
disp('                                                       ');
disp(['---------------------------------------------------test02----'...
    '-----------------------------------------------']);
disp(['---------------------------------------------------******----'...
    '-----------------------------------------------']);

end % function