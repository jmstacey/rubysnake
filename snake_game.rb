require 'gosu'

class SnakeGame < Gosu::Window
  def initialize
    super(400, 400, false)
    self.caption = "Snake Game"
  end

  def draw
    # Background filled with dark green (#1a1a2e)
    draw_quad(
      0, 0, 0xFF1A1A2E,
      400, 0, 0xFF1A1A2E,
      400, 400, 0xFF1A1A2E,
      0, 400, 0xFF1A1A2E
    )
  end

  def button_down(button_id)
    close if button_id == Gosu::KbEscape || button_id == Gosu::KbQ
  end
end
