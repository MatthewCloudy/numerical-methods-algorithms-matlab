% Autor: Mateusz Chmurzynski 304021
%
% Skrypt test04 - liczenie calki z funkcji f(x) = sqrt(1-x.^2-y.^2), czyli
% liczenie objetosci pod czasza kulista (polowa sfery) o promieniu 1

d = (2/3)*pi;
disp('                                         *********');
disp('# Test 4');
disp('# Problem: Liczenie calki z f(x) = sqrt(1-x.^2-y.^2) dla N=1÷20');
disp('# Opis: Objetosc powinna byc rowna polowie objetosci kuli o r=1');
disp(['# Wynik dokladny: ', num2str(d)]);

for i=1:20
    a = doubleintegralMain(@(x,y) sqrt(1-x.^2-y.^2),i,'t');
    err = abs(d - a);
    disp(['# Wynik dla N=', num2str(i),': ', num2str(a)]);
    disp(['  Blad: ', num2str(err)])
end % for
disp('                                         *********');

