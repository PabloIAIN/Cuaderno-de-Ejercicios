# Haskell — Programación Funcional

Ejercicios de programación funcional usando GHCi (intérprete) y archivos `.hs` compilables.

## Archivos

| Archivo | Descripción | Cómo ejecutar |
|---------|-------------|---------------|
| `baby.hs` | Funciones básicas: `doubleMe`, `doubleUs`, `doubleSmallNumber` | `ghci> :l baby` |
| `boomBangs.hs` | Lista intensional con filtro de impares | `ghci> :l boomBangs` |
| `removeNonUppercase.hs` | Filtrar solo letras mayúsculas de una cadena | `ghci> :l removeNonUppercase` |
| `tipos.hs` | Declaraciones de tipo, `addThree`, `circumference` | `ghci> :l tipos` |
| `patrones.hs` | Pattern matching: `lucky`, `sayMe`, `factorial` | `ghci> :l patrones` |
| `guardas.hs` | Guards: `bmiTell`, `max'` | `ghci> :l guardas` |
| `helloworld.hs` | Primer programa compilado | `ghc --make helloworld && ./helloworld` |
| `greeting.hs` | Entrada interactiva con `getLine` | `ghc --make greeting && ./greeting` |
| `LogAnalyzer.hs` | Proyecto integrador: analizador de logs de servidor | `ghc --make LogAnalyzer && ./LogAnalyzer` |

## Ejemplo rápido

```bash
$ ghci
ghci> :l baby
ghci> doubleMe 9
18
ghci> doubleUs 4 9
26
```
