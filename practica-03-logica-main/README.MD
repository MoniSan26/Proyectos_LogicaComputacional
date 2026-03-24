# Práctica 03. Einstein

## Integrantes:

1. Ledesma Cuevas Eduardo
2. Navarro Fierro Michelle Alanis
3. Santana de la Rosa Mónica Guadalupe

## Descripción: 

En esta práctica resolvemos el acertijo de Einstein utilizando lógica proposicional y el solucionador SAT MiniSat. El resultado final es la asignación correcta de propiedades (color, nacionalidad, bebida, cigarro y mascota) a cada una de las 5 casas de acuerdo con las pistas dadas.

## Estrcutura del Código:

El módulo principal es Einstein.hs, que define:

### Tipos:
- Color, Nacionalidad, Bebida, Cigarro, Mascota: representan las distintas categorías del acertijo.
- Propiedad: un tipo unificado que envuelve todas las anteriores para usar en fórmulas SAT.

### Restricciones Lógicas:
Se crean fórmulas en lógica proposicional que representan las restricciones del acertijo. Estas se dividen en:

- Restricciones de unicidad: Cada casa debe tener exactamente una propiedad de cada tipo y cada propiedad debe 
    
    estar en exactamente una casa.
- Pistas del acertijo: Se codifican como fórmulas lógicas basadas en las 15 pistas originales.

## Descripción de funciones:

**Data:**

- data Color = Rojo
           | Verde
           | Blanco 
           | Amarillo
           | Azul deriving (Show, Eq, Ord)

Representa los colores que puede tener una casa. Se usarán como parte de la lógica para identificar propiedades.

**Lista:**

- colores :: [Color]

Lista con todos los colores. Usada para recorrer y generar fórmulas por cada color.

Lo mismo se aplica para los siguientes tipos:

- **data Nacionalidad** = Británico | Sueco | ...

- **data Bebida** = Té | Café | ...

- **data Cigarro** = Prince | PallMall | ...

- **data Mascota** = Perro | Pájaro | ...

Cada uno viene acompañado por una lista respectiva (nacionalidades, bebidas, etc.) para ser usados en los generadores de fórmulas.

**casaColor:**

- casaColor n = ExactlyOne [Var (n, Color c) | c <- colores]

Esta función genera una fórmula que representa que una casa en particular (número n) debe tener exactamente un color.
Internamente, hace una lista de variables: [Var (n, Color c) | c <- colores], que genera la variable lógica de tener 
cada uno de los colores en la casa n. Luego usa ExactlyOne para decir que para decir que de todas las nacionalidades 
posibles,
exactamente una se asigna a la casa n.

**tienenColor:**

- tienenColor = All [casaColor n | n <- [1..5]]

Construye la fórmula que garantiza que cada una de las 5 casas tenga exactamente un color.
Lo hace aplicando casaColor a cada casa del 1 al 5 con una lista por comprensión, utlizado
la función **All** que nos garantiza que se le aplicará a **todas** las casas.

**soloColor:**

- soloColor c = ExactlyOne [Var (n, Color c) | n <- [1..5]]

Esta función genera la fórmula que indica que un color c dado aparece **una única vez** entre las 5 casas.
Esto se hace creando las variables [Var (n, Color c) | n <- [1..5]] y usando ExactlyOne sobre ellas.

**colorUnico:**

- colorUnico = All [soloColor c | c <- colores]

Aplica soloColor a cada color de la lista colores, asegurando que cada color aparece una única vez en total sobre **todas**.

Las funciones **casaNacionalidad, tieneNacionalidad, soloNacionalidad, nacionalidadUnica, casaBebida, tienenBebida**, etc. 
siguen la misma lógica, siendo análogas a las antes definidas en **color**.

Estas funciones están organizadas por tipo de propiedad, y todas siguen esta estructura:

- casaX: asegura que una casa tenga exactamente una propiedad del tipo X.

- tienenX: aplica casaX a todas las casas.

- soloX: asegura que una propiedad X específica aparece solo una vez entre las casas.

- XUnico: aplica soloX a todos los elementos del tipo.

### Pistas

Para las pistas se utiliza `foldr1`, porque al trabajar con listas por comprensión y elementos de la lista `[1..5]`, sabemos que no es vacía, además como la operación que estamos utilizando `(:||:)` es conmutativa, da igual el orden de acumulación de la recursión, asímismo, por la evaluación perezosa de `foldr`, en cuanto encuentre el primer `True`, termina la evaluación sin tener que evaluar el resto de la lista.

**uno:**

- uno = foldr1 (:||:) [Var (n, Nacionalidad Británico) :&&: Var (n, Color Rojo) | n <- [1..5]]

La lista por comprensión genera las fórmulas individuales para cada casa n (de 1 a 5). Cada fórmula dice que la casa n tiene la nacionalidad "Británico" y el color "Rojo". `foldr1(:||:)` combina las fórmulas de la lista con el operador :||: (OR lógico). Esto significa que la pista será verdadera si alguna de las fórmulas individuales es verdadera.Esto representa la pista: "El británico vive en la casa roja".
Las pistas **dos**, **tres**, **cinco**,**siete**,**ocho**, **nueve** y **trece** son análogas.

**cuatro:**

- cuatro = Var (1, Nacionalidad Noruego)

Asegura que el noruego vive en la primera casa. No es una disyunción, se indica directamente.

**seis:**

seis = foldr1 (:||:) [Var (n-1, Color Verde) :&&: Var (n, Color Blanco) | n <- [2..5]]

- ""La casa verde está justo a la izquierda de la blanca""

Esta lista genera las fórmulas individuales para las casas 2 a 5. Cada fórmula dice que si la casa n es blanca, la casa inmediatamente anterior (n-1) debe ser verde. **foldr1 (:||:)** combina las fórmulas de la lista con el operador :||: (OR lógico). Esto significa que la pista será verdadera si alguna de las fórmulas individuales es verdadera.

**diez:**

diez = Var (3, Bebida Leche)

- "El hombre que vive en la casa del centro bebe leche."

La función diez simplemente define una variable lógica que afirma que la casa número 3 tiene la bebida "Leche". En otras pistas (como uno o seis), se utiliza foldr1 para combinar múltiples posibilidades con operadores lógicos. Esto es necesario cuando la pista puede cumplirse de varias maneras (por ejemplo, en cualquier casa de 1 a 5), en este caos nos referimos a la casa 3.

**once:**

once = foldr1 (:||:)
  [ Var (n, Cigarro Blends) :&&:
      (if n > 1 && n < 5 then Var (n-1, Mascota Gato) :||: Var (n+1, Mascota Gato)
       else if n > 1 then Var (n-1, Mascota Gato)
       else if n < 5 then Var (n+1, Mascota Gato)
       else No)
  | n <- [1..5]
  ]

- "El vecino que fuma Blends vive al lado del que tiene un gato."

La función once genera una fórmula lógica que asegura que si una casa tiene el cigarro "Blends", entonces al menos uno de sus vecinos tiene la mascota "Gato". Esto se logra mediante:

- Una lista con una fórmula para cada casa **n (de 1 a 5)**.
- Cada fórmula dice que si la casa n tiene el cigarro **"Blends" (Var (n, Cigarro Blends))**, entonces:


- Si la casa tiene vecinos a ambos lados **(n > 1 && n < 5)**, al menos uno de los vecinos debe tener la mascota **"Gato" (Var (n-1, Mascota Gato) :||: Var (n+1, Mascota Gato))**.
- Si la casa está al borde izquierdo **(n == 1)**, solo puede tener un vecino a la derecha **(Var (n+1, Mascota Gato))**.
- Si la casa está al borde derecho **(n == 5)**, solo puede tener un vecino a la izquierda **(Var (n-1, Mascota Gato))**.
- Si no hay vecinos (lo cual no ocurre en este caso porque siempre hay 5 casas), se usa No (una fórmula que siempre es falsa).
El uso de condiciones (if) en la lista por comprensión asegura que las fórmulas sean válidas para las casas en los bordes (1 y 5), donde no hay vecinos a ambos lados:
- **Casa 1 (n == 1)**: Solo tiene un vecino a la derecha **(n+1)**.

- **Casa 5 (n == 5)**: Solo tiene un vecino a la izquierda **(n-1)**.

- **Casas intermedias (n > 1 && n < 5)**: Tienen vecinos a ambos lados **(n-1 y n+1)**.

La lógica de las pistas **doce**,**catorce** y **quince** son análogas. 

**acertijo:**

- acertijo = All [...lista de fórmulas...]

Construye la fórmula completa del acertijo combinando todas las restricciones: que las propiedades estén bien distribuidas y que se cumplan todas las pistas del enunciado.

**solución**

- solucion = map fst . filter snd . toList <$> solve acertijo

Resuelve el acertijo utilizando el SAT solver solve, que devuelve una posible asignación de variables. Esta solución es una lista de pares (variable, Bool) que indican qué variables se hacen verdaderas. Luego, se filtran los valores verdaderos y se extrae la parte útil de cada par (fst), obteniendo la lista de propiedades verdaderas de cada casa.





















