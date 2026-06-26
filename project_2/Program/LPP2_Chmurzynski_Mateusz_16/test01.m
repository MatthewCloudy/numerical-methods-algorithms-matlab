function [] = test01
% Autor: Mateusz Chmurzynski 304021
%
% Funkcja test01 bada wskaznik uwarunkowania, najwieksza i najmniejsza
% wartosc wlasna macierzy, ktore obliczane sa wbudowanymi funkcjami 
% cond i eig oraz porownuje te wartosci z wartosciami uzyskanymi 
% za pomoca funkcji matrix_condMain. Do testow wykorzystywana jest macierz
% "kms" z galerii macierzy testowych

% Wielkosci testowanych macierzy
N = [1,5,10,20,40,80,100];

% Liczba testow
M = length(N);

% Warunek stopu
st = 1e-16;

% Maksymalna liczba iteracji
it = 100000;

% Wektor wskaznikow uwarunkowania z wbudowanej matlabowej funkcji
condM = zeros(1,M);

% Wektor wskaznikow uwarunkowania z funkcji matrix_condMain
condF = zeros(1,M);

% Wektor najwiekszych wartosci wlasnych z wbudowanej matlabowej funkcji
lammaxM = zeros(1,M);

% Wektor najwiekszych wartosci wlasnych z funkcji matrix_condMain
lammaxF = zeros(1,M);

% Wektor najmniejszych wartosci wlasnych z wbudowanej matlabowej funkcji
lamminM = zeros(1,M);

% Wektor najmniejszych wartosci wlasnych z funkcji matrix_condMain
lamminF = zeros(1,M);

% Wektor iteracji wykonanych
itr1 = zeros(1,M);

% Iteracje
itr2 = zeros(1,M);

% Testowanie
for i=1:M
    A = gallery('kms',N(i),0.5);
    [cd, lmax, lmin, it1, it2] = matrix_condMain(A,st,it);
    condF(i) = cd;
    condM(i) = cond(A,2);
    b = eig(A);
    lammaxF(i) = lmax;
    lammaxM(i) = max(b);
    lamminF(i) = lmin;
    lamminM(i) = min(b);
    itr1(i) = it1;
    itr2(i) = it2;
end % for

% Bledy
cond_RERR = abs(condF - condM)./condM;
lammax_ERR = abs(lammaxF - lammaxM);
lammin_ERR = abs(lamminF - lamminM);

% Wyswietlenie wynikow
disp(['---------------------------------------------------******----'...
    '-----------------------------------------------']);
disp(['---------------------------------------------------test01----'...
    '-----------------------------------------------']);
disp('                                                       ');
disp(['Funkcja test01 bada wskaznik uwarunkowania,'...
    ' najwieksza i najmniejsza wartosc wlasna macierzy']); 
disp(['ktore obliczane sa wbudowanymi funkcjami cond i eig oraz'...
    ' porownuje te wartosci z wartosciami uzyskanymi']);
disp(['za pomoca funkcji matrix_condMain. Do testow wykorzystywana'...
    ' jest macierz "kms" z galerii macierzy testowych)']);
disp('                                                       ');
disp(['Testowano macierzy: ', num2str(M)]);
disp(['Wielkosc macierzy: ', num2str(N)]);
disp(['Warunek stopu: ', num2str(st)]);
disp('                                                       ');
disp(['Wektor bledow bezwzglednych obliczonych funkcja eig'...
    ' oraz matrix_condMain dla najwiekszej wartosci wlasnej: ']);
disp(lammax_ERR);
disp('Odpowiadajaca liczba iteracji:');
disp(itr1);
disp('                                                       ');
disp(['Wektor bledow bezwzglednych obliczonych funkcja eig'...
    ' oraz matrix_condMain dla najmniejszej wartosci wlasnej: ']);
disp(lammin_ERR);
disp('Odpowiadajaca liczba iteracji');
disp(itr1);
disp('                                                       ');
disp(['Wektor bledow wzglednych dla wskaznika uwarunkowania '...
    'macierzy obliczonego wbudowana funkcja cond oraz']); 
disp('zaimplementowana funkcja matrix_condMain:');
disp(cond_RERR);
disp('                                                       ');
disp(['---------------------------------------------------test01----'...
    '-----------------------------------------------']);
disp(['---------------------------------------------------******----'...
    '-----------------------------------------------']);

end % function