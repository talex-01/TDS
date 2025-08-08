-- MatrixMultiplication.hs
import Data.List (transpose)
import System.Environment (getArgs)

-- Naïve matrix multiplication.
matMult :: Num a => [[a]] -> [[a]] -> [[a]]
matMult a b = [ [ sum $ zipWith (*) row col | col <- transpose b ] | row <- a ]

-- Generate an n x n matrix using a simple function.
-- Here, the element at (i, j) is computed as (i*j) mod 100.
generateMatrix :: Int -> [[Int]]
generateMatrix n = [ [ (i * j) `mod` 100 | j <- [1..n] ] | i <- [1..n] ]

main :: IO ()
main = do
  -- Set n to a high value to increase computational demand.
  let n = 3000
  putStrLn $ "Generating two " ++ show n ++ "x" ++ show n ++ " matrices..."
  let matrixA = generateMatrix n
      matrixB = generateMatrix n
  putStrLn "Performing matrix multiplication..."
  let result = matMult matrixA matrixB
  putStrLn "Multiplication complete."
  -- Print a few rows of the result for verification.
  mapM_ print (take 5 result)
