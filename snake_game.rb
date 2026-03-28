require 'gosu'
require_relative 'board'
require_relative 'snake'
require_relative 'food'

class SnakeGame < Gosu::Window
  UPDATE_INTERVAL = 100 # ms between snake moves
  FONT_SIZE = 30
  TEXT_COLOR = 0xFFFFFFFF
  FONT_PATH = Gosu.default_font_name

  def initialize
    super(Board::GRID_SIZE * Board::CELL_SIZE, Board::GRID_SIZE * Board::CELL_SIZE, false)
    self.caption = "Snake Game"
    @board = Board.new(self)
    @snake = Snake.new(Board::GRID_SIZE)
    @food = Food.new(Board::GRID_SIZE)
    @food.respawn(@snake.segments)
    @last_move_time = Gosu.milliseconds
    @game_over = false
  end

  def update
    return if @game_over

    current_time = Gosu.milliseconds

    if current_time - @last_move_time >= UPDATE_INTERVAL
      @last_move_time = current_time
      move_snake
    end
  end

  def draw
    @board.draw
    draw_snake
    draw_food
    draw_game_over if @game_over
  end

  def button_down(button_id)
    if button_id == Gosu::KbEscape || button_id == Gosu::KbQ
      close
    elsif button_id == Gosu::KbR && @game_over
      restart_game
    elsif !@game_over
      case button_id
      when Gosu::KbUp
        @snake.direction = :up
      when Gosu::KbDown
        @snake.direction = :down
      when Gosu::KbLeft
        @snake.direction = :left
      when Gosu::KbRight
        @snake.direction = :right
      end
    end
  end

  private

  def move_snake
    @snake.move

    # Check for food collision
    if @snake.head == @food.position
      @snake.grow
      @food.respawn(@snake.segments)
    end

    # Check for wall collision
    if @snake.wall_collision?
      @game_over = true
      return
    end

    # Check for self collision
    if @snake.self_collision?
      @game_over = true
      return
    end
  end

  def draw_snake
    @snake.segments.each_with_index do |(x, y), index|
      color = index == 0 ? Snake::HEAD_COLOR : Snake::SNAKE_COLOR
      @board.draw_cell(x, y, color)
    end
  end

  def draw_food
    @board.draw_cell(@food.x, @food.y, Food::FOOD_COLOR)
  end

  def draw_game_over
    font = Gosu::Font.new(FONT_SIZE, name: FONT_PATH)
    center_x = width / 2
    center_y = height / 2

    # Draw "Game Over" text
    game_over_text = "Game Over"
    font.draw_text(game_over_text, center_x - font.text_width(game_over_text) / 2, center_y - FONT_SIZE, 0, 1, 1, TEXT_COLOR)

    # Draw "Press R to restart" prompt
    restart_text = "Press R to restart"
    font.draw_text(restart_text, center_x - font.text_width(restart_text) / 2, center_y + FONT_SIZE, 0, 1, 1, TEXT_COLOR)
  end

  def restart_game
    @snake.reset
    @food.respawn(@snake.segments)
    @game_over = false
    @last_move_time = Gosu.milliseconds
  end
end
