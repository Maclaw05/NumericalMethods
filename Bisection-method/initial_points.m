function [x,y] = initial_points(f)
% Zadanie ZR
% Maciej Dowejko, 339053
%
% Generowanie wektora argumentów i odpowiadającego mu wektora wartości 
% funkcji.
% WEJŚCIE
%   f - uchwyt do funkcji, która akceptuje wektor (lub macierz) jako
%   swój argument i oblicza odpowiednią wartość dla każdego elementu tego 
%   wektora
% WYJŚCIE
%   x - poziomy posortowany wektor argumentów rzeczywistych
%   y - poziomy wektor wartości funkcji

% Ilość punktów w różnych przedziałach
n_0 = 7e5;
n_1 = 10000;

% Generowanie przedziałów
x_pos_0 = logspace(-10,6,n_0);
x_pos_1 = logspace(6,308,n_1);

% Konkatenacja i sortowanie przedziałów, obliczenie wartości funkcji
x = sort([-x_pos_1,-x_pos_0,0,x_pos_0,x_pos_1]);
y = f(x);

end % function
