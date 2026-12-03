"""
Soz peeps, in Python this time, it's too late to think.  As you can see...

Oh nooooooo.
"""

import itertools


def count_squares(lines1):
    forest = [[c for c in ll.strip()] for ll in lines1]
    maxx = len(forest)
    maxy = len(forest[0])
    trees = [
        (i, j)
        for i, line in enumerate(forest)
        for j, c in enumerate(line)
        if c == '#'
    ]
    print(trees)
    fourtreeses = list(itertools.combinations(trees, 2))
    squares = set()
    for i, (tree1, tree2) in enumerate(fourtreeses):
        assert tree1[0] < maxx
        assert tree1[1] < maxy
        dx = tree2[0] - tree1[0]
        dy = tree2[1] - tree1[1]
        print(tree1, tree2, dx, dy)
        if 0 <= tree1[0] - dy < maxx:
            if 0 <= tree1[1] + dx < maxy:
                if 0 <= tree2[0] - dy < maxx:
                    if 0 <= tree2[1] + dx < maxy:
                        if forest[tree1[0] - dy][tree1[1] + dx] == "#":
                            if forest[tree2[0] - dy][tree2[1] + dx] == "#":
                                squares.add(
                                    tuple(sorted((
                                        tree1,
                                        tree2,
                                        (tree1[0] - dy, tree1[1] + dx),
                                        (tree2[0] - dy, tree2[1] + dx),
                                    ))))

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

lines5 = """
#.###
.##.#
##.##
.#.#.
.##.#
""".strip().split()
print(count_squares(lines5))

lines6 = """
#######
#######
#######
#######
#######
#######
#######
""".strip().split()
print(count_squares(lines6))

lines6 = """
###
###
###
""".strip().split()
print(count_squares(lines6))


lines6 = """
##
##
""".strip().split()
print(count_squares(lines6))

lines1 = open("input").readlines()
print(count_squares(lines1))
