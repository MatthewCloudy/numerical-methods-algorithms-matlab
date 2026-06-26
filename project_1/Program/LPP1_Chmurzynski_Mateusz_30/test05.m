% Autor: Mateusz Chmurzynski 304021
%
% Skrypt test05 - liczenie calki z funkcji f(x) = x-y, gdzie spodziewanym
% wynikiem jest zero, poniewaz jest to plaszczyzna nachylona pod katem do
% plaszczyzny OXY, gdzie po obu stronach wystepuja symetryczne objetosci,
% z jednej strony ujemna objetosc, z drugiej dodatnia

disp('                                         *********');
disp('# Test 5');
disp('# Problem: Liczenie calki z f(x) = x-y dla N=1÷5');
disp('# Opis: Powinnismy szybko otrzymac wartosci bardzo bliskie zeru');
disp(['# Wynik dokladny: ', num2str(0)]);

for i=1:5
    a = doubleintegralMain(@(x,y) x-y,i,'t');
    disp(['# Wynik dla N=', num2str(i),': ', num2str(a)]);
end % for
disp('                                         *********');

