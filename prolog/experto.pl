% ============================================
% experto.pl - Sistema Experto de Diagnostico
% Ejercicios 13, 14, 15, 16
% ============================================

% --- Base de Conocimiento ---
% Sintomas de enfermedades
sintoma(gripe, fiebre).
sintoma(gripe, tos).
sintoma(alergia, estornudos).
sintoma(alergia, picazon_ojos).
sintoma(migrania, dolor_cabeza).
sintoma(migrania, sensibilidad_luz).
sintoma(covid, fiebre).
sintoma(covid, perdida_olfato).
sintoma(covid, tos).
sintoma(gastritis, dolor_estomago).
sintoma(gastritis, nauseas).

% Reglas de diagnostico
tiene_enfermedad(Paciente, Enfermedad) :-
    sintoma(Enfermedad, Sintoma),
    tiene(Paciente, Sintoma).

% Regla de tratamiento
necesita_medicamento(Paciente, medicamento_gripe) :-
    tiene_enfermedad(Paciente, gripe).
necesita_medicamento(Paciente, antihistaminico) :-
    tiene_enfermedad(Paciente, alergia).
necesita_medicamento(Paciente, analgesico) :-
    tiene_enfermedad(Paciente, migrania).
necesita_medicamento(Paciente, antiviral) :-
    tiene_enfermedad(Paciente, covid).
necesita_medicamento(Paciente, omeprazol) :-
    tiene_enfermedad(Paciente, gastritis).

% --- Hechos Dinamicos ---
:- dynamic tiene/2.

% --- Motor de Inferencia ---
diagnosticar(Paciente) :-
    write('--- Iniciando Diagnostico ---'), nl,
    (   necesita_medicamento(Paciente, Med)
    ->  format('El paciente ~w necesita: ~w.~n',
              [Paciente, Med])
    ;   format('No se detecto enfermedad grave para ~w.~n',
              [Paciente])
    ).

% Diagnostico completo (lista todos los medicamentos)
diagnostico_completo(Paciente) :-
    write('=== Diagnostico Completo ==='), nl,
    forall(
        necesita_medicamento(Paciente, Med),
        format('  -> ~w necesita: ~w~n',
              [Paciente, Med])
    ).
