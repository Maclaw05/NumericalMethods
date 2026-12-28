function [output] = odefun(Y, b, a, order)
% Dowejko Maciej
%
% Obliczenie wartości prawej strony układu równań różniczkowych Y' = F(Y).
% WEJŚCIE
%   Y     - wektor 2- lub 3-elementowy, gdzie pierwszym elementem jest
%   zmienna niezależna równania różniczkowego, drugim wartość funkcji w tym
%   punkcie, a trzecim wartość pochodnej
%   b,a   - uchwyty do funkcji opisujących liniowe równanie różniczkowe
%   a{k+1}(x)y^{(k)} + a{k}(x)y^{(k-1)} + ... + a{2}(x)y' + a{1}(x)y =b(x),
%   przy czym a jest tablicą komórkową uchwytów do funkcji; y ≡ y(x)
%   order - rząd liniowego równania różniczkowego 

switch order
    case 1
        output = [1; 
                  (b(Y(1))-a{1}(Y(1))*Y(2))/a{2}(Y(1))];
    case 2
        output = [1; 
                  Y(3);
                  (b(Y(1))-a{1}(Y(1))*Y(2)-a{2}(Y(1))*Y(3))/a{3}(Y(1))];
end
end