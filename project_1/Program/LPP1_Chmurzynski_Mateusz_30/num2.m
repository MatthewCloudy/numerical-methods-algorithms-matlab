% Zmiana bledu

% Funkcje
f = @(x,y) x.^2 + y.^4;
fd = 3*pi/8;
fterr = [];

ft1 = doubleintegralMain(f,20,'t');
fterr1 =abs(ft1-fd)

ft2 = doubleintegralMain(f,600,'t');
fterr2 =abs(ft2-fd)

in = fterr1/fterr2
