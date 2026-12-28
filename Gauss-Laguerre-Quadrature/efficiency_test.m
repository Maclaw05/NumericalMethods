function efficiency_test()
% Dowejko Maciej
%
% Porównanie wydajności implementacji kwadratury Gaussa-Laguerre'a i 
% przedstawienie wyników w tabeli. Każda implementacja oblicza 200 000 razy
% wartość kwadratury dla każdej z pięciu wybranych funkcji.

clc;
NUM_REPEATS_PER_FUNCTION = 200000;

% Komórka wskaźników na funkcje do całkowania
wskazniki_funkcji = {@(x,y)sin(3*x), @(x,y)x.^2.*cos(2*y), ... 
    @(x,y)(x+y).^2, @(x,y)exp(0.5*x+0.5*y), @(x,y)exp(0.25*x+0.1*y)};

% Komórka wskaźników na metody kwadratury do przetestowania
implementacje = {@MDO_Gauss_Laguerre, ... 
    @Gauss_Laguerre_meshgrid, @Gauss_Laguerre_loop};
nazwy_implementacji = {"Gauss_Laguerre_optimised", ...
    "Gauss_Laguerre_meshgrid", "Gauss_Laguerre_loop"};

% Wektor wyników
wyniki = zeros(1, 3);

fprintf('Rozpoczynanie testu wydajności...\n');
fprintf('Liczba powtórzeń na implementację: %d\n', ...
    NUM_REPEATS_PER_FUNCTION*5);

% Pętla po testowanych implementacjach
for j = 1:length(implementacje)
    
    obecna_funkcja = implementacje{j};
    tic;
    
    % Pętla po funkcjach anonimowych
    for i = 1:length(wskazniki_funkcji)
        
        f = wskazniki_funkcji{i};
        
        % Pętla wykonująca 200 000 wywołań dla jednej funkcji
        for k = 1:NUM_REPEATS_PER_FUNCTION
            obecna_funkcja(f);
        end
    end
    
    % Zapis czasu do wektora wyników
    wyniki(j) = toc;
end

% Wydruk podsumowania
disp(' ')
disp('--- PODSUMOWANIE CZASÓW WYKONANIA ---');
fprintf('Metoda: %-25s | Czas: %.4f s\n',nazwy_implementacji{1}, ...
    wyniki(1));
fprintf('Metoda: %-25s | Czas: %.4f s\n',nazwy_implementacji{2}, ...
    wyniki(2));
fprintf('Metoda: %-25s | Czas: %.4f s\n',nazwy_implementacji{3}, ...
    wyniki(3));

end % function