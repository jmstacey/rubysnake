# PRD: Resizable Game Window

## 1. Introduction/Overview

The snake game currently uses a fixed window size. This feature makes the graphical window resizable by the user, dynamically expanding the play area to fill the available space.

## 2. Goals

- Allow users to resize the game window using standard OS window controls
- Dynamically scale the game grid to fill the available window space
- Maintain aspect ratio and consistent gameplay at any window size
- No minimum or maximum size constraints beyond system limits

## 3. User Stories

### US-001: Resizable Window
**Description:** As a player, I want to resize the game window so that I can play in a larger or smaller area.

**Acceptance Criteria:**
- [ ] Window can be resized using OS-standard window controls (drag edges/corners)
- [ ] Game grid scales to fill the available window space
- [ ] Snake, food, and grid lines render correctly at any window size
- [ ] Cell size recalculates based on current window dimensions
- [ ] Game continues running smoothly after resize

### US-002: Dynamic Grid Scaling
**Description:** As a game system, I need to calculate cell size dynamically so the game renders correctly at any resolution.

**Acceptance Criteria:**
- [ ] `CELL_SIZE` is calculated from window dimensions: `min(width, height) / GRID_SIZE`
- [ ] Game area is centered in the window with proper padding if window is not square
- [ ] `draw` method uses dynamic cell size calculation
- [ ] No visual distortion or stretching of game elements
- [ ] `rspec` passes
- [ ] `rubocop` passes

## 4. Functional Requirements

- **FR-1:** The window must support native OS resizing (Gosu `Window` class)
- **FR-2:** Cell size must be recalculated each frame based on current window size
- **FR-3:** Game coordinates remain grid-based (0 to GRID_SIZE-1), only rendering adapts
- **FR-4:** Game elements (snake, food, grid) must scale proportionally

## 5. Non-Goals (Out of Scope)

- Custom minimum/maximum window sizes
- Window size presets
- Saving/restoring window size between sessions
- Fullscreen mode

## 6. Design Considerations

- **Grid-based coordinates preserved:** Internal game logic uses grid coordinates (0-19), only rendering scales
- **Centering:** If window is wider than tall, game area centers horizontally with equal padding
- **Aspect ratio:** Game area is always square (GRID_SIZE × GRID_SIZE cells)

## 7. Technical Considerations

- Gosu `Window` class automatically supports resizing with `resizable` option
- Cell size calculation: `CELL_SIZE = [window_width, window_height].min / GRID_SIZE`
- Offset calculation for centering: `(window_width - grid_pixel_width) / 2`

## 8. Success Metrics

- Window resizes smoothly without lag or flickering
- Game renders correctly at various window sizes (e.g., 400x300, 800x600, 1200x800)
- Snake movement remains consistent regardless of window size
- No aspect ratio distortion

## 9. Open Questions

None at this time.
