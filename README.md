# 2-3-4 Tree (Haskell)

## Overview

This project contains a 2-3-4 tree implementation written in Haskell. A 2-3-4 tree is a self-balancing search tree where each node can hold one, two or three values. The values in each node are kept in order, and the child trees are arranged according to those values.

The implementation was developed from the ideas used in the `BinTree` data structure and the earlier Haskell lab exercises. It includes insertion, searching and a text-based display of the tree.

## Node structure

The `Tree` data type has four possible cases:

| Constructor | Values in the node | Child trees |
| --- | ---: | ---: |
| `Empty` | 0 | 0 |
| `TwoTree` | 1 | 2 |
| `ThreeTree` | 2 | 3 |
| `FourTree` | 3 | 4 |

For each node, the values and child trees follow the search-tree ordering rules. For example, in a `ThreeTree`, values in the left child are less than or equal to the first value, values in the middle child are between the two values, and values in the right child are greater than the second value.

## Functions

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

The separate test file is `Tree234test.hs`. Run the tests from the project directory with:

```bash
runghc Tree234test.hs
```

The tests cover empty trees, insertion, duplicate values, ascending and descending insertion orders, positive and negative values, searching, node splitting, larger inputs and the display helpers. The test run completed with 19 passing tests during development.

Manual display checks were also carried out for empty trees, 2-nodes, 3-nodes, 4-nodes and larger trees. In particular, inserting values in ascending and descending order was used to check how the tree grows and splits.

## Files

- `tree_2_3_4.hs` – main 2-3-4 tree implementation
- `Tree234test.hs` – test code used to check the implementation
- `README.md` – project description and instructions

## Requirements

- GHC (Glasgow Haskell Compiler)
- `runghc` for running the test file
- GHCi for trying the functions interactively
