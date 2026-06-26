function [lammin, it2] = lammin_val(A,d,it)
% Autor: Mateusz Chmurzynski 304021
%
% Funkcja lammin_val oblicza najmniejsza wartosc wlasna macierzy A,
% korzystajac z odwrotnej metody potegowej. Odpowiedni uklad rownan jest
% rozwiazywany metoda Cholesky'ego - Banachiewicza. Gdy it2 = it, 
% to metoda moze nie byc zbiezna albo potrzeba wiecej iteracji
% do osiagniecia warunku stopu.
% WEJSCIE:
%          A - macierz symetryczna i dodatnio okreslona
%          d - warunek stopu, obliczany na podstawie dwoch ostatnich
%              przyblizen
%         it - maksymalna dopuszczalna liczba iteracji
% WYJSCIE:
%     lammin - najwieksza wartosc wlasna macierzy A
%        it2 - liczba wykonanych iteracji przy szukaniu lammin

% Maksymalna liczba iteracji
it2 = it;

% Wektor starotwy do odwrotnej metody potegowej
vk = rand(length(A),1);
vk = vk./sqrt(sum(vk.^2));

% Rozklad macierzy A na czynniki - metoda Cholesky'ego - Banachiewicza
[L, L_t] = LL_t(A);

% Odwrotna metoda potegowa z normowaniem
for i=1:it
    v0 = vk;
    y = L\vk;
    vk = L_t\y;
    vk = vk./sqrt(sum(vk.^2));
    stop = (abs(max(vk))*vk./max(vk) - abs(max(v0))*v0./max(v0));
    if (sqrt(sum(stop.^2)) < d)
        it2 = i;
        break;
    end % if
end % for

% Najmniejsza wartosc wlasna macierzy A
lammin = (vk'*A*vk)/(vk'*vk);

end % function