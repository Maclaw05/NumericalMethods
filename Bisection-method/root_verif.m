function r = root_verif(f,roots)
% Zadanie ZR
% Maciej Dowejko, 339053
%
% Weryfikacja potencjalnych miejsc zerowych pod kątem zgodności
% ze specyfikacją zadania rozgrzewkowego.
% WEJŚCIE
%   f - uchwyt do funkcji, która akceptuje wektor (lub macierz) jako
%   swój argument i oblicza odpowiednią wartość dla każdego elementu tego 
%   wektora
%   roots - wektor potencjalnych miejsc zerowych
% WYJŚCIE
%   r - wektor unikalnych miejsc zerowych

% Wektor pusty jest zwracany w przypadku braku pierwiastków
if isempty(roots)
    r = [];
    return;
end

% Wstępne zaalokowanie miejsca na wektor wyjściowy
unique_roots = NaN(size(roots));
unique_roots(1) = roots(1); 
unique_roots_count = 1;

for i = 2:length(roots)
    % Ostatni zaakceptowany unikalny pierwiastek
    v = unique_roots(unique_roots_count);
    w = roots(i); % Obecnie sprawdzany potencjalny pierwiastek
    
    % Wyznaczenie zmiennej d zgodnie ze specyfikacją zadania
    if abs(v) < 1
        d = eps();
    else
        d = abs(v) * eps();
    end
    
    % Sprawdzenie zmiany znaku w przedziale i braku duplikatu pierwiastka
    if sign(f(w - 500 * d)) ~= sign(f(w + 500 * d))
        if abs(w - v) >= 1000 * d
            unique_roots(unique_roots_count+1) = w;
            unique_roots_count = unique_roots_count + 1;
        end
    end
end

% Zwracamy wektor unikalnych pierwiastków bez wartości NaN
r = unique_roots(1:unique_roots_count);

end % function