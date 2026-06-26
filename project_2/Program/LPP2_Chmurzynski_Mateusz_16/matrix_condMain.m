function [cond, lammax, lammin, it1, it2] = matrix_condMain(A,d,it)
% Autor: Mateusz Chmurzynski 304021
%
% Funkcja matrix_condMain zwraca wskaznik uwarunkowania macierzy 
% kwadratowej A symetrycznej i dodatnio okreslonej, o elementach 
% rzeczywistych. Najwieksza wartosc wlasna (lammax) obliczana jest za 
% pomoca metody potegowej z normowaniem. Najmniejsza wartosc wlasna 
% wyliczana jest z uzyciem odwrotnej metody potegowej. Odpowiedni uklad 
% rownan rozwiazywany jest metoda Cholesky'ego - Banachiewicza. Gdy it1 lub
% it2 jest rowne it to oznacza, ze odpowiednia metoda moze nie byc 
% zbiezna albo potrzeba wiecej iteracji do osiagniecia warunku stopu.
% WEJSCIE:
%          A - macierz symetryczna i dodatnio okreslona
%          d - warunek stopu, obliczany na podstawie dwoch ostatnich
%              przyblizen
%         it - maksymalna dopuszczalna liczba iteracji
% WYJSCIE:
%       cond - wskaznik uwarunkowania macierzy A, czyli lammax/lammin
%     lammax - najwieksza wartosc wlasna macierzy A
%     lammin - najmniejsza wartosc wlasna macierzy A
%        it1 - liczba wykonanych iteracji przy szukaniu lammax
%        it2 - liczba wykonanych iteracji przy szukaniu lammin

% Najwieksza wartosc wlasna macierzy A
[lammax, it1] = lammax_val(A,d,it);

% Najmniejsza wartosc wlasna macierzy A
[lammin, it2] = lammin_val(A,d,it);

% Wskaznik uwarunkowania macierzy A
cond = lammax/lammin;

end % function