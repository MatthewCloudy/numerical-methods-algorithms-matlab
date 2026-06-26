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
% WYJSCIE:
%     I - wartosc obliczonej calki podwojnej