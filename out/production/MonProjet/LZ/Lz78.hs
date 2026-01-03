module LZ.Lz78 (compressLz78, uncompressLz78) where

import LZ.Dictionaries (empty, zeroAsChar)
import Data.List (findIndex)
import Data.Maybe (fromMaybe)

-- Compression

-- | Compresse une chaîne de caractères en utilisant l'algorithme LZ78.
compressLz78 :: String -> [(Int, Char)]
compressLz78 input = compressHelper input empty 1

compressHelper :: String -> [String] -> Int -> [(Int, Char)]
compressHelper [] _ _ = []
compressHelper (c:cs) dict index =
    let prefix = findLongestPrefix [c] cs dict in
    addEntryToCompressedResult prefix dict c cs index

-- Trouve le plus long préfixe dans le dictionnaire qui correspond au début de la chaîne.
findLongestPrefix :: String -> String -> [String] -> String
findLongestPrefix currentPrefix [] _ = currentPrefix
findLongestPrefix currentPrefix (c:cs) dict =
    let newPrefix = currentPrefix ++ [c] in
    if newPrefix `elem` dict || any (== init newPrefix) dict
    then findLongestPrefix newPrefix cs dict
    else currentPrefix

-- Ajoute une entrée au résultat de la compression et met à jour le dictionnaire.
addEntryToCompressedResult :: String -> [String] -> Char -> String -> Int -> [(Int, Char)]
addEntryToCompressedResult prefix dict c cs index =
    if prefix == [c]
    then (0, c) : compressHelper cs (dict ++ [prefix]) (index + 1)
    else let foundIndex = getIndexInDict dict prefix
             newDict = dict ++ [prefix]
         in (foundIndex, last prefix) : compressHelper (drop (length prefix - 1) cs) newDict (index + 1)

-- Obtient l'indice dans le dictionnaire pour un préfixe donné.
getIndexInDict :: [String] -> String -> Int
getIndexInDict dict prefix =
    let maybeIndex = findIndex (== init prefix) dict
    in fromMaybe (-1) maybeIndex + 1

-- Décompression

-- | Décompresse une liste de paires (indice, caractère) en utilisant l'algorithme LZ78.
uncompressLz78 :: [(Int, Char)] -> String
uncompressLz78 encoded = decompressHelper encoded empty

decompressHelper :: [(Int, Char)] -> [String] -> String
decompressHelper [] _ = ""
decompressHelper ((index, char):rest) dict =
    let newString = getStringFromDict index char dict
        newDict = dict ++ [newString]
    in newString ++ decompressHelper rest newDict

-- Construit une nouvelle chaîne à partir d'un indice et d'un caractère, en utilisant le dictionnaire.
getStringFromDict :: Int -> Char -> [String] -> String
getStringFromDict index char dict =
    let previous = if index == 0 then "" else dict !! (index - 1)
    in previous ++ [char]
