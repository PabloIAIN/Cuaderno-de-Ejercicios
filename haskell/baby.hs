-- Cuaderno de Ejercicios Haskell
-- Ejercicios 4, 5 y 6: Primeras funciones

-- Ejercicio 4: doubleMe
doubleMe :: Num a => a -> a
doubleMe x = x + x

-- Ejercicio 5: doubleUs
doubleUs :: Num a => a -> a -> a
doubleUs x y = x*2 + y*2

-- Version alternativa usando doubleMe:
-- doubleUs x y = doubleMe x + doubleMe y

-- Ejercicio 6: doubleSmallNumber
doubleSmallNumber :: (Ord a, Num a) => a -> a
doubleSmallNumber x = if x > 100
                        then x
                        else x*2

doubleSmallNumber' :: (Ord a, Num a) => a -> a
doubleSmallNumber' x = (if x > 100 then x else x*2) + 1
