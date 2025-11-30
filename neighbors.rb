class Neighbors
  def self.alive_for(grid, row, col, wrap: false)
    rows = grid.size
    cols = grid.first.size
    count = 0

    (-1..1).each do |dr|
      (-1..1).each do |dc|
        next if dr.zero? && dc.zero?

        r = wrap ? (row + dr) % rows : row + dr
        c = wrap ? (col + dc) % cols : col + dc

        next unless r.between?(0, rows - 1) && c.between?(0, cols - 1)

        count += 1 if grid[r][c]
      end
    end

    count
  end
end
