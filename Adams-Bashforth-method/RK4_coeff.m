function [omega, beta] = RK4_coeff()
% Dowejko Maciej
%
% Funkcja zwraca wektor i macierz wartości współczynników Ralstona.
% WYJŚCIE:
%   omega - wektor współczynników używanych przy dodawaniu wartości K_{n},
%   gdzie n = 0,1,2,3
%   beta  - macierz współczynników używanych przy obliczaniu wartości
%   K_{n}, gdzie n = 0,1,2,3

omega = [0.174760282262690; -0.551480662878733; 1.205535599396523; ...
     0.171184781219519];

beta = [0.4, 0, 0;
        0.296977609247753, 0.158759644971036, 0;
        0.218100388225921, -3.050965148692931, 3.832864760467010];
end