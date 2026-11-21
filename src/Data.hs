module Data (
    Vertice, Arista, Grafo, mapa, colores
) where

-- Definición de tipos
type Vertice = Int
type Arista = (Vertice, Vertice)
type Grafo = ([Vertice], [Arista])

--- Funcion mapa
mapa :: Grafo
mapa = (                                -- 7 municipios isla de Lanzarote
            [1, 2, 3, 4, 5, 6, 7],      -- Listado de municipios: Arrecife, San Bartolomé, Tías, Yaiza, Tinajo, Teguise, Haría
            [                           -- Listado de municipios adyacentes - aristas
                (1, 2), (1, 6),         -- (Arrecife, San Bartolomé), (Arrecife, Teguise)
                (2, 3), (2, 6), (2, 5), -- (San Bartolomé, Tías), (San Bartolomé, Teguise), (San Bartolomé, Tinajo)
                (3, 4), (3, 5),         -- (Tías, Yaiza), (Tías, Tinajo)
                (4, 5),                 -- (Yaiza, Tinajo)
                (5, 6),                 -- (Tinajo, Teguise)
                (6, 7)                  -- (Teguise, Haría)
            ]
        )

--- Funcion colores
colores :: Int -> [Int]
colores k = [1..k]