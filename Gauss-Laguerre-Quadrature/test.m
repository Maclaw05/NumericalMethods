function test()
% Dowejko Maciej
%
% Weryfikowanie rzędu 10-punktowej kwadratury Gaussa-Laguerre'a. Funkcja 
% wykorzystuje MDO_Gauss_Laguerre do obliczenia wartości kwadratur
% dla f(x,y) = x^k (gdzie k = 0,1,2,...,20). Wyświetla wyniki numeryczne,
% wartości dokładne, błędy bezwzględne i względne.

clc;

% Wyświetlanie informacji wstępnych
header_str = sprintf("Weryfikowanie rzędu 10-punktowej kwadratury " + ...
"Gaussa-Laguerre'a\nTeoria: Metoda powinna być dokładna dla " + ...
"wielomianów stopnia <= 19\n\n");

header_str = header_str + sprintf('%-8s | %-17s| %-15s| %-14s| %s', ...
    'Wielomian','Wynik numeryczny','Wynik dokładny','Błąd bezwzgl.',...
    'Błąd wzgl.');

separator_str = repmat('-',1,75);
disp(header_str);
disp(separator_str);


% Główna pętla testująca
for stopien = 0:20
    
    % Funkcja testowana
    f = @(x,y)x.^stopien;
    
    % Obliczenie wartości numerycznej
    wartosc_numeryczna = MDO_Gauss_Laguerre(f);
    
    % Obliczenie dokładnej wartości analitycznej
    wartosc_dokladna = factorial(stopien);
    
    % Obliczenie błędu bezwzględnego i względnego
    blad_bezwzgledny = abs(wartosc_dokladna - wartosc_numeryczna);
    blad_wzgledny = abs(blad_bezwzgledny/wartosc_dokladna);
   
    % Zapełnienie ekranu
    if stopien == 11
        disp(' ');
        disp('Naciśnij dowolny klawisz, aby kontynuować...');
        pause;
        clc;
        disp(header_str);
        disp(separator_str);
    end

    % Wyświetlenie wyników
    fprintf('x^%-8d| %-17.10e| %-15.8e| %-14.6e| %-10.5e\n', ...
    stopien,wartosc_numeryczna,wartosc_dokladna,blad_bezwzgledny, ...
    blad_wzgledny);
end
disp(' ');

end % function