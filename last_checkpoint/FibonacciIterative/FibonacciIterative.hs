-- FibonacciIterative.hs
import System.Environment (getArgs)
import Text.Read (readMaybe)

-- Fibonacci using an iterative (tail-recursive) approach.
fibIter :: Int -> Integer
fibIter n = fibHelper n 0 1
  where
    fibHelper 0 a _ = a
    fibHelper n a b = fibHelper (n - 1) b (a + b)

main :: IO ()
main = do
  args <- getArgs
  let n = case args of
            (x:_) -> maybe defaultN id (readMaybe x)
            []    -> defaultN
  putStrLn $ "Fibonacci iterative result for " ++ show n ++ " is: " ++ show (fibIter n)
  where
    defaultN = 48  -- Default value if no argument is provided
