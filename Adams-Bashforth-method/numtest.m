function [] = numtest()
% Dowejko Maciej
%
% Funkcja mierzy czas wykonania iter_count wywołań funkcji RK4_general i 
% MDO_Adams_Bashforth, ich błędy globalne i lokalne dla wybranego
% równania różniczkowego pierwszego i drugiego rzędu. Wyniki przedstawia
% za pomocą funkcji display_numtest_results.

% Inicjalizacja zmiennych pomocniczych
N_count = 2500;
times = zeros(1,4);
global_err = zeros(1,4);
iter_count = 100; 

% Pobranie danych dla równań I rzędu
[func_data_I] = I_order_funcs();
func_num = 1;
b = func_data_I.b{func_num};
a = func_data_I.a{func_num};
x0 = func_data_I.x0{func_num};
xN = func_data_I.xN{func_num};
y0 = func_data_I.y0{func_num};

% Pętla mierząca czas metody RK4
tic;
for i = 1:iter_count
    RK4_general(b, a, x0, xN, y0, N_count);
end
times(1) = toc; 
[global_err(1), local_err(1), ~, ~] = get_test_data(1, func_data_I, ...
    func_num, @RK4_general); 

% Pętla mierząca czas metody AB4
tic;
for i = 1:iter_count
    MDO_Adams_Bashforth(b, a, x0, xN, y0, N_count);
end
times(2) = toc; 
[global_err(2), local_err(2), ~, ~] = get_test_data(1, func_data_I, ...
    func_num, @MDO_Adams_Bashforth); 

% Pobranie danych dla równań II rzędu
[func_data_II] = II_order_funcs();
b = func_data_II.b{func_num};
a = func_data_II.a{func_num};
x0 = func_data_II.x0{func_num};
xN = func_data_II.xN{func_num};
y0 = func_data_II.y0{func_num};

% Pętla mierząca czas metody RK4
tic;
for i = 1:iter_count
    RK4_general(b, a, x0, xN, y0, N_count);
end
times(3) = toc; 
[global_err(3), local_err(3), ~, ~] = get_test_data(1, func_data_II, ...
    func_num, @RK4_general); 

% Pętla mierząca czas metody AB4
tic;
for i = 1:iter_count
    MDO_Adams_Bashforth(b, a, x0, xN, y0, N_count);
end
times(4) = toc; 
[global_err(4), local_err(4), ~, ~] = get_test_data(1, func_data_I, ...
    func_num, @MDO_Adams_Bashforth); 

display_numtest_results(times, global_err, local_err, ...
    func_data_I.eq{func_num}, func_data_II.eq{func_num}, N_count);

end