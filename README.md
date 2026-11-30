# 2-3-4 Tree (Haskell)

## Overview

This project contains a 2-3-4 tree implementation written in Haskell. A 2-3-4 tree is a self-balancing search tree where each node can hold one, two or three values. The values in each node are kept in order, and the child trees are arranged according to those values.

The implementation builds on ideas from the `BinTree` data structure and the earlier Haskell lab sessions. It includes insertion, searching and a text-based display of the tree.

## Node structure

The `Tree` data type has four possible cases:

| Constructor | Values in the node | Child trees |
| --- | ---: | ---: |
| `Empty` | 0 | 0 |
| `TwoTree` | 1 | 2 |
| `ThreeTree` | 2 | 3 |
| `FourTree` | 3 | 4 |

For each node, the values and child trees follow the search-tree ordering rules. For example, in a `ThreeTree`, values in the left child are less than or equal to the first value, values in the middle child are greater than the first value and less than or equal to the second value, and values in the right child are greater than the second value.

## Main functions

### Insertion

`insert` adds a value to the tree. It first checks whether the value is already present; duplicate values are ignored. The `insertHelper` function follows the correct child to find where the value belongs and rebuilds the tree as it returns.

When a child splits, the value that needs to move up and the two resulting trees are returned using `InsResult`. A 2-node can become a 3-node, and a 3-node can become a 4-node. If a full 4-node needs to accept another value, it splits and passes a value up to its parent. If the root splits, `insert` creates a new root.

### Searching

`search` checks whether a value is in the tree. It compares the target with the values in the current node and follows the child that can contain it. It returns `True` when the value is found and `False` when it reaches an empty tree.

### Display

`display` prints the tree in a readable, multi-line format. The `draw` function builds the lines of text, while `spaces`, `centre`, `sideBySide` and `above` help position the nodes and their children.

## Running the program

The main implementation is in `tree_2_3_4.hs`.

Open GHCi from the project directory:

```bash
ghci tree_2_3_4.hs
```

You can then create, display and search a tree. For example:

```haskell
let tree = foldl (flip insert) (Empty :: Tree Int) [40,20,60,10,30,50,70,5,15,25,35]
display tree
search tree 30
search tree 99
```

The search examples should return `True` for `30` and `False` for `99`.

## Testing

The functions can be tested directly in GHCi using the main Haskell file. No separate test file is needed for these checks.

### Checking insertion and root splitting

Insert four values in order:

```haskell
let tree = foldl (flip insert) (Empty :: Tree Int) [10,20,30,40]
display tree
```

The root should split, producing a tree with `20` at the top, `10` in the left child and `30 40` in the right child.

### Checking splits at more than one level

Insert a larger set of values:

```haskell
let cascade = foldl (flip insert) (Empty :: Tree Int) [10,20,30,40,50,60,70,80,90,100]
display cascade
```

This checks that splits can be passed up through the tree and that a new root is created when needed. The resulting root should contain `40`, with `20` in the left subtree and `60 80` in the right subtree.

### Checking search results

Using `cascade` from the previous example:

```haskell
all (\x -> search cascade x) [10,20,30,40,50,60,70,80,90,100]
search cascade 55
```

The first command should return `True` because all the inserted values can be found. The second should return `False` because `55` was not inserted.

### Checking the display of each node type

These commands display an empty tree and each of the three node types:

```haskell
display (Empty :: Tree Int)
display (TwoTree 10 Empty Empty)
display (ThreeTree 10 20 Empty Empty Empty)
display (FourTree 10 20 30 Empty Empty Empty Empty)
```

The output should show the values inside each node in the expected format. Larger trees can also be displayed using `display` to check the spacing and layout.

During development, I also tried ascending, descending, mixed, duplicate, positive and negative values, as well as a larger set of 1,000 values. I checked that inserted values could be found, missing values returned `False`, and the displayed tree remained ordered and balanced.

## Files

- `tree_2_3_4.hs` – main 2-3-4 tree implementation
- `README.md` – project description and instructions

## Requirements

- GHC (Glasgow Haskell Compiler)
- GHCi for running the program and trying the functions interactively
