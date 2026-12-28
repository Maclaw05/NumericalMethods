function [] = display_test_results(step_count, func_data, func_num , ...
    global_err, local_err, global_err_ratios, local_err_ratios)
% Dowejko Maciej
%
% Funkcja wyświetla w terminalu informacje dotyczące testów poprawnego
% działania głównego programu obliczeniowego.
% WEJŚCIE
%   step_count        - liczba iteracji testu (podwojeń kroku)
%   func_data         - struktura zawierająca dane o testowanych równaniach
%   różniczkowych; jej dokładny opis znajduje się w specyfikacjach funkcji 
%   II_order_funcs, I_order_func
%   func_num          - liczba oznaczająca numer informacji równania
%   różniczkowego przechowywanych w func_data
%   global_err        - wektor wartości błędów globalnych
%   local_err         - wektor wartości błędów lokalnych
%   global_err_ratios - wektor wartości stosunków błędów globalnych
%   local_err_ratios  - wektor wartości stosunków błędów lokalnych

% Przypisanie danych z struktury
N = func_data.N{func_num};
x0 = func_data.x0{func_num};
xN = func_data.xN{func_num};
eq = func_data.eq{func_num};
eq_ans = func_data.eq_ans{func_num};

fprintf('Równanie różniczkowe: %s\n', eq);
fprintf('Wybrane rozwiązanie analityczne: %s\n', eq_ans);
fprintf('x0 = %d, xN = %d\n',x0,xN);
fprintf('---------------------------------------------------------------');
fprintf('------------\n');
fprintf('   Liczba    |    Błąd     |    Błąd     ');
fprintf('|    Stosunek     |   Stosunek\n');
fprintf('   kroków    |   globalny  |   lokalny   ');
fprintf('|błędów globalnych|  błędów lok.\n');
fprintf('-------------|-------------|------------');
fprintf('-|-----------------|---------------\n')

% Pętla wypisująca dane
for j = 1:step_count
    step_count_curr = N * (2^(j-1));
    fprintf('%-13d|%-13.4e|%-13.4e|%-16.4f | %-16.4f\n', ...
            step_count_curr, global_err(j), local_err(j), ...
            global_err_ratios(j), local_err_ratios(j));
end

end