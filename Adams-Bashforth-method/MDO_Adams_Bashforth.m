function [y] = MDO_Adams_Bashforth(b, a, x0, xN, y0, N, func_vec)
% Dowejko Maciej
%
% Numeryczne rozwiązywanie liniowych równań różniczkowych pierwszego 
% lub drugiego rzędu o zmiennych współczynnikach za pomocą metody
% Adamsa-Bashfortha 4-go rzędu.
% WEJŚCIE
%   b,a - uchwyty do funkcji opisujących liniowe równanie różniczkowe
%   a{k+1}(x)y^{(k)} + a{k}(x)y^{(k-1)} + ... + a{2}(x)y' +a{1}(x)y = b(x),
%   przy czym a jest tablicą komórkową uchwytów do funkcji; y ≡ y(x)
%   x0  - początek przedziału całkowania różniczkowego
%   xN  - koniec przedziału całkowania różniczkowego
%   y0  - wartość początkowa lub wektor wartości początkowych (pierwszy
%   element to zadana wartość rozwiązania, drugi - jego pochodnej, itd.)
%   N   - liczba kroków (podprzedziałów, na które dzielimy [x0,xN])
%   func_vec - uchwyt do funkcji zwracającej skalara lub wektor
%   jednoelementowy lub wektor dwuelementowy. Argument ten ma na celu
%   umożliwienie wykonania funkcji z wartościami początkowymi (y1, y2, y3)
%   innymi niż tymi obliczonymi metodą Rungego-Kutty 4-go rzędu (np. 
%   dokładnymi). Jest argumentem opcjonalnym, w przypadku jego niepodania
%   wartości początkowe obliczone są za pomocą funkcji RK4_init.
% WYJŚCIE
%   y   - wektor obliczonych przybliżeń wartości rozwiązania liniowego 
%   równania różniczkowego pierwszego lub drugiego rzędu

% Inicjalizacja potrzebnych zmiennych
y = zeros(1, N+1);
h = (xN-x0)/N;
order = length(y0);

% Przypisanie wartości domyślnej do argumentu dodatkowego w przypadku jego
% niepodania
if nargin == 6
    func_vec = [];
end

% Obliczenie i przypisanie dodatkowych wartości początkowych
if isempty(func_vec)
    [y0,y1,y2,y3] = RK4_init(b, a, x0, h, y0);
else
     y0 = [x0; y0(:)];
     temp = func_vec(x0 + h); % Zapewnienie poprawnej orientacji wektora
     y1 = [x0+h; temp(:)];
     temp = func_vec(x0 + 2*h);
     y2 = [x0+2*h; temp(:)];
     temp = func_vec(x0 + 3*h);
     y3 = [x0+3*h; temp(:)];
end

y(1) = y0(2);
y(2) = y1(2);
y(3) = y2(2);
y(4) = y3(2);

coeff = Adams_Bashforth_coeffs(); % Odpowiednie współczynniki

% Inicjalizacja wektorów służących jako bufor trzech ostatnich wartości
buff1 = odefun(y0, b, a, order);
buff2 = odefun(y1, b, a, order);
buff3 = odefun(y2, b, a, order);
buff4 = odefun(y3, b, a, order);

for i = 4:N % Główna pętla obliczeniowa
    
    % Obliczenie kolejnej wartości
    y4 = y3 + h*(...
         coeff(1)*buff4 + ...
         coeff(2)*buff3 + ...
         coeff(3)*buff2 + ...
         coeff(4)*buff1);
    
    % Zaktualizowanie bufora
    buff1 = buff2;
    buff2 = buff3;
    buff3 = buff4;
    buff4 = odefun(y4, b, a, order);
    y(i+1) = y4(2); % Przypisanie wartości do wektora wynikowego
    y3 = y4;
end

end