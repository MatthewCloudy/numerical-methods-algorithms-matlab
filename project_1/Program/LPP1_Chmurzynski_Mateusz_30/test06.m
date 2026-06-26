% Autor: Mateusz Chmurzynski 304021
%
% Skrypt test06 - liczenie calki z funkcji f(x) = sqrt(x^2+y^2)+1, 
% walca o wysokosci 2 i promieniu 1 oraz wycietym od gory stozkiem 
% o wysokosci 1, zatem objetoscia takiej figury bedzie roznica
% objetosci walca i stozka

% Obliczenia
d = 2*pi-(1/3)*pi;

% Podsumowanie testu
disp('                                         *********');
disp('# Test 6');
disp('# Problem: Liczenie calki z f(x) = sqrt(x^2+y^2)+1 dla N=1÷5');
disp(['# Opis: Jest to walec o wysokosci 2 i promieniu 1 z wycietym ' ...
    'stozkiem od gory o promieniu 1 i wysokosci 1']);
disp(['# Wynik dokladny: ', num2str(d)]);

for i=1:5
    a = doubleintegralMain(@(x,y) sqrt(x.^2+y.^2)+1,i,'t');
    disp(['# Wynik dla N=', num2str(i),': ', num2str(a)]);
end % for
disp('                                         *********');

