% Autor: Mateusz Chmurzynski 304021
%
% Skrypt test02 - liczenie calki podwojnej z f(x,y) = x^2 + y^2, dla N=1

% Obliczenia
a = doubleintegralMain(@(x,y) x.^2+y.^2,1,'t');
d = pi/2;
err = d - a;

% Podsumowanie testu
disp('                                         *********');
disp('# Test 2');
disp('# Problem: Liczenie calki z f(x,y) = x^2 + y^2, dla N=1');
disp('# Opis: Spodziewamy sie, ze wynik będzie dokladny');
disp(['# Wynik dokladny: ', num2str(d)]);
disp(['# Wynik: ', num2str(a)]);
disp(['# Blad obliczen: ', num2str(err)]);
disp('                                         *********');