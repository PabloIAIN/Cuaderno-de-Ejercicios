-- Ejercicios 25, 26: Guardas

-- Ejercicio 25: bmiTell (version simple)
bmiTell :: (RealFloat a) => a -> String
bmiTell bmi
    | bmi <= 18.5 = "Tienes infrapeso"
    | bmi <= 25.0 = "Eres normal"
    | bmi <= 30.0 = "Tienes sobrepeso"
    | otherwise   = "Tienes obesidad"

-- Ejercicio 25b: bmiTell con calculo
bmiTell2 :: (RealFloat a) => a -> a -> String
bmiTell2 weight height
    | weight / height ^ 2 <= 18.5 = "Tienes infrapeso"
    | weight / height ^ 2 <= 25.0 = "Eres normal"
    | weight / height ^ 2 <= 30.0 = "Tienes sobrepeso"
    | otherwise                   = "Tienes obesidad"

-- Ejercicio 26: max'
max' :: (Ord a) => a -> a -> a
max' a b
    | a > b     = a
    | otherwise = b
