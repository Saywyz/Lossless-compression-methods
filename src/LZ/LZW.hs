module LZ.LZW (compressLZW, uncompressLZW) where

import LZ.Dictionaries (ascii)
import Data.List (findIndex)
import Data.Maybe (isJust, fromJust, fromMaybe)

-- La fonction principale de compression
compressLZW :: String -> [Int]
compressLZW input = compress' input ascii "" 256 where
  compress' :: String -> [String] -> String -> Int -> [Int]
  -- Cas de base ajusté pour gérer le buffer restant
  compress' [] dict buffer nextCode
    = case findIndex (== buffer) dict of
        Just idx -> [idx]  -- Ajoute le code du buffer restant
        Nothing -> []  -- Cela ne devrait normalement pas arriver, car le buffer devrait toujours être dans le dictionnaire
  compress' (x:xs) dict buffer nextCode
    | isJust idxWithBufferPlusX = compress' xs dict (buffer ++ [x]) nextCode
    | otherwise = case findIndex (== buffer) dict of
        Just idx -> idx : (if not (null xs) then compress' xs (dict ++ [buffer ++ [x]]) [x] (nextCode + 1) else [fromJust $ findIndex (== [x]) dict])
        Nothing -> error "Buffer not found in dictionary, which should not happen."
    where
      idxWithBufferPlusX = findIndex (== buffer ++ [x]) dict

-- Fonction de décompression
uncompressLZW :: [Int] -> Maybe String
uncompressLZW codes = uncompress' codes ascii "" where
  uncompress' :: [Int] -> [String] -> String -> Maybe String
  uncompress' [] _ _ = Just ""
  uncompress' (code:rest) dict lastStr
    | code < length dict = -- Code valide dans le dictionnaire
        let newStr = dict !! code
            -- Préparation du nouveau dictionnaire. Si `lastStr` n'est pas vide, ajoute la nouvelle chaîne.
            newDict = if null lastStr then dict else dict ++ [lastStr ++ [head newStr]]
        in (newStr ++) <$> uncompress' rest newDict newStr
    | code == length dict && not (null lastStr) = -- Cas spécial : le code pointe juste après la fin du dictionnaire
        let newStr = lastStr ++ [head lastStr] -- On répète le premier caractère de `lastStr`
            newDict = dict ++ [newStr] -- Ajoute la nouvelle chaîne au dictionnaire
        in (newStr ++) <$> uncompress' rest newDict newStr
    | otherwise = Nothing -- Code invalide
