function [I] = MDO_Gauss_Laguerre(f)
% Dowejko Maciej
%
% Numeryczne obliczanie wartości podwójnej całki na obszarze 
% [0,infinity)^2, gdzie funckja podcałkowa jest postaci
% e^(-x)e^(-y)f(x,y), kwadraturą Gaussa-Laguerre'a ze względu na 
% każdą zmienną.
% WEJŚCIE
%   f   - wskaźnik na funkcję dwóch zmiennych
% WYJŚCIE
%   I   - numerycznie obliczona wartość całki

% Generowanie wartości węzłów i współczynników kwadratury
[nodes,coeff] = nodes_coeff();

% Wyznaczenie macierzy wartości funkcji, gdzie F(i,j) = f(x_i,x_j)
F = zeros(10);
F = F + f(nodes',nodes);

% Numeryczne obliczenie całki
I = coeff*F*coeff';

end % function