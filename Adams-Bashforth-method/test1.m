function [] = test1()
% Dowejko Maciej
%
% Weryfikowanie rzędu metody Rungego-Kutty. Funkcja oblicza średnie błędy
% bezwzględne i względne dla wybranych liniowych równań różniczkowych 
% pierwszego i drugiego rzędu. Robi to dla wybranych liczb kroków,
% następnie oblicza stosunki błędu bezwzględnego dla danej liczby kroków
% do błędu bezwzględnego poprzedniej liczby kroków. Wypisuje wyniki.

func_count = 2; % Ilość testowanych funkcji danego rzędu
step_count = 5; % Ilość podwojeń kroku

header = sprintf("Weryfikowanie rzędu metody Rungego-Kutty\n");
header = sprintf("%sStosunek błędów globalnych dla metody 4-go rzędu", ...
    header);
header = sprintf("%s powinien wynosić ok. 16\n",header);
header = sprintf("%sStosunek błędów lokalnych dla metody 4-go rzędu", ...
    header);
header = sprintf("%s powinien wynosić ok. 32\n\n",header);
clc;
fprintf("%s",header);
fprintf("Testy dla liniowych równań różniczkowych I rzędu\n\n");

% Pobranie danych o równaniach różniczkowych I rzędu
[func_data] = I_order_funcs();

% Pętla testująca dla równań I rzędu
for i = 1:func_count 
    [global_err, local_err, global_err_ratios, local_err_ratios] = ...
    get_test_data(step_count, func_data, i, @RK4_general);
    if i == 2
        fprintf("\n");
        fprintf('Naciśnij dowolny klawisz, aby kontynuować...');
        pause;
        clc;
        fprintf("%s",header);
        fprintf("Testy dla liniowych równań różniczkowych I rzędu\n\n");
    end
    display_test_results(step_count, func_data, i, global_err, ...
        local_err, global_err_ratios, local_err_ratios);
end

fprintf("\n");
fprintf('Naciśnij dowolny klawisz, aby kontynuować...');
pause;
clc;
fprintf("%s",header);
fprintf("Testy dla liniowych równań różniczkowych II rzędu\n\n");

% Pobranie danych o równaniach różniczkowych II rzędu
[func_data] = II_order_funcs();

% Pętla testująca dla równań II rzędu
for i = 1:func_count
    [global_err, local_err, global_err_ratios, local_err_ratios] = ...
        get_test_data(step_count, func_data, i, @RK4_general);
    if i == 2
        fprintf('\nNaciśnij dowolny klawisz, aby kontynuować...');
        pause;
        clc;
        fprintf("%s",header);
        fprintf("Testy dla liniowych równań różniczkowych II rzędu\n\n");
    end
    display_test_results(step_count, func_data, i, global_err, ...
        local_err, global_err_ratios, local_err_ratios);
end

end