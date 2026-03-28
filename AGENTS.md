# Rubysnake

A 2D Snake game built with Ruby and the Gosu library.

## Commands

After ANY code change, run:
```bash
bundle exec rspec && bundle exec rubocop
```

Individual commands:
- `bundle exec rspec` — Run tests
- `bundle exec rubocop` — Lint code
- `bundle exec ruby main.rb` — Run the game

## Conventions

- Use constants at class level (SCREAMING_SNAKE_CASE)
- Follow Gosu 2D game library conventions
- Grid-based coordinates (0 to GRID_SIZE-1)
- ARGB color format (0xAARRGGBB) for Gosu
- Multiple classes per file are allowed (see board.rb)

## Directory Structure

```
rubysnake/
├── main.rb          # Entry point
├── snake.rb         # Snake entity
├── food.rb          # Food entity (legacy)
├── board.rb         # Board, Food, Score classes
├── score.rb         # Score entity (legacy)
├── Gemfile          # Dependencies
└── high_score.txt   # Persisted high score
```

## Testing Patterns

- Use RSpec for testing
- Test files go in `spec/` directory
- Spec naming: `snake_spec.rb` for `snake.rb`
