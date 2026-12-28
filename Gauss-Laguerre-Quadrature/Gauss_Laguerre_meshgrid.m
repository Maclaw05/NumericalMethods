function [I] = Gauss_Laguerre_meshgrid(f)
% Dowejko Maciej
%
% Numeryczne obliczanie wartości podwójnej całki na obszarze 
% [0,infinity)^2, gdzie funckja podcałkowa jest postaci
% e^(-x)e^(-y)f(x,y) kwadraturą Gaussa-Laguerre'a ze względu na 
% każdą zmienną. Zaimplementowane z pomocą dwóch macierzy wartości węzłów.
% Funkcja służy porównaniu wydajności pozostałych implementacji.
% WEJŚCIE
%   f   - wskaźnik na funkcję dwóch zmiennych
% WYJŚCIE
%   I   - numerycznie obliczona wartość całki

% Generowanie wartości węzłów i współczynników kwadratury
[nodes,coeff] = nodes_coeff();

% Wyznaczenie macierzy wartości funkcji, gdzie F(i,j) = f(x_i,x_j),
% używając dwóch macierzy wartości węzłów 
[X,Y] = meshgrid(nodes);
F = f(X,Y);

% Numeryczne obliczenie całki
I = coeff*F*coeff'; 

end % function