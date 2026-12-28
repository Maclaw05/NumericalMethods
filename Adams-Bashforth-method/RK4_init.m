function [y1,y2,y3,y4] = RK4_init(b, a, x0, h, y0)
% Dowejko Maciej
%
% Obliczenie dodatkowych trzech wartości początkowych potrzebnych do
% rozpoczęcia obliczeń w metodzie Adamsa-Bashfortha 4-go rzędu za 
% pomocą metody Rungego-Kutty 4-go rzędu.
% WEJŚCIE
%   b,a - uchwyty do funkcji opisujących liniowe równanie różniczkowe
%   a{k+1}(x)y^{(k)} + a{k}(x)y^{(k-1)} + ... + a{2}(x)y' + a{1}(x)y =b(x),
%   przy czym a jest tablicą komórkową uchwytów do funkcji; y ≡ y(x)
%   x0  - początek przedziału całkowania różniczkowego
%   h   - długość kroku przedziału (h = (xN-x0)/N)
%   y0  - wartość początkowa lub wektor wartości początkowych (pierwszy
%   element to zadana wartość rozwiązania, drugi - jego pochodnej, itd.)
% WYJŚCIE
%   y1  - wektor 2- lub 3-elementowy. Pierwszy element to x0,
%   drugi to zadana wartość rozwiązania w punkcie y1(1), a trzeci to
%   zadana wartość pochodnej rozwiązania w y1(1)
%   y2  - wektor 2- lub 3-elementowy. Pierwszy element to x0 + h,
%   drugi to obliczona wartość rozwiązania w punkcie y2(1), a trzeci to
%   obliczona wartość pochodnej rozwiązania w y2(1)
%   y3  - wektor 2- lub 3-elementowy. Pierwszy element to x0 + 2h,
%   drugi to obliczona wartość rozwiązania w punkcie y3(1), a trzeci to
%   obliczona wartość pochodnej rozwiązania w y3(1)
%   y4  - wektor 2- lub 3-elementowy. Pierwszy element to x0 + 3h,
%   drugi to obliczona wartość rozwiązania w punkcie y4(1), a trzeci to
%   obliczona wartość pochodnej rozwiązania w y4(1)

% Inicjalizacja potrzebnych zmiennych i współczynników
order = length(y0);
start_matrix = zeros(order+1,3);
[omega, beta] = RK4_coeff();

switch order % Dopasowanie wektora Y do rzędu równania
    case 1
        Y = [x0; y0(1)];
    case 2
        Y = [x0; y0(1); y0(2)];
end

    y1 = Y;

for i = 1:3 % Obliczenie trzech dodatkowych wartości do metody A-B
    
    % Metoda Rungego-Kutty 4-go rzędu
    K_0 = odefun(Y, b, a, order);
    K_1 = odefun(Y+h*beta(1,1)*K_0, b, a, order);
    K_2 = odefun(Y+h*(beta(2,1)*K_0+beta(2,2)*K_1), b, a, order);
    K_3 = odefun(Y+h*(beta(3,1)*K_0+beta(3,2)*K_1+beta(3,3)*K_2), ...
          b, a, order);
    Y = Y + h*(omega(1)*K_0+omega(2)*K_1+omega(3)*K_2 + ...
        omega(4)*K_3);
    
    start_matrix(:, i) = Y; % Zapisanie wyniku
end
    % Przypisanie wyników do zmiennych wyjściowych
    y2 = start_matrix(:, 1);
    y3 = start_matrix(:, 2);
    y4 = start_matrix(:, 3);
end