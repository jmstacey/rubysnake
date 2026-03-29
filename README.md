# Rubysnake

A classic Snake game built with Ruby and the [Gosu](https://github.com/gosu/gosu) 2D game library. Navigate your snake around the grid, eat food to grow longer, and try to beat your high score!

![Gameplay](rubysnake-gameplay.gif)

## What & Why

This game started as an experiment with [pi coding agent](https://github.com/mariozechner/pi-coding-agent) and [Ralph](https://github.com/manojlds/ralphi)—autonomous AI coding loop tools that can read files, execute commands, and implement features from a Product Requirements Document (PRD). I wanted to see how well an AI agent could build a complete, working game from scratch with minimal guidance. Rubysnake is the result.

## Requirements

- Ruby 3.0+
- macOS, Windows, or Linux (Gosu supports all three)

## Installation

```bash
# Install dependencies
bundle install
```

## How to Play

1. **Start the game:**
   ```bash
   bundle exec ruby main.rb
   ```

2. **Controls:**
   - **Arrow keys** — Change direction
   - **WASD** — Alternative controls

3. **Gameplay:**
   - Guide your snake to eat the red food pellets
   - Each food eaten makes your snake grow longer
   - Avoid hitting the walls or your own tail
   - The game speeds up as you eat more food

4. **Scoring:**
   - +10 points per food eaten
   - Your high score is automatically saved to `high_score.txt`

## Project Structure

```
rubysnake/
├── main.rb          # Entry point
├── snake_game.rb    # Main game window and loop
├── snake.rb         # Snake entity and movement logic
├── board.rb         # Board, Food, and Score classes
├── Gemfile          # Dependencies
└── high_score.txt   # Persisted high score
```

## Development

This project uses RSpec for testing and RuboCop for linting.

```bash
# Run tests
bundle exec rspec

# Lint code
bundle exec rubocop

# Both at once
bundle exec rspec && bundle exec rubocop
```

## Design

The game features a **retro terminal aesthetic** with:

| Element | Color |
|---------|-------|
| Snake body | `#00ff41` (Matrix green) |
| Snake head | `#32CD32` (Lime green) |
| Board background | `#16213e` (Deep navy) |
| Grid lines | `#0f3460` (Steel blue) |
| Food | `#ff6b6b` (Coral red) |

The grid is 20×20 cells, centered in the window. Cell size is fixed at 20 pixels for crisp, consistent rendering at any window size.

## License

[MIT License](LICENSE) — Copyright © 2026 Jon Stacey
