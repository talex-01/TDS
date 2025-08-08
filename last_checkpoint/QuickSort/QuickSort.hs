import System.Environment (getArgs)
import Text.Read (readMaybe)
import Data.Maybe (mapMaybe)

-- Naïve quicksort implementation.
quickSort :: Ord a => [a] -> [a]
quickSort [] = []
quickSort (x:xs) = quickSort lesser ++ [x] ++ quickSort greater
  where
    lesser  = [ y | y <- xs, y <= x ]
    greater = [ y | y <- xs, y > x ]

main :: IO ()
main = do
  args <- getArgs
  let size = 107000000  -- Adjust this size to increase computational demand.
      -- An already sorted list (worst-case for this quicksort implementation since it picks the first element as pivot).
      numbers = if null args
                  then [1..size]
                  else mapMaybe readMaybe args
  putStrLn $ "Sorting a list of " ++ show (length numbers) ++ " numbers using quick sort..."
  let sorted = quickSort numbers
  putStrLn "Sorting complete."
  -- Print the first 10 sorted numbers for verification.
  print (take 10 sorted)
