# Prolog — Programación Lógica

Ejercicios de programación lógica usando SWI-Prolog. Cada archivo `.pl` es una base de conocimiento que se carga en el intérprete.

## Archivos

| Archivo | Descripción | Cómo ejecutar |
|---------|-------------|---------------|
| `familia.pl` | Hechos y reglas familiares: `padre`, `abuelo`, `hermano`, `hijo` | `swipl familia.pl` |
| `aritmetica.pl` | Funciones aritméticas: `doble`, `cuadrado`, `factorial`, `maximo`, `imc` | `swipl aritmetica.pl` |
| `listas.pl` | Operaciones con listas: `primero`, `cola`, `ultimo`, `longitud`, `suma`, `pertenece` | `swipl listas.pl` |
| `recursion.pl` | Recursión: `fibonacci`, `potencia`, `cuenta_atras` | `swipl recursion.pl` |
| `experto.pl` | **Proyecto final:** Sistema experto de diagnóstico médico | `swipl experto.pl` |

## Ejemplo rápido

```bash
$ swipl familia.pl
?- padre(juan, Quien).
Quien = maria ;
Quien = pablo.

?- abuelo(pedro, Nieto).
Nieto = maria ;
Nieto = pablo.
```

## Sistema Experto — Ejemplo de uso

```prolog
$ swipl experto.pl
?- assert(tiene(pepe, fiebre)).
?- assert(tiene(pepe, tos)).
?- diagnosticar(pepe).
--- Iniciando Diagnostico ---
El paciente pepe necesita: medicamento_gripe.
true.
```
