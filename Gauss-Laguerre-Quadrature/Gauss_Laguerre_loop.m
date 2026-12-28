function [I] = Gauss_Laguerre_loop(f)
% Dowejko Maciej
%
% Numeryczne obliczanie wartości podwójnej całki na obszarze 
% [0,infinity)^2, gdzie funckja podcałkowa jest postaci
% e^(-x)e^(-y)f(x,y) kwadraturą Gaussa-Laguerre'a ze względu na 
% każdą zmienną. Zaimplementowane podwójną pętlą. Funkcja służy porównaniu
% wydajności pozostałych implementacji.
% WEJŚCIE
%   f   - wskaźnik na funkcję dwóch zmiennych
% WYJŚCIE
%   I   - numerycznie obliczona wartość całki

% Generowanie wartości węzłów i współczynników kwadratury
[nodes,coeff] = nodes_coeff();

% Główna pętla
I = 0;
for i = 1:10
    for j = 1:10
        I = I + coeff(i)*coeff(j)*f(nodes(i),nodes(j));
    end
end

end % function