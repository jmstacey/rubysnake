class Food
  FOOD_COLOR = 0xFFff6b6b

  def initialize(grid_size)
    @grid_size = grid_size
    @position = [0, 0]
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

  def respawn(occupied_cells)
    available_cells = []
    @grid_size.times do |x|
      @grid_size.times do |y|
        available_cells << [x, y] unless occupied_cells.include?([x, y])
      end
    end

    @position = available_cells.sample
  end
end
