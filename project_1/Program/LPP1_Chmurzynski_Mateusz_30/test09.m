% Autor: Mateusz Chmurzynski 304021
%
% Skrypt test09 - test szybkosci programu na dowolnym przykladzie podawanej
% w skrypcie funkcji - czyli czy program sie nie zawiesza dla wiekszych N

% Funkcja
f = @(x,y) x.^2+y.^4;

% Liczba podprzedzialow dla ktorych badamy szybkosc
N=100;

% Opis
disp('                                         *********');
disp('# Test 9');
disp('# Problem: Test wydajnosci');
disp('# Opis: Badamy czas wykonywania sie programu w zaleznosci od N');
disp('# Wyniki:');

% Test
tic
doubleintegralMain(f,N,'t');
time=toc;
disp(['# Dla N=', num2str(N),' potrzeba ', num2str(time), ' s']);
disp('                                         *********');