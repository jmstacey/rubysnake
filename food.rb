class Food
  FOOD_COLOR = 0xFFff6b6b
  GLOW_COLOR = 0xFFff9e9e

  def initialize(grid_size)
    @grid_size = grid_size
    @position = [0, 0]
    @pulse_time = 0
  end

  def position
    @position
  end

  def x
    @position[0]
  end

  def y
    @position[1]
  end

  def pulse_time
    @pulse_time
  end

  def respawn(occupied_cells, grid_size)
    available_cells = []
    grid_size.times do |x|
      grid_size.times do |y|
        available_cells << [x, y] unless occupied_cells.include?([x, y])
      end
    end

    @position = available_cells.sample
  end

  def update(delta_ms)
    @pulse_time += delta_ms
  end
end
