module Main (main) where
import LZ.LZW (compressLZW, uncompressLZW)
--import LZ.Lz78(compressLz78, uncompressLz78)

main :: IO ()
main = do
  let originalText = "My name is unknown but my legacy is preserved."
  let compressed = compressLZW originalText
  let decompressed = uncompressLZW compressed

  putStrLn "Texte original:"
  print originalText

  putStrLn "Après compression:"
  print compressed

  putStrLn "Après decompression:"
  print decompressed

