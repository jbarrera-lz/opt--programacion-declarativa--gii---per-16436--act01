import Logger (_info)
import Data (mapa, colores)
import Paint (paint)

main :: IO ()
main = do
    _info("Mostrando colores -- " ++ show (colores 3))
    _info("Mostrando mapa -- " ++ show (mapa))
    _info("------------ " ++ "SOLUCION" ++ " ---------------------")
    let sol3 = paint mapa 3
    mapM_ print sol3
    _info("------------" ++ "----------" ++ "---------------------")