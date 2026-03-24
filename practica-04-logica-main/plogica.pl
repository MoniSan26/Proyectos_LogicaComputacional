% Profesor: Manuel Soto Romero
% Ayudante: Diego Méndez Medina
% Ayudante: José Alejandro Pérez Marquez
% Laboratorio: Erick Daniel Arroyo Martínez
% Laboratorio: Erik Rangel Limón

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Funciones de listas
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% contar_mayores(+N, +Lista, -Cantidad)
% Cuenta cuántos elementos en la lista son mayores que N

% Caso base: lista vacía
contar_mayores(_, [], 0).

% Caso: el primer elemento es mayor que N
contar_mayores(N, [X|XS], C) :-
    X > N,
    contar_mayores(N, XS, C1),
    C is C1 + 1.

% Caso: el primer elemento no es mayor que N
contar_mayores(N, [X|XS], C) :-
    X =< N,
    contar_mayores(N, XS, C).

% interseccion(+Lista1, +Lista2, -Interseccion)
% Devuelve la intersección de dos listas

% Predicado auxiliar calcula interseccion con duplicados
% Caso base, una de las listas es vacía 
interseccion_duplicados([], _, []).

% Caso: X está en L2 
interseccion_duplicados([X|XS], L2, [X|R]) :-
    member(X, L2), !,
    interseccion_duplicados(XS, L2, R).

% Caso: X no está en L2
interseccion_duplicados([_|XS], L2, R) :-
    interseccion_duplicados(XS, L2, R).

% Predicado auxiliar para eliminar los duplicados
% Caso base, las dos listas son vacías
elim_duplicados([],[]).

% Caso: X no está duplicado
elim_duplicados([X|XS], [X|R]) :-
    \+ member(X, XS),
    elim_duplicados(XS, R).

% Caso: X está duplicado
elim_duplicados([X|XS], R) :-
    member(X, XS),
    elim_duplicados(XS, R).

% Predicado de interseccion sin duplicados
interseccion(L1, L2, R) :-
    interseccion_duplicados(L1, L2, RDuplicados),
    elim_duplicados(RDuplicados, R).

% invierte(+Lista, -Invertida)
% Invierte una lista

% Caso base, la lista es vacía
invierte([], []).

% Caso: La lista es no vacía
invierte([X|XS], R) :-
    invierte(XS, R1),
    append(R1, [X], R).

% ultimo(+Lista, -UltimoElemento)
% Devuelve el último elemento de una lista

% Caso base, la lista tiene un elemento
ultimo([X], X).

% Caso: la lista tiene mas de un elemento
ultimo([_|XS], X) :-
    ultimo(XS, X).

% duplica(+Lista, -ListaDuplicada)
% Duplica cada elemento de la lista

% Caso base, la lista es vacía
duplica([], []).

% Caso: La lista es no vacía
duplica([X|XS], [X, X|R]) :-
    duplica(XS, R).

% suma_lista(+Lista, -Suma)
% Suma todos los elementos de una lista

% Caso base, la lista es vacía
suma_lista([], 0).

% Caso: La lista es no vacía
suma_lista([X|XS], S) :-
    suma_lista(XS, S1),
    S is X + S1.

% repite(+Elemento, +Cantidad, -Lista)
% Genera una lista con el elemento repetido N veces

% Caso base, la lista es vacía
repite(_, 0, []).

% Caso: La lista es no vacía
repite(E, N, [E|R]) :-
    N > 0,
    N1 is N - 1,
    repite(E, N1, R).

% cuenta(+Elemento, +Lista, -Cantidad)
% Cuenta cuántas veces aparece un elemento en la lista

% Caso base, la lista es vacía
cuenta(_, [], 0).

% Caso: La cabeza es igual al elemento a contar
cuenta(E, [E|XS], N) :-
    cuenta(E, XS, N1),
    N is N1 + 1.

% Caso: La cabeza es diferente al elemento a contar
cuenta(E, [X|XS], N) :-
    E \= X,
    cuenta(E, XS, N).

% particion(+Lista, -PrimeraMitad, -SegundaMitad)
% Divide una lista en dos mitades
particion(L1, L2, L3) :-
    length(L1, Longitud),
    MitadLongitud is Longitud // 2,
    length(L2, MitadLongitud),
    append(L2, L3, L1).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Grafo y búsqueda de caminos
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Base de datos de adyacencias 
adyacente(a, b).
adyacente(b, a).
adyacente(b, c).
adyacente(c, b).
adyacente(b, e).
adyacente(e, b).
adyacente(c, d).
adyacente(d, c).
adyacente(d, e).
adyacente(e, d).
adyacente(e, f).
adyacente(f, e).
adyacente(e, g).
adyacente(g, e).

% camino(+Inicio, +Fin, -Camino)
% Encuentra un camino entre dos nodos en el grafo
camino(Inicio, Fin, Camino) :-
    camino(Inicio, Fin, [Inicio], CaminoRev),
    invierte(CaminoRev, Camino).
    
% camino/4 con acumulador
camino(Fin, Fin, C, C).
camino(Inicio, Fin, Visitados, Camino) :-
    adyacente(Inicio, Sig),
    \+ member(Sig, Visitados),
    camino(Sig, Fin, [Sig|Visitados], Camino).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Lógica del acertijo (NO MODIFICAR)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Datos base

% solucion(-Res)
% Encuentra la combinación de persona, prenda, color y descuento que satisface las reglas
nombre(curry).
nombre(kleene).
nombre(russell).

prenda(chamarra).
prenda(pantalon).
prenda(sombrilla).

color(azul).
color(rojo).
color(verde).

descuento(10).
descuento(25).
descuento(50).

% Reglas del acertijo
solucion(R) :-
    R = [
        (curry, PrendaC, ColorC, DescC),
        (kleene, PrendaK, ColorK, DescK),
        (russell, PrendaR, ColorR, DescR)
    ],

    % Todos distintos
    prenda(PrendaC), prenda(PrendaK), prenda(PrendaR),
    all_different([PrendaC, PrendaK, PrendaR]),

    color(ColorC), color(ColorK), color(ColorR),
    all_different([ColorC, ColorK, ColorR]),

    descuento(DescC), descuento(DescK), descuento(DescR),
    all_different([DescC, DescK, DescR]),

    % Regla 1: La chamarra azul no la compró Curry.
    \+ (PrendaC = chamarra, ColorC = azul),

    % Regla 2: Russell tuvo el 25% de descuento
    DescR = 25,

    % Regla 3: El producto rojo tuvo mayor descuento que la sombrilla
    member((_, _, rojo, DescRoja), R),
    member((_, sombrilla, _, DescSom), R),
    number(DescRoja), number(DescSom),
    DescRoja > DescSom,

    % Regla 4: Los pantalones no tuvieron 10% ni los compraron Curry ni Kleene
    \+ member((curry, pantalon, _, _), R),
    \+ member((kleene, pantalon, _, _), R),
    \+ member((_, pantalon, _, 10), R).

% Utilidad para verificar que todos los elementos son distintos
all_different([]).
all_different([X|XS]) :- \+ member(X, XS), all_different(XS).