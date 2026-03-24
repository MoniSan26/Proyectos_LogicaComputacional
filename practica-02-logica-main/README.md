**Integrantes del equipo:**
Ledesma Cuevas Eduardo

Navarro Fierro Michelle Alanis

Santana de la Rosa Mónica Guadalupe

**show**
Utiliza pattern matching para construir las cadenas recursivamente.

**conjPotencia**
Se define con 2 casos
Un caso base, si recibe una lista vacía, devuelve una lista con una lista vacía.

El caso recursivo va a ir construyendo los subconjuntos de la siguiente manera:
Primero calcula la potencia de la cola, luego utilizando map y la función x: agrega la cabeza de la lista a la potencia de todos los conjuntos de la cola y concatena ambas listas.

Es decir, si tenemos [1,2]

Primero obtenemos la potencia de la cola, [2]

Con la primera llamada recursiva de la cola obtenemos [], y agregando x a la cola, obtenemos [2], por lo tanto, la potencia de la cola es [[],[2]]

Con map y x:, agregamos la cabeza a todos los elementos de la potencia de la cola, es decir, agregamos 1 a [] y [2], obteniendo [1] y [1,2]

Finalmente concatenamos ambas listas, la potencia de la cola [[],[2]] y la potencia de la cola con x agregado a todos los elementos, [[1] [1,2]], para obtener el resultado final, [[],[2],[1],[1,2]]

**vars**
Utiliza pattern matching para extrer las cadenas recursivamentes. 

Se utiliza nub de la librería Data.List en los operadores binarios para deshacerse de las variables repetidas.

**interpretacion**
Utiliza pattern matching y las funciones de interpretación vistas en clase para definir los valores de salida. 

**modelos**
Utilizando la función conjPotencia y vars, construimos el conjunto potencia, utilizando filter y la función de interpretación, creamos una nueva lista con los estados para los cuales interpretación regresa true, es decir todos los estados que satisfacen a la fórmula.

**tautologia**
Utiliza las funciones interpretación, conjPotencia y vars como funciones auxiliares para definir su salida. interpretación recibe como argumento la fórmula p y la lista del conjPotencia de p, es decir, todos los estados posibles de la fórmula. Usando all evalúa que todas las interpretaciones posibles regresen True.

**contradiccion**
Lo mismo que tautología, con la diferencia de que utilizando el operador "." realiza una composición de funciones con not, para negar la salida de interpretación y con all, comprobar que la salida de todas las interpretaciones posibles de p sea False.

**esSatisfacible**
Utiliza la función any con interpretación  y la lista dada por conjPotencia (vars p) para buscar que exista al menos una interpretación que satisfaga la fórmula.

**deMorgan**
Utiliza pattern matching y recursión.

**elimImplicacion**
Utiliza pattern matching y recursión.

**elimEquivalencias**
Utiliza pattern matching y recursión.
