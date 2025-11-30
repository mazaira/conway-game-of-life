require 'byebug'
require_relative 'neighbors'
class LifeEngine
  attr_reader :generation_number

  def initialize(initial_config = '')
    @steps = 0
    rows = initial_config.split("\n")
    randomise! if initial_config.empty?          # start with a random board
    load_from_string(initial_config) unless initial_config.empty?
  end

  def generation_number
    @steps
  end

  def step(n = 1)
    n.times { execute }
  end

  def export
    @board.map { |row| row.map { |alive| alive ? '*' : '.' }.join }.join("\n")
  end

  def randomise!(prob_alive = 0.3, rows = 30, cols = 50)
    @board = Array.new(rows) do
      Array.new(cols) { rand < prob_alive }
    end
    @steps = 0
    self
  end

  def as_string   = export

  def to_json(*)
    {
      board:       export,
      generation:  @steps
    }.to_json
  end

  private

  def execute
    rows = @board.size
    cols = @board.first.size
    new_board = Array.new(rows) { Array.new(cols, false) }
    rows.times do |r|
      cols.times do |c|
        alive_neighbors = ::Neighbors.alive_for(@board, r, c)
        if @board[r][c]
          new_board[r][c] = (alive_neighbors == 2 || alive_neighbors == 3)
        else
          new_board[r][c] = (alive_neighbors == 3)
        end
      end
    end

    @board = new_board
    @steps += 1
  end

  def load_from_string(str)
    rows = str.split("\n")
    @board = rows.map { |line| line.chars.map { |ch| ch == '*' } }
  end
end
