function numtest()
% Dowejko Maciej
%
% Sprawdzenie dokładności kwadratury Gaussa-Laguerre'a dla funkcji nie
% tylko wielomianowych. Funkcja wykorzystuje MDO_Gauss_Laguerre do
% obliczenia wartości kwadratur dla wybranych funkcji. Wyświetla wyniki 
% numeryczne, wartości dokładne, błędy bezwzględne i względne.

clc;

% Wyświetlanie informacji wstępnych
naglowek = sprintf("Weryfikacja dokładności 10-punktowej " + ...
"kwadratury G-L\nTest funkcji ze znanym analitycznie wynikiem.\n\n");

naglowek = naglowek + sprintf('%-14s |%-15s|%-14s|%-14s|%s', ...
    'Funkcja f(x,y)', 'Wynik numeryczny', 'Wynik dokładny', ...
    'Błąd bezwzgl.', 'Błąd wzgl.');

separator_str = repmat('-',1,75);
disp(naglowek);
disp(separator_str);

% Komórka wskaźników na funkcje
wskazniki = {@(x,y)sin(3*x),@(x,y)x.^2.*cos(2*y), ...
@(x,y)(x + y).^2,@(x,y)exp(0.5*x + 0.5*y),@(x,y)exp(0.25*x + 0.1*y)};

% Wektor z nazwami funkcji do wyświetlenia w tabeli
nazwy = ["sin(3x)","x^2*cos(2*y)","(x + y)^2", ...
    "exp(0.5x+0.5y)","exp(0.25x+0.1y)"];

% Wektor z dokładnymi wartościami całek
wyniki_dokladne = [3/10,0.4,6,4,40/27];

% Główna pętla testująca
for i = 1:length(wskazniki)
    
    % Pobranie bieżącej funkcji, jej nazwy i dokładnego wyniku
    f = wskazniki{i};
    nazwa = nazwy(i);
    wartosc_dokladna = wyniki_dokladne(i);
    
    % Obliczanie wartości numerycznej za pomocą kwadratury Gaussa-Laguerre
    wartosc_numeryczna = MDO_Gauss_Laguerre(f);
    blad_bezwzgledny = abs(wartosc_dokladna - wartosc_numeryczna);
    
    % Unikamy dzielenia przez zero
    if wartosc_dokladna ~= 0
        blad_wzgledny = abs(blad_bezwzgledny/wartosc_dokladna);
    else
        blad_wzgledny = blad_bezwzgledny;
    end
    
    % Wyświetlenie wyników w sformatowanej tabeli
    data_fmt = '%-15s|%-15.7e |%-14.7e|%-14.6e|%-10.5e\n';
    fprintf(data_fmt, ...
        nazwa,wartosc_numeryczna,wartosc_dokladna, ...
        blad_bezwzgledny,blad_wzgledny);
end

disp(' ');

end % function