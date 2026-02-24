# Paradigmas de Programación — Cuaderno de Ejercicios

**Materia:** Paradigmas de Programación  
**Carrera:** Ingeniería en Electrónica y Telecomunicaciones  
**Universidad de Montemorelos** — 8° Semestre  
**Unidad 1:** Programación Lógica y Funcional

---

## Contenido

### [Haskell — Programación Funcional](./haskell/)

Ejercicios del paradigma funcional usando GHCi y archivos `.hs`:

| # | Archivo | Tema |
|---|---------|------|
| 1-3 | *(GHCi directo)* | Aritmética básica, booleanos, funciones predefinidas |
| 4-6 | `baby.hs` | `doubleMe`, `doubleUs`, `doubleSmallNumber` (if-then-else) |
| 7-12 | *(GHCi directo)* | Listas, rangos, listas infinitas (`cycle`, `repeat`) |
| 13-15 | `boomBangs.hs` | Listas intensionales (list comprehensions) |
| 16 | `removeNonUppercase.hs` | Filtrar caracteres con list comprehension |
| 17 | *(GHCi directo)* | Listas intensionales anidadas |
| 18-21 | `tipos.hs` | Tuplas, tipos, `Float` vs `Double` |
| 22-24 | `patrones.hs` | Pattern matching: `lucky`, `sayMe`, `factorial` |
| 25-26 | `guardas.hs` | Guards: `bmiTell`, `max'` |
| 27 | `helloworld.hs` | Hello World compilado |
| 28 | `greeting.hs` | Entrada/salida con `do` y `getLine` |
| 29 | `LogAnalyzer.hs` | **Proyecto integrador:** Analizador de logs |

### [Prolog — Programación Lógica](./prolog/)

Ejercicios del paradigma lógico usando SWI-Prolog:

| # | Archivo | Tema |
|---|---------|------|
| 1-2 | *(swipl directo)* | Evaluación aritmética, operadores |
| 3-6 | `familia.pl` | Hechos, reglas, consultas, `hermano`, `hijo` |
| 7-9 | *(swipl directo)* | `assert`, `retract`, `make` |
| 10 | `aritmetica.pl` | `doble`, `cuadrado`, `factorial`, `maximo`, `imc` |
| 11 | `listas.pl` | Cabeza, cola, último, longitud, suma, pertenencia |
| 12 | `recursion.pl` | Fibonacci, potencia, cuenta atrás |
| 13-16 | `experto.pl` | **Proyecto final:** Sistema experto de diagnóstico médico |

---

## Requisitos

### Haskell
```bash
# Instalar GHC (Glasgow Haskell Compiler)
# Windows: descargar de https://www.haskell.org/ghcup/
# Linux/Mac:
curl --proto '=https' --tlsv1.2 -sSf https://get-ghcup.haskell.org | sh

# Ejecutar el intérprete
ghci

# Cargar un archivo
ghci> :l baby
```

### Prolog
```bash
# Instalar SWI-Prolog
# Windows: descargar de https://www.swi-prolog.org/download/stable
# Linux:
sudo apt install swi-prolog
# Mac:
brew install swi-prolog

# Cargar un archivo
swipl familia.pl
```
