# frozen_string_literal: true

require 'gosu'
require_relative 'board'
require_relative 'snake'
require_relative 'food'
require_relative 'score'

class SnakeGame < Gosu::Window
  BASE_UPDATE_INTERVAL = 200 # ms between snake moves at start (half speed for beginners)
  BOOST_MIN_INTERVAL = 20 # Minimum interval when boosting (prevents unplayable speeds)
  BOOST_ACTIVATION_DELAY = 200 # ms before boost activates after holding direction
  FONT_SIZE = 20
  TEXT_COLOR = 0xFFFFFFFF
  FONT_PATH = Gosu.default_font_name
  WINDOW_MIN_SIZE = 400 # Minimum window dimension in pixels

  def initialize
    super(WINDOW_MIN_SIZE, WINDOW_MIN_SIZE, resizable: true)
    self.caption = 'Snake Game'
    @board = Board.new(self)
    @snake = Snake.new(@board.grid_size)
    @food = Food.new(@board.grid_size)
    @food.respawn(@snake.segments, @board.grid_size)
    @score = Score.new
    @font = Gosu::Font.new(FONT_SIZE, name: FONT_PATH)
    @large_font = Gosu::Font.new(FONT_SIZE * 2, name: FONT_PATH)
    @last_move_time = Gosu.milliseconds
    @last_frame_time = Gosu.milliseconds
    @game_over = false
    @direction_held_at = nil
  end

  def update
    return if @game_over

    # Track if any direction key is currently held
    direction_held = button_down?(Gosu::KbUp) || button_down?(Gosu::KbDown) ||
                     button_down?(Gosu::KbLeft) || button_down?(Gosu::KbRight)
    @direction_held_at = nil unless direction_held

    current_time = Gosu.milliseconds
    delta_ms = current_time - @last_frame_time
    @last_frame_time = current_time

    @food.update(delta_ms)

    current_interval = current_update_interval
    return unless current_time - @last_move_time >= current_interval

    @last_move_time += current_interval
    move_snake
  end

  # Check if any direction key is currently held down with a delay
  def boosting?
    return false unless @direction_held_at

    # Require key to be held for at least 200ms before boost activates
    Gosu.milliseconds - @direction_held_at >= BOOST_ACTIVATION_DELAY
  end

  def draw
    @board.draw
    draw_snake
    draw_food
    draw_score
    draw_game_over if @game_over
  end

  def button_down(button_id)
    if [Gosu::KbEscape, Gosu::KbQ].include?(button_id)
      close
    elsif button_id == Gosu::KbR && @game_over
      restart_game
    elsif !@game_over
      case button_id
      when Gosu::KbUp
        @snake.direction = :up
        @direction_held_at ||= Gosu.milliseconds
      when Gosu::KbDown
        @snake.direction = :down
        @direction_held_at ||= Gosu.milliseconds
      when Gosu::KbLeft
        @snake.direction = :left
        @direction_held_at ||= Gosu.milliseconds
      when Gosu::KbRight
        @snake.direction = :right
        @direction_held_at ||= Gosu.milliseconds
      end
    end
  end

  private

  # Speed progression: reduce interval by 5ms per food eaten, minimum 30ms
  # When a direction key is held, apply 50% speed boost (half the interval)
  def current_update_interval
    foods_eaten = @score.value / Score::POINTS_PER_FOOD
    base_interval = [BASE_UPDATE_INTERVAL - (foods_eaten * 5), 30].max
    return base_interval unless boosting?

    [base_interval / 2, BOOST_MIN_INTERVAL].max
  end

  def move_snake
    @snake.move

    # Check for food collision
    if @snake.head == @food.position
      @snake.grow
      @score.add_points
      @food.respawn(@snake.segments, @board.grid_size)
    end

    # Check for wall collision
    if @snake.wall_collision?(@board.grid_size)
      @game_over = true
      return
    end

    # Check for self collision
    return unless @snake.self_collision?

    @game_over = true
    nil
  end

  def draw_snake
    @snake.segments.each_with_index do |(x, y), index|
      color = index == 0 ? Snake::HEAD_COLOR : Snake::SNAKE_COLOR
      @board.draw_cell(x, y, color)
    end
  end

  def draw_food
    # Pulse the food color between base and glow color
    t = Math.sin(@food.pulse_time * 0.005).abs
    r = ((Food::FOOD_COLOR >> 16) & 0xFF) + ((Food::GLOW_COLOR >> 16) & 0xFF - (Food::FOOD_COLOR >> 16) & 0xFF) * t
    g = ((Food::FOOD_COLOR >> 8) & 0xFF) + ((Food::GLOW_COLOR >> 8) & 0xFF - (Food::FOOD_COLOR >> 8) & 0xFF) * t
    b = (Food::FOOD_COLOR & 0xFF) + (Food::GLOW_COLOR & 0xFF - Food::FOOD_COLOR & 0xFF) * t
    pulsed_color = (0xFF << 24) | (r.round << 16) | (g.round << 8) | b.round
    @board.draw_cell(@food.x, @food.y, pulsed_color)
  end

  def draw_score
    @font.draw_text("Score: #{@score.value}", 10, 10, 0, 1, 1, TEXT_COLOR)
    @font.draw_text("High: #{@score.high_score}", width - 80, 10, 0, 1, 1, TEXT_COLOR)
  end

  def draw_game_over
    center_x = width / 2
    center_y = height / 2

    # Draw semi-transparent background
    draw_rect(0, 0, width, height, 0xAA000000)

    # Draw "Game Over" text
    game_over_text = 'Game Over'
    @large_font.draw_text(game_over_text, center_x - @large_font.text_width(game_over_text) / 2,
                          center_y - FONT_SIZE * 3, 0, 1, 1, TEXT_COLOR)

    # Draw final score
    final_score_text = "Final Score: #{@score.value}"
    @font.draw_text(final_score_text, center_x - @font.text_width(final_score_text) / 2, center_y, 0, 1, 1, TEXT_COLOR)

    # Draw "Press R to restart" prompt
    restart_text = 'Press R to restart'
    @font.draw_text(restart_text, center_x - @font.text_width(restart_text) / 2, center_y + FONT_SIZE * 2, 0, 1, 1,
                    TEXT_COLOR)
  end

  def update_interval_for_score
    # Speed up by 5ms per food eaten, down to a minimum of 30ms
    foods_eaten = @score.value / Score::POINTS_PER_FOOD
    [BASE_UPDATE_INTERVAL - (foods_eaten * 5), 30].max
  end

  def restart_game
    @snake.reset
    @food.respawn(@snake.segments, @board.grid_size)
    @score.reset
    @game_over = false
    @last_move_time = Gosu.milliseconds
    @last_frame_time = Gosu.milliseconds
  end
end
