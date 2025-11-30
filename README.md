This is an implementation of Conway's Game of Life built in Sinatra.  

The system simulates given a randomized start point, how an ecosystem evolves based on a set of rules. These rules are:
• Any live cell with < 2 live neighbours → dies (underpopulation).
• Any live cell with 2 or 3 live neighbours → stays alive.
• Any live cell with > 3 live neighbours → dies (overpopulation).
• Any dead cell with exactly 3 live neighbours → becomes alive (reproduction).

It's been built within a Toroidal board both in 2d and 3d. The 3d version is an endless donut where all the cells are connected. 

The 2d version is the default index. The 3d version can be found under /3d
