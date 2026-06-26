% Zbieznosc

% Funkcje
f = @(x,y) sqrt(x.^2+y.^2)+1;
fd = 2*pi-(1/3)*pi;
fterr = [];
k = 1;
iter = 1;
for i=iter
    ft1 = doubleintegralMain(f,i,'t');
    fterr = [fterr abs(ft1-fd)];
    k=k+1;
end % for