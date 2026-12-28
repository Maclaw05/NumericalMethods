function [c] = bisection(f,a,b,fa)
% Zadanie ZR
% Maciej Dowejko, 339053
%
% Wyznaczanie potencjalnego miejsca zerowego funkcji f w przedziale [a,b]
% sposobem bisekcji.
% WEJŚCIE
%   f - wskaźnik do funkcji
%   a - liczba rzeczywista, początek przedziału
%   b - liczba rzeczywista, koniec przedziału
%   fa - wartość funkcji f odpowiadające argumentowi a
% WYJŚCIE
%   c - potencjalne miejsce zerowe

% Bisekcja
iter_max = 100;
for iter = 1:iter_max 
        c = (a + b) / 2;
        fc = f(c);
        
        % Warunki wczesnego zakończenia bisekcji
        if (b - a) < eps(c) || fc == 0
            break;
        end
        
        % Zawężenie przedziału
        if sign(fc) == sign(fa)
            a = c;
            fa = fc;
        else
            b = c;
        end
end

end % function