function [global_err, local_err, global_err_ratios, local_err_ratios] =...
    get_test_data(iter_count, func_data, func_num, method)
% Dowejko Maciej
%
% Obliczanie błędu globalnego i lokalnego na końcu przedziału
% oraz stosunków błędów dla zmiennej ilości kroków dla metody Rungego-Kutty
% 4-go rzędu lub Adamsa-Bashfortha 4-go rzędu.
% WEJŚCIE
%   iter_count  - ilość iteracji, podwojeń ilości kroków
%   func_data   - struktura zawierająca dane o testowanych równaniach
%   różniczkowych; jej dokładny opis znajduje się w specyfikacjach funkcji 
%   II_order_funcs, I_order_func
%   func_num    - liczba oznaczająca numer informacji równania
%   różniczkowego przechowywanych w func_data
%   method      - uchwyt na testowaną funkcję numeryczną; musi to być
%   @MDO_Adams_Bashforth lub @RK4_general
% WYJŚCIE
%   global_err        - wektor błędów globalnych
%   local_err         - wektor błędów lokalnych
%   global_err_ratios - wektor wartości stosunków błędu globalnego dla 
%   danej iteracji do błędu globalnego poprzedniej iteracji, pierwszym
%   elementem jest 0
%   local_err_ratios  - wektor wartości stosunków błędu lokalnego dla 
%   danej iteracji do błędu lokalnego poprzedniej iteracji, pierwszym
%   elementem jest 0

% Inicjalizacja wektorów
global_err = zeros(iter_count,1);
local_err = zeros(iter_count,1);
global_err_ratios = zeros(iter_count,1);
local_err_ratios = zeros(iter_count,1);

% Przypisanie wartości z func_data dla lepszej czytelności kodu
b = func_data.b{func_num};
a = func_data.a{func_num};
x0 = func_data.x0{func_num};
xN = func_data.xN{func_num};
y0 = func_data.y0{func_num};
N = func_data.N{func_num};
func = func_data.func{func_num};
func_vec = func_data.func_vec{func_num};

for i = 1:iter_count
    % Aktualizacja danych w danej iteracji
    current_N = N*(2^(i-1));
    range = linspace(x0, xN, current_N+1);
    h = (xN-x0)/current_N;
    y_exact = func(range); % Dokładne rozwiązanie 
    y_numer = method(b,a,x0,xN,y0,current_N); % Rozwiązanie numeryczne

    % Obliczenie błędu globalnego
    global_err(i) = abs(y_exact(end) - y_numer(end));
    
    % Numeryczne obliczenie wartości na końcu przedziału za pomocą
    % dokładnych wartości początkowych
    if isequal(method, @MDO_Adams_Bashforth)
        y_local = method(b, a, xN-4*h, xN, func_vec(xN-4*h), 4, ...
            func_vec);
    elseif isequal(method, @RK4_general)
        y_local = method(b, a, xN-h, xN, func_vec(xN-h), 1);
    end

    % Obliczenie błędu lokalnego
    local_err(i) = abs(y_exact(end)-y_local(end));

    if i > 1 % Zapis stosunków błędów z danej iteracji
        global_err_ratios(i) = global_err(i-1) / global_err(i);
        local_err_ratios(i) = local_err(i-1) / local_err(i);
    end
end

end