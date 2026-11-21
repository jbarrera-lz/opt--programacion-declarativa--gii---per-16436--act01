module Paint (
    setColour, paint, goodAllocation
) where

import Data (Vertice, Arista, Grafo, colores)

-- Función setColour
setColour :: [Vertice] -> [Int] -> [[(Vertice, Int)]]
setColour [] _ = [[]] -- Condición para parar la recursividad
setColour (first : tail) colours = 
    [ 
        (first, colour):colouredCounties | 
        colour <- colours, 
        colouredCounties <- setColour tail colours 
    ]

-- Función paint
paint :: Grafo -> Int -> [[(Vertice, Int)]]
paint (vertices, aristas) k = 
    filter (\allocations -> goodAllocation allocations aristas)
            (setColour vertices (colores k)) -- generando todas las combinaciones posibles

-- Función goodAllocation
goodAllocation :: [(Vertice, Int)] -> [Arista] -> Bool
goodAllocation _ [] = True
goodAllocation allocations ((first, second):remaining) =
    getCurrentColour first allocations /= getCurrentColour second allocations
    && goodAllocation allocations remaining

-- Función getCurrentColour
getCurrentColour :: Vertice -> [(Vertice, Int)] -> Int
getCurrentColour _ [] = error "Vertice not found"
getCurrentColour vertex ((v, colour):remaining)
    | vertex == v = colour
    | otherwise   = getCurrentColour vertex remaining