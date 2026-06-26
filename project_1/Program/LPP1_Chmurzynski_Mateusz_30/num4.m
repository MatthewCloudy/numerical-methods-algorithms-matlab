% Zmiana bledu

% Funkcje
f = @(x,y) sqrt(1-x.^2-y.^2);
fd = (2/3)*pi;
fterr = [];

ft1 = doubleintegralMain(f,2000,'t');
fterr1 = abs(ft1-fd)

ft2 = doubleintegralMain(f,2000,'b');
fterr2 = abs(ft2-fd)

in = fterr2/fterr1
