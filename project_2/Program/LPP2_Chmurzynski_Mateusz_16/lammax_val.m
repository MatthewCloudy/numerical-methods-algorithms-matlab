function [lammax, it1] = lammax_val(A,d,it)
% Autor: Mateusz Chmurzynski 304021
%
% Funkcja lammax_val oblicza najwieksza wartosc wlasna macierzy A,
% korzystajac z metody potegowej. Gdy it1 = it, to metoda moze nie byc
% zbiezna albo potrzeba wiecej iteracji do osiagniecia warunku stopu.
% WEJSCIE:
%          A - macierz symetryczna i dodatnio okreslona
%          d - warunek stopu, obliczany na podstawie dwoch ostatnich
%              przyblizen
%         it - maksymalna dopuszczalna liczba iteracji
% WYJSCIE:
%     lammax - najwieksza wartosc wlasna macierzy A
%        it1 - liczba wykonanych iteracji przy szukaniu lammax


% Maksymalna liczba iteracji
it1 = it;

% Wektor starotwy do metody potegowej
xk = rand(length(A),1);
xk = xk./sqrt(sum(xk.^2));

% Metoda potegowa z normowaniem
for i=1:it
	x0 = xk;
    xk = A*xk;
    xk = xk./sqrt(sum(xk.^2));
    stop = (abs(max(abs(xk)))*xk./max(abs(xk)) - abs(max(abs(x0)))*x0./max(abs(x0)));
    if (sqrt(sum(stop.^2)) < d)
        it1 = i;
        break;
    end % if
end % for

% Najwieksza wartosc wlasna macierzy A
lammax = (xk'*A*xk)/(xk'*xk);

end % function