% ============================================
% listas.pl - Operaciones con listas
% Ejercicio 11
% ============================================

% Primer elemento de una lista (cabeza)
primero([X|_], X).

% Cola de una lista (todo menos el primero)
cola([_|T], T).

% Ultimo elemento de una lista
ultimo([X], X).
ultimo([_|T], X) :- ultimo(T, X).

% Longitud de una lista
longitud([], 0).
longitud([_|T], N) :-
    longitud(T, N1),
    N is N1 + 1.

% Suma de todos los elementos
suma([], 0).
suma([X|T], S) :-
    suma(T, S1),
    S is S1 + X.

% Pertenencia: X pertenece a la lista?
pertenece(X, [X|_]).
pertenece(X, [_|T]) :- pertenece(X, T).
