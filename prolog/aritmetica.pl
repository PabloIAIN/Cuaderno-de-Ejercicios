% ============================================
% aritmetica.pl - Funciones aritmeticas
% Ejercicio 10
% ============================================

% Calcular el doble de un numero
doble(X, R) :- R is X * 2.

% Calcular el cuadrado
cuadrado(X, R) :- R is X * X.

% Calcular el factorial
factorial(0, 1).
factorial(N, F) :-
    N > 0,
    N1 is N - 1,
    factorial(N1, F1),
    F is N * F1.

% Calcular el maximo de dos numeros
maximo(X, Y, X) :- X >= Y.
maximo(X, Y, Y) :- Y > X.

% Calcular el IMC
imc(Peso, Altura, IMC) :- IMC is Peso / (Altura * Altura).
