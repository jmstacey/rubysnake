# PRD: Direction Hold Speed Boost

## 1. Introduction/Overview

Allow the player to boost the snake's speed by 50% while continuously holding a direction key. The boost applies on top of the existing speed progression (faster after eating food). Releasing the key returns speed to normal.

## 2. Goals

- Add a simple, intuitive speed boost mechanic without new buttons
- Make the snake feel more responsive for skilled players
- Keep boost consistent with existing speed progression system

## 3. User Stories

### US-001: Direction Hold Speed Boost
**Description:** As a player, I want to boost my snake's speed by holding a direction key so that I can move faster when needed.

**Acceptance Criteria:**
- [ ] Holding any direction key (Up/Down/Left/Right) increases snake speed by 50%
- [ ] Speed boost applies on top of current update interval (e.g., at 200ms base: 133ms while boosting)
- [ ] Releasing the direction key immediately returns speed to normal
- [ ] Boost works consistently regardless of how many foods have been eaten
- [ ] Tests pass (`bundle exec rspec`)
- [ ] Lint passes (`bundle exec rubocop`)

### US-002: Visual Feedback for Boost (Optional)
**Description:** As a player, I want visual indication when boosting so I know the speed change is active.

**Acceptance Criteria:**
- [ ] Snake head color changes slightly when boosting (e.g., brighter green)
- [ ] Visual returns to normal when boost is released
- [ ] Tests pass
- [ ] Lint passes

## 4. Functional Requirements

- **FR-1:** When a direction key is held, `current_update_interval` must be reduced by 50%
- **FR-2:** Boost calculation: `current_update_interval / 2` (rounded to nearest integer)
- **FR-3:** When no direction key is held, speed returns to normal `current_update_interval`
- **FR-4:** Boost must work in combination with food-based speed progression
- **FR-5:** The `update` method must detect key hold state and apply boost accordingly

## 5. Non-Goals (Out of Scope)

- This feature does not add a dedicated sprint button (uses existing direction keys)
- Does not affect game over conditions
- Does not change scoring or food mechanics

## 6. Design Considerations

- **Gosu API:** Use `button_down?` to detect key hold state during `update`
- **Key Detection:** Check `Gosu::KbUp`, `Gosu::KbDown`, `Gosu::KbLeft`, `Gosu::KbRight`
- **Performance:** Key state check is O(1), no performance impact

## 7. Technical Considerations

- **Minimum Speed Cap:** 50% boost from base (200ms) = 100ms. After progression (min 30ms base), boost = 15ms (clamp to minimum 20ms to prevent unplayable speeds)
- **Alternative Formula:** `max(20, current_interval / 2)` to prevent boost from going too fast

## 8. Success Metrics

- Snake moves 50% faster when holding direction key
- Speed returns to normal on key release
- No regressions in existing movement or collision logic
- All tests pass

## 9. Open Questions

- None at this time
