module Logger (
    _info
) where

-- Function info
_info :: String -> IO ()
_info msg = putStrLn ("[INFO] " ++ msg)
