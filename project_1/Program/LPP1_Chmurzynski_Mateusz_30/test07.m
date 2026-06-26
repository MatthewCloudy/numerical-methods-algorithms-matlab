% Autor: Mateusz Chmurzynski 304021
%
% Skrypt test07 - test liczby potrzebnych przedzialow N do osiagniecia
% zadanego bledu podanej w skrypcie funkcji f

% Funkcja
f = @(x,y) sqrt(1-x.^2-y.^2);

% Dokladna wartosc calki podwojnej
d = 2/3*pi;

% Dopuszczalny blad
err = 10^(-4);

% Maksymalna liczba iteracji
N=100;

% Zapis
it=NaN;
a=NaN;

% Opis
disp('                                         *********');
disp('# Test 7');
disp('# Problem: Test dokladnosci');
disp('# Opis: Badamy liczbe N potrzebna do osiagniecia zadanego bledu');
disp(['# Dopuszczalny blad: ', num2str(err)]);
disp(['# Maksymalna liczba iteracji: ', num2str(N)]);

% Test
for i=1:N
    a = doubleintegralMain(f,i,'t');
    if(abs(d-a)<err)
        it=i;
        break;
    end % if
end % for
if(isnan(it))
    disp('# Funkcja nie zdolala znalezc tak dokladnej wartosci')
    disp(['# Ostatnia znaleziona wartosc calki podwojnej: ',num2str(a)]);
else
    disp(['# Wynik: Funkcja potrzebuje ', num2str(it),...
        ' przedzialow zlozonej kwadratury']);
end % if
disp('                                         *********');