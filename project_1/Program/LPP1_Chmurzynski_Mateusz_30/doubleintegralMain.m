function I = doubleintegralMain(f,N,c)
% Autor: Mateusz Chmurzynski 304021
%
% Funkcja doubleintegralMain oblicza wartosc calki podwojnej na obszarze D,
% gdzie D jest kolem z brzegiem, takim ze D={(x,y) in R^2: x^2+y^2 <= 1}
% poprzez transformacje na kwadrat [-1,1] x [-1,1], z zastosowaniem 
% zlozonych 2-punktowych kwadratur Gaussa-Legendre'a ze wzgledu 
% na kazda zmienna.
% WEJSCIE:
%     f - uchwyt do funkcji podcalkowej dwoch zmiennych f(x,y)
%     N - liczba przedzialow do zlozonych kwadratur
%     c - parametr okreslajacy wybor funkcji potrzebnych do zmiany obszaru 
%         calkowania:
%         - 't': (u,v)= (0.5*(x+1).*cos(pi*(y+1)),0.5*(x+1).*sin(pi*(y+1))
%         - 'b': (u,v)= (x,y.*sqrt(1-x.^2))
% WYJSCIE:
%     I - wartosc obliczonej calki podwojnej

% Zmiana obszaru calkowania w zaleznosci od podanego parametru
if(c == 'b')
    J = @(x,y) sqrt(1-x.^2);
    u = @(x,y) x;
    v = @(x,y) y.*sqrt(1-x.^2);
    h = @(x,y) f(u(x,y),v(x,y))*J(x,y);
elseif(c == 't')
    J = @(x,y) 0.25*pi.*(x+1);
    u = @(x,y) 0.5*(x+1).*cos(pi*(y+1));
    v = @(x,y) 0.5*(x+1).*sin(pi*(y+1));
    h = @(x,y) f(u(x,y),v(x,y))*J(x,y);
end % if

% Wezly dla metody Gaussa-Legendre'a
x1 = sqrt(3)/3;
x2 = -sqrt(3)/3;

% Podprzedzialy
intervals = linspace(-1,1,N+1);

% Funkcja do zapisywania wyniku przy calkowaniu po zmiennej x
g = @(y) 0;

% Calkowanie po zmiennej x
for i=1:N
    a = intervals(i);
    b = intervals(i+1);
    sub = (b-a)/2;
    add = (a+b)/2;
    g = @(y) (g(y) + sub*(h(sub*x1+add,y)+h(sub*x2+add,y)));
end % for

% Calkowanie po zmiennej y
a = intervals(1:N);
b = intervals(2:(N+1));
sub = (b-a)/2;
add = (a+b)/2;
vec = sub.*(g(sub*x1+add)+g(sub*x2+add));
I = sum(vec);

end % function