# MonProjet - LZ Compression Algorithms

This project is a Haskell implementation of the Lempel-Ziv (LZ) family of lossless data compression algorithms. Specifically, it implements **LZ78** and **LZW** (Lempel-Ziv-Welch).

## Features

- **LZ78**: Dictionary-based compression and decompression.
- **LZW**: Dictionary-based compression and decompression using the ASCII character set as a base.
- **Unit Tests**: Comprehensive test suite using `hspec` to ensure correctness for various edge cases (empty strings, special characters, repetitions, etc.).

## Project Structure

- `app/Main.hs`: Entry point for the executable. Demonstrates usage of the algorithms.
- `src/LZ/`: Contains the core logic.
  - `Lz78.hs`: Implementation of LZ78.
  - `LZW.hs`: Implementation of LZW.
  - `Dictionaries.hs`: Helper module for dictionary management.
- `test/Spec.hs`: Test suite.

## Getting Started

### Prerequisites

- [Haskell Stack](https://docs.haskellstack.org/en/stable/README/)

### Building the Project

To build the project, run:

```bash
stack build
```

### Running the Application

To run the main executable (which currently demonstrates LZW compression):

```bash
stack run
```

### Running Tests

To run the test suite:

```bash
stack test
```

## Usage Example

The `Main.hs` file demonstrates how to use the library. Here is a snippet of how LZW is used:

```haskell
import LZ.LZW (compressLZW, uncompressLZW)

main :: IO ()
main = do
  let originalText = "My name is unknown but my legacy is preserved."
  let compressed = compressLZW originalText
  let decompressed = uncompressLZW compressed

  putStrLn "Original Text:"
  print originalText

  putStrLn "Compressed (Codes):"
  print compressed

  putStrLn "Decompressed:"
  print decompressed
```

## License

This project is licensed under the BSD-3-Clause License - see the [LICENSE](LICENSE) file for details.
