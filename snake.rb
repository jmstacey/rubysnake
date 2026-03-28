class Snake
  SNAKE_COLOR = 0xFF00ff41
  HEAD_COLOR = 0xFF32CD32
  HEAD_BOOST_COLOR = 0xFF00FF66 # Brighter green when boosting

  DIRECTIONS = {
    up: [0, -1],
    down: [0, 1],
    left: [-1, 0],
    right: [1, 0]
  }.freeze

  OPPOSITE = {
    up: :down,
    down: :up,
    left: :right,
    right: :left
  }.freeze

  def initialize(grid_size)
    @grid_size = grid_size
    # Start in the middle of the grid
    start_x = grid_size / 2
    start_y = grid_size / 2
    @segments = [[start_x, start_y], [start_x - 1, start_y], [start_x - 2, start_y]]
    @direction = :right
    @next_direction = :right
    @grow_pending = false
  end

  def head
    @segments.first
  end

  def segments
    @segments
  end

  def direction
    @direction
  end

  def grow
    @grow_pending = true
  end

  def direction=(new_direction)
    # Prevent 180-degree turns
    return if OPPOSITE[new_direction] == @direction

    @next_direction = new_direction
  end

  def move
    @direction = @next_direction
    dx, dy = DIRECTIONS[@direction]
    head_x, head_y = head
    new_head = [head_x + dx, head_y + dy]

    if @grow_pending
      @grow_pending = false
    else
      @segments.pop
    end

    @segments.unshift(new_head)
  end

  def occupied?(x, y)
    @segments.any? { |sx, sy| sx == x && sy == y }
  end

  def wall_collision?(grid_size)
    head_x, head_y = head
    head_x < 0 || head_x >= grid_size || head_y < 0 || head_y >= grid_size
  end

  def self_collision?
    head_x, head_y = head
    @segments[1..].any? { |sx, sy| sx == head_x && sy == head_y }
  end

  def reset
    start_x = @grid_size / 2
    start_y = @grid_size / 2
    @segments = [[start_x, start_y], [start_x - 1, start_y], [start_x - 2, start_y]]
    @direction = :right
    @next_direction = :right
    @grow_pending = false
  end
end
