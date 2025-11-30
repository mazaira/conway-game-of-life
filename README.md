## 👾 Conway's Game of Life: A Sinatra Implementation
This project is an implementation of Conway's Game of Life, built using the Sinatra framework.

The system simulates how an ecosystem evolves based on a set of simple, local rules, starting from a randomized initial state.

### 🧬 Rules of Evolution
The simulation adheres to the following four fundamental rules:

* Underpopulation: Any live cell with fewer than two live neighbours dies.
* Survival: Any live cell with two or three live neighbours stays alive for the next generation.
* Overpopulation: Any live cell with more than three live neighbours dies.
* Reproduction: Any dead cell with exactly three live neighbours becomes a live cell.

### 🌐 Toroidal Board Structure
The game is implemented on a Toroidal board (meaning the grid wraps around on all edges), with both 2D and 3D versions available.

**2D Board**\
The 2D version is the default index page of the application.

**3D Toroidal Board**  
The 3D version simulates an endless donut where all cells are connected. It can be accessed via the `/3d` route.

## Installation
There are no external dependencies other than **Sinatra** itself.
```
gem install sinatra
```
To run it just:
```
ruby app.rb
```
