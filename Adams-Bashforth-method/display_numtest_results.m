function [] = display_numtest_results(times, global_err, local_err, ...
    eq1_str, eq2_str, N)
% Dowejko Maciej
%
% Funkcja wyświetla w terminalu informacje dotyczące eksperymentu
% numerycznego (numtest).
% WEJŚCIE:
%   times       - Wektor z czasami wykonania
%   global_err  - Wektor z wartościami błędów globalnych na końcu 
%   przedziału.
%   local_err   - Wektor z wartościami błędów lokalnych na końcu 
%   przedziału.
%   eq1_str     - Ciąg znaków z równaniem I rzędu.
%   eq2_str     - Ciąg znaków z równaniem II rzędu.
%   N           - Liczba kroków użyta w teście.

clc;
fprintf('Porównanie dokładności i wydajności metody wielokrokowej\n');
fprintf('(Adamsa-Bashfortha) do jednokrokowej (Rungego-Kutty)\n');
fprintf('Liczba kroków = %d\n\n',N);

% Tabela dla równania I rzędu
fprintf('Równanie I rzędu: %s\n', eq1_str);
fprintf('---------------------------------------------------------------');
fprintf('------------\n');
fprintf('%-17s | %-10s | %-22s | %-20s\n', 'Metoda', 'Czas', ...
    'Błąd globalny', 'Błąd lokalny');
fprintf('---------------------------------------------------------------');
fprintf('------------\n');
fprintf('%-17s | %-10.4f | %-22.4e | %-20.4e\n', 'Runge-Kutta 4', ...
    times(1), global_err(1), local_err(1));
fprintf('%-16s | %-10.4f | %-22.4e | %-20.4e\n', 'Adams-Bashforth 4', ...
    times(2), global_err(2), local_err(2));
fprintf('\n');

% Tabela dla równania II rzędu
fprintf('Równanie II rzędu: %s\n', eq2_str);
fprintf('---------------------------------------------------------------');
fprintf('------------\n');
fprintf('%-17s | %-10s | %-22s | %-20s\n', 'Metoda', 'Czas', ...
    'Błąd globalny', 'Błąd lokalny');
fprintf('---------------------------------------------------------------');
fprintf('------------\n');
fprintf('%-17s | %-10.4f | %-22.4e | %-20.4e\n', 'Runge-Kutta 4', ...
    times(3), global_err(3), local_err(3));
fprintf('%-16s | %-10.4f | %-22.4e | %-20.4e\n', 'Adams-Bashforth 4', ...
    times(4), global_err(4), local_err(4));
fprintf('\n');

end