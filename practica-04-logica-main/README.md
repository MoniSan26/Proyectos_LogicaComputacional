# Práctica 4: Programación Lógica

## Integrantes:

1. Ledesma Cuevas Eduardo
2. Navarro Fierro Michelle Alanis
3. Santana de la Rosa Mónica Guadalupe

## Ejercicios:

**Buen Fin**

La consulta para obtener las 3 tuplas buscadas es: `solucion(R).`

Se hace la base de datos definiendo los hechos conocidos a partir del enunciado del acertijo.

Se definen las 4 reglas dadas en el acertijo. En la se usa primera el predicado de la negación como falla `\+`. en la segunda se define un predicado, la tercera se usan comparaciones y pertenencias y en al cuatro, nuevamente se usa el predicado de la negación como falla `\+`.

Se define un predicado auxiliar para verificar que los elementos de las listas son distintos.

Se define el predicado para la solución.

**Cuenta Mayores**

El predicado se define con un hecho, el caso base cuando la lista es vacía y dos reglas reglas recursivas, que verifican un predicado, si el primer elemento es menor o mayor a N y en caso de serlo, define un hecho en el que se suma +1 al contador C.

**Intersección**

Se utilizan dos predicados auxiliares, el primero `interseccion_duplicados`, utiliza un hecho como caso base y dos reglas recursivas, en la primera regla recursiva se utiliza el operador de corte `!` para detener el backtracking si el predicado anterior es verdadero.

En el segundo predicado auxiliar, `elim_duplicados`, se en la segunda regla recursiva se utiliza el predicado de la negación como falla `\+`, para negar member(X,XS) y que la condición sea que X no esté en XS. En la definición del predicado se utiliza el operador pipe `|` para conservar el primer elemento de la lista.

**Invierte Lista**

Se define con un hecho para el caso base de lista vacia y una regla recursiva que guarda la cola en R1, luego la concatena con la cabeza y construye la lista invertida recursivamente.

**Último elemento**

El predicado se define con un hecho para el caso base, cuando la lista tiene un único elemento y la regla recursiva, que descarta la cabeza y recorre la lista recursivamente hasta llegar al ultimo elemento.

**Duplicados**

Se define un hecho para el caso base, cuando la lista es vacía.
La regla recursiva es un predicado que utiliza el operador pipe `|` para concatenar la cabeza a la lista y así duplicar cada elemento de la lista de manera recursiva.

**Suma total**

Se define un hecho para el caso base, cuando la lista es vacía.
La regla recursiva calcula la suma de la cola en S1 y a través de llamadas recursivas, suma la cabeza con el predicado `S is X + S1` para realizar la suma total.

**Repite**

Se define un hecho para el caso base, cuando la lista es vacía.
La regla recursiva verifica los predicado `N > 0` y `N1 is N - 1` para contar el número de veces que tiene que agregar `E` a la lista R usando el operador pipe `|`

**Cuenta Ocurrencias**

Se define un hecho para el caso base, cuando la lista es vacía.
Hay dos reglas recursivas, para cuando el elemento a contar es igual o diferente a la cabeza, para lo que se utiliza el operador de no unificación `\=`.

**Partición eficiente**

El predicado se define con una regla y 4 predicados, primero, se calcula la longitud de la lista original, se define un nuevo predicado para calcular la mitad de la longitud de la lista original utilizando el operador de división entera `//`, en el tercer predicado se define que L2 debe tener como longitud la mitad de la longitu de la lista original y finalmente se unen L2 y L3 para formar L1, de esta forma podemos "inferir" que L es la concatenación de L2 y L3, y que L2 y L3 tienen sus longitudes correctas de mitad, dados los predicados previos.

**Caminos**

Se define la base de datos con todas las adyacencias

El predicado caminos con acumulador es un predicado auxiliar del principal.

El predicado principal llama a la auxiliar con `[Inicio]` como la lista de nodos visitados. Una vez que encuentra un camino, lo invierte usando el predicado previamente definido en los ejercicios anteriores para que el camino final esté en el orden correcto.

El predicado auxiliar tiene un caso base. Si el nodo actual es el de destino, el camino está completo y el camino acumulado `C` es la solución.

El caso recursivo encuentra un nodo `Sig` que sea adyacente al nodo actual `Inicio`, usa predicado de la negación como falla `\+` para evitar ciclos y no visitar nodos ya recorridos, llama recursivamente al predicado y avanza hacia `Fin`, agregando `Sig` a la lista de nodos visitados usando el operador pipe `|`.
