# PRD: Slower Snake Start

## 1. Overview

Make the snake start at half the current game speed, giving new players more time to react. The speed will continue to increase as the player eats food, making the game progressively more challenging.

## 2. Goals

- Start the snake at half the current base speed (200ms interval instead of 100ms)
- Maintain existing speed progression mechanics (faster after eating food)
- Keep the maximum speed cap at 30ms interval (unchanged)

## 3. User Stories

### US-001: Slower Starting Speed
**Description:** As a player, I want the snake to start slower so that I have more time to learn the controls and make decisions at the beginning of the game.

**Acceptance Criteria:**
- [ ] Snake moves at 200ms interval at game start (half the previous 100ms = half speed)
- [ ] Initial snake movement is noticeably slower than current behavior
- [ ] Tests pass (`bundle exec rspec`)
- [ ] Lint passes (`bundle exec rubocop`)

### US-002: Speed Progression After Eating Food
**Description:** As a player, I want the game to get progressively faster as I eat more food, maintaining the existing challenge progression.

**Acceptance Criteria:**
- [ ] Speed increases by 5ms interval reduction per food eaten (unchanged from current)
- [ ] After eating 10 food items: interval = 150ms (100ms base, -50ms)
- [ ] After eating 20 food items: interval = 100ms (back to original base)
- [ ] After eating 34 food items: interval = 30ms (minimum cap reached)
- [ ] No maximum speed cap - continues up to 30ms minimum

## 4. Functional Requirements

- **FR-1:** Change `BASE_UPDATE_INTERVAL` constant from `100` to `200`
- **FR-2:** Speed increase rate remains unchanged at `-5ms` per food eaten
- **FR-3:** Minimum update interval remains unchanged at `30ms`
- **FR-4:** Speed progression formula: `max(30, BASE_UPDATE_INTERVAL - (foods_eaten * 5))`

## 5. Non-Goals (Out of Scope)

- Adding UI elements to show current speed level
- Adding visual effects for speed changes
- Adding a maximum speed cap beyond the existing 30ms minimum
- Changing the speed increase rate (currently 5ms per food)
- Adding difficulty settings or player-selectable starting speeds

## 6. Design Considerations

- The change is purely numerical; no visual changes required
- Existing high score records remain valid (game is now easier to achieve higher scores)
- The 200ms starting speed is still fast enough to feel responsive

## 7. Technical Considerations

**Current Implementation (snake_game.rb):**
```ruby
BASE_UPDATE_INTERVAL = 100  # Change this to 200
```

**New Implementation:**
```ruby
BASE_UPDATE_INTERVAL = 200  # Start at half speed (200ms = half speed of 100ms)
```

**Formula unchanged:**
```ruby
def update_interval_for_score
  foods_eaten = @score.value / Score::POINTS_PER_FOOD
  [BASE_UPDATE_INTERVAL - (foods_eaten * 5), 30].max
end
```

## 8. Success Metrics

- Snake moves at exactly 200ms interval when score is 0
- Speed progression after eating food matches expected calculations
- No regressions in existing game functionality
- All tests pass

## 9. Open Questions

None - requirements are fully specified.

## 10. Implementation Notes

**File to modify:** `snake_game.rb`

**Change location:** Line 8
```ruby
BASE_UPDATE_INTERVAL = 100  # Change to: BASE_UPDATE_INTERVAL = 200
```

**Testing:**
- Start a new game, verify snake moves noticeably slower
- Eat several foods, verify speed increases as expected
- Verify game over still triggers correctly at high speeds
