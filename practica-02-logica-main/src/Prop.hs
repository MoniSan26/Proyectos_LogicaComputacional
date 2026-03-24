module Prop where

import Data.List

-- Profesor: Manuel Soto Romero
-- Ayudante: Diego Méndez Medina
-- Ayudante: José Alejandro Pérez Marquez
-- Laboratorio: Erick Daniel Arroyo Martínez
-- Laboratorio: Erik Rangel Limón

-- ------------------------------------------------------------------------------
-- Definicion de los tipos de datos siguientes:
-- Prop para representar las fórmulas proporsicionales usando los
-- constructores T, F, Var, Neg, Conj, Disy, Impl y Equiv para formulas atomicas,
-- negaciones, conjunciones, implicaciones y equivalencias respectivamente.
-- ------------------------------------------------------------------------------

data Prop = T | F | Var String
          | Neg Prop
          | Conj Prop Prop | Disy Prop Prop 
          | Impl Prop Prop | Equiv Prop Prop deriving Eq

type Estado = [String]

-- ------------------------------------------------------------------------------
-- Ejercicio 1.
-- Definir un ejemplar de la clase Show para el tipo de dato Prop que muestre una
-- cadena que represente las formulas proposicionales en notacion infija.
-- ------------------------------------------------------------------------------

instance Show Prop where
    show :: Prop -> String
    show T = "T"
    show F = "F"
    show (Var p) = p
    show (Neg p) = "¬" ++ show p
    show (Conj p q) = "(" ++ show p ++ "/\\" ++ show q ++ ")"
    show (Disy p q) = "(" ++ show p ++ "\\/" ++ show q ++ ")"
    show (Impl p q) = "(" ++ show p ++ "->" ++ show q ++ ")"
    show (Equiv p q) = "(" ++ show p ++ "<->" ++ show q ++ ")"
    
-- ------------------------------------------------------------------------------
-- Ejercicio 2
-- Definir la funcion conjPotencia, tal que la aplicación de la funcion es la
-- lista de todos los subconjuntos de x.
-- ------------------------------------------------------------------------------
conjPotencia :: [a] -> [[a]]
conjPotencia [] = [[]]
conjPotencia (x:xs) = conjPotencia xs ++ map (x:) (conjPotencia xs)

-- ------------------------------------------------------------------------------
-- Ejercicio 3.
-- Definir la función vars::Prop -> [String] que devuelve el conjunto de variables
-- proposicionales de una fórmula.
-- ------------------------------------------------------------------------------

vars :: Prop -> [String]
vars T = []
vars F = []
vars (Var p) = [p]
vars (Neg p) = vars p
vars (Conj p q) = nub (vars p ++ vars q)
vars (Disy p q) = nub (vars p ++ vars q)
vars (Impl p q) = nub (vars p ++ vars q)
vars (Equiv p q) = nub (vars p ++ vars q)

-- ------------------------------------------------------------------------------
-- Ejercicio 4.
-- Definir la función interpreta que dada una formula proposicional y un estado
-- regrese la interpretación obtenida de la fórmula en dicho estado.
-- ------------------------------------------------------------------------------
    
interpretacion :: Prop -> Estado -> Bool
interpretacion T estado = True
interpretacion F estado = False
interpretacion (Var p) estado = p `elem` estado
interpretacion (Neg p) estado = not(interpretacion p estado)
interpretacion (Conj p q) estado = interpretacion p estado && interpretacion q estado
interpretacion (Disy p q) estado = interpretacion p estado || interpretacion q estado
interpretacion (Impl p q) estado 
    | interpretacion p estado = interpretacion q estado
    | otherwise = True
interpretacion (Equiv p q) estado = interpretacion p estado == interpretacion q estado

-- ------------------------------------------------------------------------------
-- Ejercicio 5.
-- Definir la funcion modelos :: Prop -> [Estado] que dada una fórmula devuelve
-- una lista de estados que satisfacen a dicha fórmula.
-- ------------------------------------------------------------------------------
modelos :: Prop -> [Estado]
modelos p = filter (interpretacion p) (conjPotencia (vars (p)))

-- ------------------------------------------------------------------------------
-- Ejercicio 6.
-- Definir una función que dada una fórmula proposicional, indique si es una 
-- tautologia.
-- Firma de la funcion: tautologia:: Prop -> Bool
-- ------------------------------------------------------------------------------

tautologia :: Prop -> Bool
tautologia p = all (interpretacion p) (conjPotencia (vars p))

-- ------------------------------------------------------------------------------
-- Ejercicio 7.
-- Definir una funcion que dada una fórmula proposicional, indique si es una
-- contradicción.
-- firma de la funcion: contradiccion :: Prop -> Bool
-- ------------------------------------------------------------------------------
contradiccion :: Prop -> Bool
contradiccion p = all (not . interpretacion p) (conjPotencia (vars p))

-- ------------------------------------------------------------------------------
-- Ejercicio 8.
-- Definir una función que dada una fórmula proposicional phi, verifique si es 
-- satisfacible.
-- ------------------------------------------------------------------------------
esSatisfacible :: Prop -> Bool
esSatisfacible p = any (interpretacion p) (conjPotencia (vars p))

-- ------------------------------------------------------------------------------
-- Ejercicio 9.

-- Definir una función que elimine dobles negaciones y aplique las
-- leyes de DeMorgan dada una fórmula proposicional phi.
-- ------------------------------------------------------------------------------
deMorgan :: Prop -> Prop
deMorgan (Neg (Neg p)) = deMorgan p
deMorgan (Neg (Conj p q)) = (Disy ((deMorgan (Neg p))) ((deMorgan (Neg q))))
deMorgan (Neg (Disy p q)) = (Conj ((deMorgan (Neg p))) ((deMorgan (Neg q))))
deMorgan (Neg p) = (Neg (deMorgan p))
deMorgan (Conj p q) = (Conj (deMorgan p) (deMorgan q))
deMorgan (Disy p q) = (Disy (deMorgan p) (deMorgan q))
deMorgan (Impl p q) = (Impl (deMorgan p) (deMorgan q))
deMorgan (Equiv p q) = (Equiv (deMorgan p) (deMorgan q))
deMorgan p = p

-- ------------------------------------------------------------------------------
-- Ejercicio 10.
-- Definir una función que elimine las implicaciones lógicas de una proposición
-- ------------------------------------------------------------------------------
elimImplicacion :: Prop -> Prop
elimImplicacion (Impl p q) = Disy (Neg (elimImplicacion p)) (elimImplicacion q)
elimImplicacion (Neg p) = Neg (elimImplicacion p)
elimImplicacion (Conj p q) = Conj (elimImplicacion p) (elimImplicacion q)
elimImplicacion (Disy p q) = Disy (elimImplicacion p) (elimImplicacion q)
elimImplicacion (Equiv p q) = elimEquivalencias (Equiv p q)
elimImplicacion p = p

-- ------------------------------------------------------------------------------
-- Ejercicio 11.
-- Definir una funcion que elimine las equivalencias lógicas de una proposición.
-- ------------------------------------------------------------------------------
elimEquivalencias :: Prop -> Prop
elimEquivalencias (Equiv p q) = Conj (Disy (Neg (elimImplicacion p)) (elimImplicacion q)) (Disy (Neg (elimImplicacion q)) (elimImplicacion p))
elimEquivalencias (Neg p) = Neg (elimEquivalencias p)
elimEquivalencias (Conj p q) = Conj (elimEquivalencias p) (elimEquivalencias q)
elimEquivalencias (Disy p q) = Disy (elimEquivalencias p) (elimEquivalencias q)
elimEquivalencias (Impl p q) = Disy (Neg (elimEquivalencias p)) (elimEquivalencias q)
elimEquivalencias p = p

-- ------------------------------------------------------------------------------
-- Número de pruebas a hacer.
-- Puedes cambiar este valor siempre y cuando éste sea mayor o igual a 100.
-- ------------------------------------------------------------------------------
pruebas :: Int
pruebas = 1000
