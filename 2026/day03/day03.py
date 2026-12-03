"""
Soz peeps, in Python this time, it's too late to think.  As you can see...
"""

import itertools


def count_squares(lines1):
    lines2 = [[c for c in ll.strip()] for ll in lines1]
    print(lines2)
    lines3 = [
        (i, j)
    for i, line in enumerate(lines2)
    for j, c in enumerate(line)
    if c == '#'
    ]
    print(lines3)
    trees = lines3
    fourtreeses = list(itertools.combinations(trees, 2))
    squares = set()
    for i, (tree1, tree2) in enumerate(fourtreeses):
        #print(i, len(fourtreeses), tree1, tree2, len(count))
        if tree1[0] != tree2[0]:
            continue
        dx = abs(tree1[1] - tree2[1])
        if dx == 0:
            continue
        for tree3 in trees:
            if tree1[1] != tree3[1]:
                continue
            if abs(tree1[0] - tree3[0]) != dx:
                continue
            if tree1 == tree3 or tree2 == tree3:
                continue
            for tree4 in trees:
                if tree1 == tree4 or tree2 == tree4 or tree3 == tree4:
                    continue
                if tree2[1] == tree4[1] and tree3[0] == tree4[0]:
                    if abs(tree2[0] - tree4[0]) == dx:
                        if abs(tree3[1] - tree4[1]) == dx:
                            print("yes", tree1, tree2, tree3, tree4)
                            squares.add(tuple(sorted((tree1, tree2, tree3, tree4))))

    print(squares)
    return len(squares)

lines2 = """
#...#
.....
..#.#
.....
#.#.#
""".strip().split()
print(count_squares(lines2))

lines3 = """
#..#
.##.
.##.
#..#
""".strip().split()
print(count_squares(lines3))

lines4 = """
#.#.#
.....
#.#.#
.....
#.#.#
""".strip().split()
print(count_squares(lines4))

lines1 = open("input").readlines()
print(count_squares(lines1))
