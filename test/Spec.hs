import Test.Hspec
import LZ.Lz78 (compressLz78, uncompressLz78)
import LZ.LZW (compressLZW, uncompressLZW)

main :: IO ()
main = hspec $ do
  describe "Compression et décompression LZ.Lz78" $ do
    -- Cas de base
    it "gère les chaînes vides" $ do
      let result = uncompressLz78 (compressLz78 "")
      result `shouldBe` ""

    -- Caractères uniques
    it "gère les chaînes avec des caractères uniques" $ do
      let result = uncompressLz78 (compressLz78 "abcdefg")
      result `shouldBe` "abcdefg"

    -- Répétitions de caractères
    it "gère les chaînes avec des caractères répétés" $ do
      let result = uncompressLz78 (compressLz78 "aaabbbccc")
      result `shouldBe` "aaabbbccc"

    -- Alternance de caractères
    it "gère les chaînes avec des caractères en alternance" $ do
      let result = uncompressLz78 (compressLz78 "abababab")
      result `shouldBe` "abababab"

    -- Utilisation d'espaces
    it "gère les chaînes contenant des espaces" $ do
      let result = uncompressLz78 (compressLz78 "hello world")
      result `shouldBe` "hello world"

    -- Caractères spéciaux
    it "gère les chaînes contenant des caractères spéciaux" $ do
      let result = uncompressLz78 (compressLz78 "!@#$%^&*()à")
      result `shouldBe` "!@#$%^&*()à"

    -- Chiffres et caractères mixtes
    it "gère les chaînes mélangeant chiffres et caractères" $ do
      let result = uncompressLz78 (compressLz78 "abc123xyz")
      result `shouldBe` "abc123xyz"

    -- Caractères non latins
    it "gère les chaînes avec des caractères non latins" $ do
      let result = uncompressLz78 (compressLz78 "こんにちは世界é")
      result `shouldBe` "こんにちは世界é"

    -- Longue chaîne avec divers caractères
    it "gère les longues chaînes avec un mix de types de caractères" $ do
      let result = uncompressLz78 (compressLz78 "Long string with spaces, numbers 12345, and special characters!@#")
      result `shouldBe` "Long string with spaces, numbers 12345, and special characters!@#"
  
  describe "Compression et décompression LZ.LZW" $ do
        -- Cas de base
        it "gère les chaînes vides" $ do
          let result = uncompressLZW (compressLZW "")
          result `shouldBe` Just ""
    
        -- Caractères uniques
        it "gère les chaînes avec des caractères uniques" $ do
          let result = uncompressLZW (compressLZW "abcdefg")
          result `shouldBe` Just "abcdefg"
    
        -- Répétitions de caractères
        it "gère les chaînes avec des caractères répétés" $ do
          let result = uncompressLZW (compressLZW "aaabbbccc")
          result `shouldBe` Just "aaabbbccc"
    
        -- Alternance de caractères
        it "gère les chaînes avec des caractères en alternance" $ do
          let result = uncompressLZW (compressLZW "abababab")
          result `shouldBe` Just "abababab"
    
        -- Utilisation d'espaces
        it "gère les chaînes contenant des espaces" $ do
          let result = uncompressLZW (compressLZW "hello world")
          result `shouldBe` Just "hello world"
    
        -- Caractères spéciaux
        it "gère les chaînes contenant des caractères spéciaux" $ do
          let result = uncompressLZW (compressLZW "!@#$%^&*()à")
          result `shouldBe` Just "!@#$%^&*()à"
    
        -- Chiffres et caractères mixtes
        it "gère les chaînes mélangeant chiffres et caractères" $ do
          let result = uncompressLZW (compressLZW "abc123xyz")
          result `shouldBe` Just "abc123xyz"
    
        -- Longue chaîne avec divers caractères
        it "gère les longues chaînes avec un mix de types de caractères" $ do
          let result = uncompressLZW (compressLZW "Long string with spaces, numbers 12345, and special characters!@#")
          result `shouldBe` Just "Long string with spaces, numbers 12345, and special characters!@#"