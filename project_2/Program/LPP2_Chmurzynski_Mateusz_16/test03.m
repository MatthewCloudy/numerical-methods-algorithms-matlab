function [] = test03
% Autor: Mateusz Chmurzynski 304021
%
% Funkcja test03 bada wskaznik uwarunkowania, najwieksza i najmniejsza
% wartosc wlasna macierzy "randcorr" z galerii macierzy testowych, 
% ktore precyzujemy sami (generujemy losowe wartosci wlasne funkcja rand)
% i porownuje te dokladne wartosci z wartosciami uzyskanymi 
% za pomoca funkcji matrix_condMain.

% Wielkosci testowanych macierzy
N = [5,10,20,40,80,100,200];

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
    eg = N(i)*d/sum(d);
    A = gallery('randcorr',eg);
    [cd, lmax, lmin, it1, it2] = matrix_condMain(A,st,it);
    condF(i) = cd;
    lammaxF(i) = lmax;
    lammaxM(i) = max(eg);
    lamminF(i) = lmin;
    lamminM(i) = min(eg);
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
disp(['---------------------------------------------------test03----'...
    '-----------------------------------------------']);
disp(['Funkcja test03 bada wskaznik uwarunkowania, najwieksza'...
    ' i najmniejsza wartosc wlasna macierzy "randcorr"']);
disp(['z galerii macierzy testowych, ktore precyzujemy sami'... 
    ' (generujemy losowe wartosci wlasne funkcja rand)']);
disp(['i porownujemy te dokladne wartosci z wartosciami uzyskanymi'...
    ' za pomoca funkcji matrix_condMain.']);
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
disp(['---------------------------------------------------test03----'...
    '-----------------------------------------------']);
disp(['---------------------------------------------------******----'...
    '-----------------------------------------------']);

end % function