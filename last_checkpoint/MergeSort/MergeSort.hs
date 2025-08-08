import System.Environment (getArgs)
import Text.Read (readMaybe)
import Data.Maybe (mapMaybe)

-- Merge two sorted lists.
merge :: Ord a => [a] -> [a] -> [a]
merge xs [] = xs
merge [] ys = ys
merge (x:xs) (y:ys)
  | x <= y    = x : merge xs (y:ys)
  | otherwise = y : merge (x:xs) ys

-- Merge sort.
mergeSort :: Ord a => [a] -> [a]
mergeSort []  = []
mergeSort [x] = [x]
mergeSort xs  = merge (mergeSort left) (mergeSort right)
  where
    (left, right) = splitAt (length xs `div` 2) xs

main :: IO ()
main = do
  args <- getArgs
  let size = 30000  -- Adjust this size to increase computational demand.
      numbers = if null args
                  then reverse [1..size]  -- Reverse order as an example worst-case input.
                  else mapMaybe readMaybe args
  putStrLn $ "Sorting a list of " ++ show (length numbers) ++ " numbers using merge sort..."
  let sorted = mergeSort numbers
  putStrLn "Sorting complete."
  -- Print the first 10 sorted numbers for verification.
  print (take 10 sorted)
