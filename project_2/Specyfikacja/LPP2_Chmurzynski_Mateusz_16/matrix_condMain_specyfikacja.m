function [cond lammax lammin] = matrix_condMain(A,d,it)
% Autor: Mateusz Chmurzynski 304021
%
% Funkcja matrix_condMain zwraca wskaznik uwarunkowania macierzy 
% kwadratowej A symetrycznej i dodatnio okreslonej, o elementach 
% rzeczywistych. Najwieksza wartosc wlasna (lammax) obliczana jest za 
% pomoca metody potegowej z normowaniem. Najmniejsza wartosc wlasna 
% wyliczana jest z uzyciem odwrotnej metody potegowej. Odpowiedni uklad 
% rownan rozwiazywany jest metoda Cholesky'ego-Banachiewicza. 
% WEJSCIE:
%          A - macierz symetryczna i dodatnio okreslona
%          d - tolerancja na blad
%         it - maksymalna dopuszczalna liczba iteracji
% WYJSCIE:
%       cond - wskaznik uwarunkowania macierzy A, czyli lammax/lammin
%     lammax - najwieksza wartosc wlasna macierzy A
%     lammin - najmniejsza wartosc wlasna macierzy A
end % function