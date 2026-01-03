module LZ.Dictionaries(empty, ascii, zeroAsChar) where

import Data.Char (chr)
import Data.List (singleton)

-- A dictionary is merely an indexed sequence of strings
type Dictionary = [String]

-- | The empty dictionary (LZ78)
empty :: Dictionary
empty = [""]

-- | The ASCII dictionary (LZW)
ascii :: Dictionary
ascii = map (singleton . chr) [0..255]

-- | The zero-valued character
zeroAsChar :: Char
zeroAsChar = chr 0
