# frozen_string_literal: true

require 'gosu'

# Renders the game board with grid and manages cell size calculations
class Board
  GRID_SIZE = 20
  BOARD_COLOR = 0xFF16213e
  GRID_COLOR = 0xFF0f3460

  def initialize(window)
    @window = window
  end

  def cell_size
    # Calculate cell size to fit the grid in the window while maintaining square cells
    # Use the smaller dimension to ensure the grid fits
    [@window.width, @window.height].min / GRID_SIZE
  end

  def grid_pixel_width
    GRID_SIZE * cell_size
  end

  def grid_pixel_height
    GRID_SIZE * cell_size
  end

  def offset_x
    # Center the grid horizontally
    (@window.width - grid_pixel_width) / 2
  end

  def offset_y
    # Center the grid vertically
    (@window.height - grid_pixel_height) / 2
  end

  def draw
    draw_background
    draw_grid
  end

  def draw_cell(cell_x, cell_y, color)
    # cell_x and cell_y are grid coordinates (0 to GRID_SIZE-1)
    # Convert to pixel coordinates using dynamic cell size
    pixel_x = offset_x + cell_x * cell_size
    pixel_y = offset_y + cell_y * cell_size
    size = cell_size

    @window.draw_quad(
      pixel_x, pixel_y, color,
      pixel_x + size, pixel_y, color,
      pixel_x + size, pixel_y + size, color,
      pixel_x, pixel_y + size, color
    )
  end

  private

  def draw_background
    @window.draw_quad(
      offset_x, offset_y, BOARD_COLOR,
      offset_x + grid_pixel_width, offset_y, BOARD_COLOR,
      offset_x + grid_pixel_width, offset_y + grid_pixel_height, BOARD_COLOR,
      offset_x, offset_y + grid_pixel_height, BOARD_COLOR
    )
  end

  def draw_grid
    # Draw vertical grid lines
    (GRID_SIZE + 1).times do |i|
      x = offset_x + i * cell_size
      @window.draw_line(
        x, offset_y, GRID_COLOR,
        x, offset_y + grid_pixel_height, GRID_COLOR
      )
    end

    # Draw horizontal grid lines
    (GRID_SIZE + 1).times do |i|
      y = offset_y + i * cell_size
      @window.draw_line(
        offset_x, y, GRID_COLOR,
        offset_x + grid_pixel_width, y, GRID_COLOR
      )
    end
  end
end
