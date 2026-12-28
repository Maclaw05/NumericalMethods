function [func_data] = II_order_funcs()
% Dowejko Maciej
%
% Funkcja przechowuje i zwraca dane wybranych równań różniczkowych
% drugiego rzędu.
% WYJŚCIE
%   func_data          - struktura zawierająca informacje o wybranych 
%   równaniach różniczkowych. Pod i-tym indeksem składowej struktury  
%   znajdują się dane i-tego równania różniczkowego odpowiadające nazwie
%   składowej. Dla przykładu, func_data.eq{1} odpowieda ciągowi znaków 
%   opisującemu pierwsze równanie różniczkowe.
%   func_data.eq       - wektor komórkowy ciągów znaków opisujących 
%   równania różniczkowe drugiego rzędu
%   func_data.eq_ans   - wektor komórkowy ciągów znaków opisujących wybrane 
%   rozwiązania równań różniczkowych drugiego rzędu
%   func_data.func     - wektor komórkowy uchwytów do funkcji - wybranych 
%   rozwiązań analitycznych równań różniczkowych
%   func_data.func_der - wektor komórkowy uchwytów do funkcji - pochodnych 
%   wybranych rozwiązań analitycznych równań różniczkowych
%   func_data.func_vec - wektor komórkowy uchwytów do funkcji zwracających
%   wektory 2-elementowe, gdzie pierwszym elementem jest dokładna wartość
%   wybranego rozwiązania analitycznego danego równania różniczkowego, a
%   drugim jej pochodna w danym argumencie
%   func_data.b        - tablica komórkowa uchwytów do funkcji opisujących 
%   równania różniczkowe drugiego rzędu
%   func_data.a        - tablica komórkowa tablic komórkowych, w których 
%   znajdują się funkcje opisujące równania różniczkowe drugiego rzędu w
%   następujący sposób: a{3}(x)y'' + a{2}(x)y' + a{1}(x)y = b(x)
%   func_data.x0       - tablica komórkowa początków przedziałów całkowania
%   równań różniczkowych drugiego rzędu.
%   func_data.xN       - tablica komórkowa końców przedziałów całkowania 
%   równań różniczkowych drugiego rzędu.
%   func_data.y0       - wektor komórkowy wartości początkowych (zadanych 
%   wartości rozwiązań)
%   func_data.N        - wektor komórkowy liczb kroków

% Pierwsze równanie
eq_1 = "y'' - y' - 2y = 2x + 1";
eq_1_ans = "y = exp(2x) + exp(-x) - x";
func_1 = @(x) exp(2*x)+exp(-x)-x;
func_der_1 = @(x) 2*exp(2*x)-exp(-x)-1;
func_vec_1 = @(x) [func_1(x); func_der_1(x)];
b_1 =  @(x) 2*x+1;
a_1 = {@(x)-2, @(x)-1, @(x)1};
x0_1 = 1;
xN_1 = 10;
y0_1 = func_vec_1(x0_1);
N_1 = 250;

% Drugie równanie
eq_2 = "x*y'' + 2*y' + x*y = 2*(x-1)^2*exp(-x)";
eq_2_ans = "y = x*exp(-x)";
func_2 = @(x) x.*exp(-x);
func_der_2 = @(x) (1-x).*exp(-x);
func_vec_2 = @(x) [func_2(x); func_der_2(x)];
b_2 = @(x) 2*((x-1).*(x-1)).*exp(-x);
a_2 = {@(x) x, @(x) 2, @(x) x};
x0_2 = 1;
xN_2 = 15;
y0_2 = func_vec_2(x0_2);
N_2 = 250;

% Zapis do struktury
func_data.eq = {eq_1, eq_2};
func_data.eq_ans = {eq_1_ans, eq_2_ans};
func_data.func = {func_1, func_2};
func_data.func_der = {func_der_1, func_der_2};
func_data.func_vec = {func_vec_1, func_vec_2};
func_data.b = {b_1, b_2};
func_data.a = {a_1, a_2};
func_data.x0 = {x0_1, x0_2};
func_data.xN = {xN_1, xN_2};
func_data.y0 = {y0_1, y0_2};
func_data.N = {N_1, N_2};

end