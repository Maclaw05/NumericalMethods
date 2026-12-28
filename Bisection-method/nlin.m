function r = nlin(f)
% Zadanie ZR
% Maciej Dowejko, 339053
% Total minipoints score: 818.7
%
% Znajdowanie rzeczywistych miejsc zerowych funkcji ciagłej metodą bisekcji
% WEJŚCIE
%   f - uchwyt do funkcji, która akceptuje wektor (lub macierz) jako
%   swój argument i oblicza odpowiednią wartość dla każdego elementu tego 
%   wektora
% WYJŚCIE
%   r - poziomy wektor miejsc zerowych

% Wstępne generowanie wektora argumentów i wartości
[x,y] = initial_points(f);

% Odrzucenie niepoprawnych danych i wyznaczenie wektora pomocniczego
[x,y,change_index] = vector_prep(x,y);

% Wstępne zaalokowanie miejsca na wektor potencjalnych pierwiastków
range_count = length(change_index);
roots = zeros(1, range_count);

% Bisekcja dla każdego przedziału, w którym następuje zmiana znaku 
% wartości funckji
for i = 1:range_count

    a = x(change_index(i)); % Początek przedziału
    b = x(change_index(i)+1); % Koniec przedziału
    fa = y(change_index(i)); % Wcześniej obliczona wartość pocz. przedziału
    
    c = bisection(f,a,b,fa); % Potencjalny pierwiastek
    
    roots(i) = c; % Dodanie do wektora potencjalnych pierwiastków
end

r = root_verif(f,roots); % Weryfikacja potencjalnych pierwiastków

end % function