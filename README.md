This is an implementation of Conway's Game of Life built in Sinatra.  

The rules for the game are:
• Any live cell with < 2 live neighbours → dies (underpopulation).
• Any live cell with 2 or 3 live neighbours → stays alive.
• Any live cell with > 3 live neighbours → dies (overpopulation).
• Any dead cell with exactly 3 live neighbours → becomes alive (reproduction).

It's been built within a Toroidal board.
