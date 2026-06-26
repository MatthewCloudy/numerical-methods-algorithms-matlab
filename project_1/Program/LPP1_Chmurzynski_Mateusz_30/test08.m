% Autor: Mateusz Chmurzynski 304021
%
% Skrypt test08 - liczenie calki z funkcji f(x) = x^2 + y^4, spodziewamy
% sie, ze wynik nie bedzie dokladny dla N=1, poniewaz wystepuje y^4 a
% kwadratura Gaussa dla dwoch punktow jest rzedu 3

% Obliczenia
d = 3*pi/8;

% Podsumowanie testu
disp('                                         *********');
disp('# Test 8');
disp('# Problem: Liczenie calki z f(x) = x^2 + y^4 dla N=1÷20');
disp(['# Opis: We wzorze funkcji mamy wielomian stopnia czwartego, '...
    'wiec spodziewamy sie niedokladnego wyniku dla prostej '...
    'dwupunktowej kwadratury']);
disp(['# Wynik dokladny: ', num2str(d)]);

for i=1:20
    a = doubleintegralMain(@(x,y) x.^2 + y.^4,i,'t');
    err =abs(d - a);
    disp(['# Wynik dla N=', num2str(i),': ', num2str(a)]);
    disp(['  Blad: ', num2str(err)]);
end % for
disp('                                         *********');