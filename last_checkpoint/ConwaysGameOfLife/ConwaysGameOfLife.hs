-- ConwaysGameOfLife.hs
-- Compute the next generation of a board.
nextGeneration :: [[Bool]] -> [[Bool]]
nextGeneration board = [ [ cellNext x y | x <- [0 .. cols - 1] ]
                       | y <- [0 .. rows - 1] ]
  where
    rows = length board
    cols = if null board then 0 else length (head board)
    liveNeighbors x y = sum [ if isAlive i j then 1 else 0
                            | i <- [x - 1 .. x + 1]
                            , j <- [y - 1 .. y + 1]
                            , (i, j) /= (x, y) ]
    isAlive i j = i >= 0 && i < cols && j >= 0 && j < rows && (board !! j !! i)
    cellNext x y =
      let ln = liveNeighbors x y
          alive = board !! y !! x
      in case alive of
           True  -> ln == 2 || ln == 3
           False -> ln == 3

-- Helper function to print the board.
printBoard :: [[Bool]] -> IO ()
printBoard board = mapM_ putStrLn [ concat [ if cell then "O " else ". " | cell <- row ] | row <- board ]

-- Generate a board of given dimensions using a deterministic pattern.
-- In this example, a cell is alive if (x+y) mod 3 equals 0.
generateBoard :: Int -> Int -> [[Bool]]
generateBoard rows cols =
  [ [ ((x + y) `mod` 3 == 0) | x <- [0 .. cols - 1] ] | y <- [0 .. rows - 1] ]

main :: IO ()
main = do
  let rows = 100000
      cols = 100000
      generations = 50000
      initialBoard = generateBoard rows cols
  putStrLn $ "Initial board (" ++ show rows ++ "x" ++ show cols ++ "):"
  -- (Optional: Uncomment the next line to print the board, but for a 200×200 board this is a lot!)
  -- printBoard initialBoard
  putStrLn $ "\nSimulating " ++ show generations ++ " generations..."
  let finalBoard = iterate nextGeneration initialBoard !! generations
  putStrLn "Simulation complete."
  -- (Optional: Uncomment the next line to print the final board.)
  -- printBoard finalBoard