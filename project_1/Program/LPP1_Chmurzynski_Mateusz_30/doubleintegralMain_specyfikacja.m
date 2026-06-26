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
end % function