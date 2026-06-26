% Autor: Mateusz Chmurzynski 304021
%
% Skrypt test03 - liczenie calki z funkcji f(x) = -sqrt(x.^2+y.^2)+1, czyli
% liczenie objetosci stozka o promieniu 1 oraz wysokosci 1

% Obliczenia
d = 1/3*pi;
a = doubleintegralMain(@(x,y) -sqrt(x.^2+y.^2)+1,1,'t');
err = d - a;

% Podsumowanie testu
disp('                                         *********');
disp('# Test 3');
disp('# Problem: Liczenie calki z f(x) = -sqrt(x^2+y^2)+1, dla N=1');
disp('# Opis: Liczymy objetosc pod stozkiem o promieniu 1 i wysokosci 1');
disp(['# Wynik dokladny: ', num2str(d)]);
disp(['# Wynik: ', num2str(a)]);
disp(['# Blad obliczen: ',num2str(err)]);
disp('                                         *********');