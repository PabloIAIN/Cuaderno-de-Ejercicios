% ============================================
% familia.pl - Base de conocimiento familiar
% Ejercicios 3, 4, 5, 6
% ============================================

% --- Hechos (Facts) ---
% padre(X, Y) significa: X es padre de Y
padre(juan, maria).
padre(juan, pablo).
padre(pedro, juan).

% --- Reglas (Rules) ---
% X es abuelo de Y si X es padre de Z, y Z es padre de Y
abuelo(X, Y) :-
    padre(X, Z),
    padre(Z, Y).

% X es hermano de Y si comparten padre y no son la misma persona
hermano(X, Y) :-
    padre(Z, X),
    padre(Z, Y),
    X \= Y.

% X es hijo de Y (inverso de padre)
hijo(X, Y) :-
    padre(Y, X).
