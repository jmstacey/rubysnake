require 'gosu'

class Board
  GRID_SIZE = 20
  CELL_SIZE = 20
  BOARD_COLOR = 0xFF16213e
  GRID_COLOR = 0xFF0f3460

  def initialize(window)
    @window = window
  end

  def draw
    draw_background
    draw_grid
  end

  def draw_cell(x, y, color)
    # x and y are grid coordinates (0 to GRID_SIZE-1)
    # Convert to pixel coordinates
    pixel_x = x * CELL_SIZE
    pixel_y = y * CELL_SIZE

    @window.draw_quad(
      pixel_x, pixel_y, color,
      pixel_x + CELL_SIZE, pixel_y, color,
      pixel_x + CELL_SIZE, pixel_y + CELL_SIZE, color,
      pixel_x, pixel_y + CELL_SIZE, color
    )
  end

  private

  def draw_background
    @window.draw_quad(
      0, 0, BOARD_COLOR,
      GRID_SIZE * CELL_SIZE, 0, BOARD_COLOR,
      GRID_SIZE * CELL_SIZE, GRID_SIZE * CELL_SIZE, BOARD_COLOR,
      0, GRID_SIZE * CELL_SIZE, BOARD_COLOR
    )
  end

  def draw_grid
    # Draw vertical grid lines
    (GRID_SIZE + 1).times do |i|
      x = i * CELL_SIZE
      @window.draw_line(
        x, 0, GRID_COLOR,
        x, GRID_SIZE * CELL_SIZE, GRID_COLOR
      )
    end

    # Draw horizontal grid lines
    (GRID_SIZE + 1).times do |i|
      y = i * CELL_SIZE
      @window.draw_line(
        0, y, GRID_COLOR,
        GRID_SIZE * CELL_SIZE, y, GRID_COLOR
      )
    end
  end
end
