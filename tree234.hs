-- 2-3-4 tree
-- name: Ilie Gabuja
-- student number: 27231


data Tree t = Empty | TwoTree t (Tree t) (Tree t) | ThreeTree t t (Tree t) (Tree t) (Tree t)
            | FourTree t t t (Tree t) (Tree t) (Tree t) (Tree t)
            deriving (Show)

-------- insertion block

-- keeps track of what happened when adding a value
data InsResult t = NoSplit (Tree t) | Split t (Tree t) (Tree t)

-- check if the value is already there before adding it
-- if the root splits then make a new root
insert :: Ord t => t -> Tree t -> Tree t
insert x tree = if search tree x then tree else case insertHelper x tree of
                    NoSplit newTree -> newTree
                    Split updatedValue leftTree rightTree -> TwoTree updatedValue leftTree rightTree

-- splits a full node and moves one value up to the parent
splitNode :: t -> t -> t -> t -> Tree t -> Tree t -> Tree t -> Tree t -> Tree t -> InsResult t
splitNode value1 value2 value3 value4 child1 child2 child3 child4 child5 =
    Split value2 (TwoTree value1 child1 child2) (ThreeTree value3 value4 child3 child4 child5)

-- find where the new value belongs
insertHelper :: Ord t => t -> Tree t -> InsResult t
insertHelper x Empty = Split x Empty Empty

-- a 2 node has two children
-- if one splits it becomes a 3 node
insertHelper x (TwoTree a leftChild rightChild) =
    if x <= a then case insertHelper x leftChild of
                       NoSplit newChild -> NoSplit (TwoTree a newChild rightChild)
                       Split updatedValue leftTree rightTree -> NoSplit (ThreeTree updatedValue a leftTree rightTree rightChild)
    else case insertHelper x rightChild of
                       NoSplit newChild -> NoSplit (TwoTree a leftChild newChild)
                       Split updatedValue leftTree rightTree -> NoSplit (ThreeTree a updatedValue leftChild leftTree rightTree)

-- a 3 node has three children so check which one to follow
-- when a child splits this becomes a 4 node
insertHelper x (ThreeTree a b leftChild middleChild rightChild) =
    if x <= a then case insertHelper x leftChild of
                       NoSplit newChild -> NoSplit (ThreeTree a b newChild middleChild rightChild)
                       Split updatedValue leftTree rightTree -> NoSplit (FourTree updatedValue a b leftTree rightTree middleChild rightChild)
    else if x <= b then case insertHelper x middleChild of
                       NoSplit newChild -> NoSplit (ThreeTree a b leftChild newChild rightChild)
                       Split updatedValue leftTree rightTree -> NoSplit (FourTree a updatedValue b leftChild leftTree rightTree rightChild)
    else case insertHelper x rightChild of
                       NoSplit newChild -> NoSplit (ThreeTree a b leftChild middleChild newChild)
                       Split updatedValue leftTree rightTree -> NoSplit (FourTree a b updatedValue leftChild middleChild leftTree rightTree)

-- a 4 node is already full so it needs to split if a child splits
insertHelper x (FourTree a b c leftChild middleLeftChild middleRightChild rightChild) =
    if x <= a then case insertHelper x leftChild of
                       NoSplit newChild -> NoSplit (FourTree a b c newChild middleLeftChild middleRightChild rightChild)
                       Split updatedValue leftTree rightTree -> splitNode updatedValue a b c leftTree rightTree middleLeftChild middleRightChild rightChild
    else if x <= b then case insertHelper x middleLeftChild of
                       NoSplit newChild -> NoSplit (FourTree a b c leftChild newChild middleRightChild rightChild)
                       Split updatedValue leftTree rightTree -> splitNode a updatedValue b c leftChild leftTree rightTree middleRightChild rightChild
    else if x <= c then case insertHelper x middleRightChild of
                       NoSplit newChild -> NoSplit (FourTree a b c leftChild middleLeftChild newChild rightChild)
                       Split updatedValue leftTree rightTree -> splitNode a b updatedValue c leftChild middleLeftChild leftTree rightTree rightChild
    else case insertHelper x rightChild of
                       NoSplit newChild -> NoSplit (FourTree a b c leftChild middleLeftChild middleRightChild newChild)
                       Split updatedValue leftTree rightTree -> splitNode a b c updatedValue leftChild middleLeftChild middleRightChild leftTree rightTree

-------- searching block

-- compare the value and follow the child where it should be
-- returns false if it reaches an empty tree

search :: Ord t => Tree t -> t -> Bool
search Empty _ = False
search (TwoTree a leftChild rightChild) x =
    if x < a then search leftChild x else if x == a then True else search rightChild x
search (ThreeTree a b leftChild middleChild rightChild) x =
    if x < a then search leftChild x else if x == a then True
    else if x < b then search middleChild x else if x == b then True else search rightChild x
search (FourTree a b c leftChild middleLeftChild middleRightChild rightChild) x =
    if x < a then search leftChild x else if x == a then True
    else if x < b then search middleLeftChild x else if x == b then True
    else if x < c then search middleRightChild x else if x == c then True else search rightChild x

-------- display block

spaces :: Int -> String
spaces n = if n <= 0 then "" else ' ' : spaces (n - 1)

-- adds spaces around the text to keep it in the middle
centre :: Int -> String -> String
centre width line = let extra = width - length line
                    in spaces (extra `div` 2) ++ line ++ spaces (extra - extra `div` 2)

-- puts two parts of the tree beside each other
sideBySide :: [String] -> [String] -> [String]

sideBySide [] [] = []

sideBySide (x:xs) [] =
    (x ++ "  ") : sideBySide xs []

sideBySide [] (y:ys) =
    ("  " ++ y) : sideBySide [] ys

sideBySide (x:xs) (y:ys) =
    (x ++ "  " ++ y) : sideBySide xs ys

-- puts the node above its children

above :: String -> [String] -> [String]
above title [] = [title]
above title (firstKid:otherKids) =
    let w = max (length title) (length firstKid)
    in centre w title : map (centre w) (firstKid:otherKids)

-- turns the tree into text before printing it
draw :: Show t => Tree t -> [String]
draw Empty = []
draw (TwoTree a leftChild rightChild) =
    above ("[" ++ show a ++ "]") (sideBySide (draw leftChild) (draw rightChild))
draw (ThreeTree a b leftChild middleChild rightChild) =
    above ("[" ++ show a ++ " " ++ show b ++ "]")
          (sideBySide (draw leftChild) (sideBySide (draw middleChild) (draw rightChild)))
draw (FourTree a b c leftChild middleLeftChild middleRightChild rightChild) =
    above ("[" ++ show a ++ " " ++ show b ++ " " ++ show c ++ "]")
          (sideBySide (draw leftChild) (sideBySide (draw middleLeftChild) (sideBySide (draw middleRightChild) (draw rightChild))))

-- prints the tree one line at a time
display :: Show t => Tree t -> IO ()
display Empty = putStrLn "Empty tree"
display tree = mapM_ putStrLn (draw tree)