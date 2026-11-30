# 2-3-4 Tree (Haskell)

## Overview

This project contains a 2-3-4 tree implementation written in Haskell. A 2-3-4 tree is a self-balancing search tree where each node can hold one, two or three values. The values in each node are kept in order, and the child trees are arranged according to those values.

The implementation builds on ideas from the `BinTree` data structure and the earlier Haskell lab exercises. It includes insertion, searching and a text-based display of the tree.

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

The automated tests are in the separate file `Tree234test.hs`. Run this command from your normal terminal, in the folder containing the files:

```bash
runghc Tree234test.hs
```

Do not type `runghc Tree234test.hs` at the `ghci>` prompt. If you are already in GHCi, leave it first by entering `:q`, then run the command in the terminal.

The test file contains 19 checks covering:

1. An empty tree and searching in an empty tree
2. Inserting the first value
3. Ignoring duplicate values
4. Inserting values in ascending order
5. Inserting values in descending order
6. Inserting mixed values and duplicates
7. Inserting positive and negative values
8. Splitting the root after inserting four values
9. Keeping a large tree balanced
10. Keeping all values in a large tree
11. Finding all inserted values
12. Returning `False` for values that are not in the tree
13. Producing display output
14. Keeping display lines the same width
15. Creating spaces with `spaces`
16. Centre-aligning text with `centre`
17. Joining lines with `sideBySide`
18. Placing a node above its children with `above`
19. Checking the tree structure and ordering after each insertion

During development, the test file ran successfully and printed 19 `PASS` results, followed by `finished running all tests`.

### Manually checking node splitting

The following example can be run in GHCi after loading the main file. It inserts values in order so that splits happen at more than one level:

```haskell
let cascade = foldl (flip insert) (Empty :: Tree Int) [10,20,30,40,50,60,70,80,90,100]
display cascade
all (\x -> search cascade x) [10,20,30,40,50,60,70,80,90,100]
search cascade 55
```

The displayed tree should have `40` as its root, with `20` on the left and `60 80` on the right. The search for all inserted values should return `True`, and searching for `55` should return `False`.

Individual node types can also be displayed directly:

```haskell
display (Empty :: Tree Int)
display (TwoTree 10 Empty Empty)
display (ThreeTree 10 20 Empty Empty Empty)
display (FourTree 10 20 30 Empty Empty Empty Empty)
```

These examples check the display of an empty tree, a 2-node, a 3-node and a 4-node.

## Files

- `tree_2_3_4.hs` – main 2-3-4 tree implementation
- `Tree234test.hs` – test code used to check the implementation
- `README.md` – project description and instructions

## Requirements

- GHC (Glasgow Haskell Compiler)
- `runghc` for running the test file
- GHCi for trying the functions interactively
