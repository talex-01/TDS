-- Dijkstra.hs
import qualified Data.Map as Map
import qualified Data.Set as Set
import System.Environment (getArgs)

-- Graph represented as a Map from vertex to list of (neighbor, weight) pairs.
type Graph v w = Map.Map v [(v, w)]

dijkstra :: (Ord v, Ord w, Num w) => Graph v w -> v -> Map.Map v w
dijkstra graph start = dijkstraHelper (Set.singleton (0, start)) Map.empty
  where
    dijkstraHelper queue distances
      | Set.null queue = distances
      | Map.member u distances = dijkstraHelper queue' distances
      | otherwise = dijkstraHelper newQueue newDistances
      where
        ((d, u), queue') = Set.deleteFindMin queue
        newDistances = Map.insert u d distances
        neighbors = Map.findWithDefault [] u graph
        updateQueue q (v, w) = if Map.member v newDistances then q
                               else Set.insert (d + w, v) q
        newQueue = foldl updateQueue queue' neighbors

main :: IO ()
main = do
  let n = 3500
      -- Create a complete graph on n vertices.
      -- For each vertex i, it connects to every other vertex j with weight computed as ((i * j) mod 20) + 1.
      graph = Map.fromList [ (i, [ (j, (i * j `mod` 20) + 1) | j <- [1..n], j /= i ]) | i <- [1..n] ]
      startVertex = 1
      distances = dijkstra graph startVertex
  putStrLn $ "Shortest distances from vertex " ++ show startVertex ++ ":"
  print distances
