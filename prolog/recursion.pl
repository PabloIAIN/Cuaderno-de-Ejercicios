% ============================================
% recursion.pl - Ejercicios de recursion
% Ejercicio 12
% ============================================

% Fibonacci
fibonacci(0, 0).
fibonacci(1, 1).
fibonacci(N, F) :-
    N > 1,
    N1 is N - 1,
    N2 is N - 2,
    fibonacci(N1, F1),
    fibonacci(N2, F2),
    F is F1 + F2.

% Potencia: Base^Exp = Resultado
potencia(_, 0, 1).
potencia(Base, Exp, R) :-
    Exp > 0,
    Exp1 is Exp - 1,
    potencia(Base, Exp1, R1),
    R is Base * R1.

% Contar hacia atras (imprime numeros)
cuenta_atras(0) :- write(0), nl.
cuenta_atras(N) :-
    N > 0,
    write(N), nl,
    N1 is N - 1,
    cuenta_atras(N1).
