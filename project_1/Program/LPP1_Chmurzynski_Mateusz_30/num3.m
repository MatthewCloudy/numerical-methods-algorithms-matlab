% Autor: Mateusz Chmurzynski 304021
%
% Skrypt test03 - liczenie calki z funkcji f(x) = -sqrt(x.^2+y.^2)+1, czyli
% liczenie objetosci stozka o promieniu 1 oraz wysokosci 1

% Obliczenia
d = 1/3*pi;
f = @(x,y) sqrt(1-x.^2-y.^2);
a = doubleintegralMain(f,10,'t');
b = doubleintegralMain(f,1000,'t');
err1 = d - a;
err2 = d - b;
