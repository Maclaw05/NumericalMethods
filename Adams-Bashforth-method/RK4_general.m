function [y] = RK4_general(b, a, x0, xN, y0, N)
% Dowejko Maciej
%
% Numeryczne rozwiązywanie liniowych równań różniczkowych pierwszego 
% lub drugiego rzędu o za pomocą metody Rungego-Kutty 4-go rzędu.
% WEJŚCIE
%   b,a - uchwyty do funkcji opisujących liniowe równanie różniczkowe
%   a{k+1}(x)y^{(k)} + a{k}(x)y^{(k-1)} + ... + a{2}(x)y' + a{1}(x)y =b(x),
%   przy czym a jest tablicą komórkową uchwytów do funkcji; y ≡ y(x)
%   x0  - początek przedziału całkowania różniczkowego
%   xN  - koniec przedziału całkowania różniczkowego
%   y0  - wartość początkowa lub wektor wartości początkowych (pierwszy
%   element to zadana wartość rozwiązania, drugi - jego pochodnej, itd.)
%   N   - liczba kroków (podprzedziałów, na które dzielimy [x0,xN])
% WYJŚCIE
%   y   - wektor obliczonych przybliżeń wartości rozwiązania liniowego 
%   równania różniczkowego pierwszego lub drugiego rzędu

% Inicjalizacja potrzebnych zmiennych i współczynników
order = length(y0);
h = (xN - x0) / N;
y = zeros(1,N+1);
[omega, beta] = RK4_coeff();

switch order % Dopasowanie wektora Y do rzędu równania
    case 1
        Y = [x0; y0(1)];
    case 2
        Y = [x0; y0(1); y0(2)];
end
    y(1) = y0(1);

for i = 1:N
    
    % Metoda Rungego-Kutty 4-go rzędu
    K_0 = odefun(Y, b, a, order);
    K_1 = odefun(Y+h*beta(1,1)*K_0, b, a, order);
    K_2 = odefun(Y+h*(beta(2,1)*K_0+beta(2,2)*K_1), b, a, order);
    K_3 = odefun(Y+h*(beta(3,1)*K_0+beta(3,2)*K_1+beta(3,3)*K_2), ...
          b, a, order);
    Y = Y+h*(omega(1)*K_0+omega(2)*K_1+omega(3)*K_2 + ...
        omega(4)*K_3);
    
    y(i+1) = Y(2); % Przypisanie wartości do wektora wynikowego
end

end