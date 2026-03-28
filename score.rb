class Score
  POINTS_PER_FOOD = 10
  SAVE_FILE = 'high_score.txt'

  attr_reader :value

  def initialize
    @value = 0
    @high_score = load_high_score
  end

  def add_points
    @value += POINTS_PER_FOOD
    @high_score = [@value, @high_score].max
    save_high_score
  end

  def reset
    @value = 0
  end

  def high_score
    @high_score
  end

  private

  def load_high_score
    return 0 unless File.exist?(SAVE_FILE)
    File.read(SAVE_FILE).to_i
  rescue
    0
  end

  def save_high_score
    File.write(SAVE_FILE, @high_score.to_s)
  end
end
