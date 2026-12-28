function [x,y,change_index] = vector_prep(x,y)
% Zadanie ZR
% Maciej Dowejko, 339053
%
% Zredukowanie ilości argumentów i wartości funkcji poprzez odrzucenie
% zespolonych i nieskońcoznych (Inf) wartości funkcji i odpowiadających
% im argumentów oraz wyznaczenie indeksów, po których następuje zmiana
% znaku w wektorze wartości.
% WEJŚCIE
%   x - wektor argumentów rzeczywistych
%   y - wektor wartości funkcji
% WYJŚCIE
%   x - potencjalnie zredukowany wektor argumentów rzeczywistych
%   y - potencjalnie zredukowany wektor wartości funkcji
%   change_index - wektor indeksów, po których w wektorze y następuje
%   zmiana znaku

% Wyznaczenie indeksów z wartościami rzeczywistymi w y
finite_index = isfinite(y) & imag(y) == 0;

% Odrzucenie wartości nieskończonych i zespolonych
x = x(finite_index);
y = y(finite_index);

% Wyznaczenie wektora indeksów 
change_index = find(y(1:end-1) .* y(2:end) < 0);

end % function