% Autor: Mateusz Chmurzynski 304021
%
% Skrypt test01 - liczenie calki podwojnej z jedynki, taki zabieg zawsze
% zwraca nam pole obszaru, na ktorym liczymy calke

% Obliczenia
a = doubleintegralMain(@(x,y) 1,1,'t');
err = pi - a;

% Podsumowanie testu
disp('                                         *********');
disp('# Test 1');
disp(['# Problem: Liczenie calki podwojnej z f(x,y)=1 za pomoca '...
    'kwadratury prostej (N=1)']);
disp(['# Opis: Spodziewamy sie, ze wynikiem bedzie pole obszaru, ' ...
    'na ktorym liczymy calke']);
disp(['# Wynik dokladny: ', num2str(pi)]);
disp(['# Wynik: ', num2str(a)]);
disp(['# Blad obliczen: ',num2str(err)]);
disp('                                         *********');