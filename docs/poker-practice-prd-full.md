# Poker Practice App - Full PRD

## Vision
A focused poker training app that teaches fundamental skills through deliberate practice drills. Think "driving range for poker" - not playing full games, but isolating and mastering core competencies.

**Inspiration:** Tee Time Trainer (golf), Chess.com tactics trainer
**Philosophy:** Drill-based learning with clear progression thresholds, not gamified social features

---

## Target User
Poker beginners and early intermediates who want to improve specific skills through repetitive, focused practice. Players who understand that mastery comes from drilling fundamentals, not just playing more hands.

---

## Core Value Proposition
**"Practice poker skills in isolation, master them through repetition, see measurable progress."**

Unlike poker simulators (playing against bots) or study tools (passive learning), this app provides active, focused skill drilling with immediate feedback.

---

## MVP Scope

### Two Core Drills

#### 1. Hand Recognition Drill
**Skill being trained:** Instantly identify which poker hand beats another

**Drill format:**
- Display two poker hands side-by-side (showing only relevant cards)
- User taps which hand wins
- 3-second timer for urgency
- Instant feedback (correct/incorrect)

**Progression levels:**
- **Level 1:** Obvious comparisons (4 cards showing)
  - Example: K♠K♦ 8♥8♣ (two pair) vs 9♠9♦9♥ (three of a kind)
  - Simple category differences: pair vs two pair, trips vs straight, etc.
  
- **Level 2:** Same category, different ranks (4 cards showing)
  - Example: A♥A♠A♦ (trip aces) vs 7♣7♥7♠ (trip sevens)
  - Forces understanding of rank hierarchy within categories
  
- **Level 3:** Full 5-card hands with kickers
  - Example: A♠A♦K♥ vs A♣A♥Q♠ (same pair, kicker matters)
  - Introduces nuance and edge cases

**Teaching moments:**
- First encounter with each hand type: show one-sentence explanation
  - "A flush beats a straight. All 5 cards same suit > sequential cards."
- Visual highlight of winning cards
- If user gets same concept wrong 2x: brief refresher pops up

**Why this drill first:**
Hand recognition is foundational - you can't calculate pot odds if you're still figuring out what hand you have.

---

#### 2. Pot Odds Drill
**Skill being trained:** Calculate if a call is mathematically profitable

**Drill format:**
- Display pot size and bet amount
- Show user's situation (initially just the math, no cards)
- User answers: "Call" or "Fold"
- Instant feedback with math explanation

**Progression levels:**
- **Level 1:** Pure math (no cards shown)
  - "Pot: $100. Bet to call: $25. You need to win __% to break even."
  - Answer: 20% (25 ÷ 125 = 0.20)
  - Easy ratios: 2:1, 3:1, 4:1
  
- **Level 2:** Add context (show draw type)
  - "Pot: $100. Bet: $25. You have a flush draw (9 outs, ~35% equity)."
  - "Call or Fold?"
  - Forces application of pot odds concept to real scenarios
  
- **Level 3:** Tighter margins
  - Pot odds of 2.5:1, 3.2:1
  - Gutshot straights (4 outs, ~17% equity)
  - Closer decisions requiring precision

**Teaching moments:**
- First time: "You need to win 1 in 5 times (20%). Your draw hits 35% of the time. 35% > 20% → CALL."
- Show the division: 25 ÷ (100 + 25) = 20%
- One screen, simple math, move on

**Why pot odds second:**
It's binary math with clear right/wrong answers. Builds on hand recognition ("I have a flush draw") and teaches decision-making.

---

### App Structure

**Home Screen:**
- Title: "Poker Practice"
- Two drill cards:
  - Hand Recognition
  - Pot Odds
- Each card shows:
  - Drill name
  - Current level (e.g., "Level 2")
  - Simple icon/visual
- Tap a card → start that drill

**Drill Screen:**
- Centered content (card or math problem)
- Large, clear tap targets for answers
- Timer (visual, not stressful)
- Progress indicator (current streak or accuracy %)
- "Pause" button (top corner)

**Feedback Screen:**
- "Correct!" or "Incorrect"
- Brief explanation (1 sentence max)
- Auto-advance after 1 second (correct) or 2 seconds (incorrect to read explanation)

**No:**
- Login/authentication
- Social features
- Leaderboards
- Achievements/badges (yet)
- Multiplayer
- Full game scenarios (post-MVP)

---

## Progression Mechanics

### Threshold System
- **Level up:** Achieve 80% accuracy over last 20 attempts
- **Level down:** Drop below 60% accuracy over last 20 attempts
- Automatic, no manual intervention needed

### Progress Persistence
- Save via iCloud (seamless sync across devices)
- Track per drill:
  - Current level
  - Accuracy % (rolling window of last 20)
  - Total reps completed
- No account creation required

---

## Design System

**IMPORTANT:** A strict, comprehensive design system has been created to ensure consistency and speed during development. All visual specifications, components, colors, typography, spacing, and layout rules are documented in:

**`design-system-guidelines.md`**

This design system is intentionally restrictive. Developers should NOT improvise on:
- Colors (only approved palette)
- Fonts (only SF Mono, three sizes)
- Spacing (only 8pt grid values)
- Components (exact specifications provided)
- Layout patterns (standard structure for all screens)

The constraints are a feature, not a limitation. They enable fast, consistent implementation and make the throwaway code easier to replace later.

---

## Visual Style: Arcade/Retro Pixel Art
**Why:** Easy to replicate with code/AI, nostalgic, constrains design decisions to keep it simple

**Color Palette:**
- Background: Deep blue/black (`#0A0E27`)
- Primary accent: Bright cyan (`#00F0FF`)
- Success state: Neon green (`#39FF14`)
- Error state: Hot pink (`#FF006E`)
- Text: White (`#FFFFFF`)
- Secondary text: Gray (`#8B92A8`)

**Typography:**
- Font: SF Mono (system monospace for arcade feel)
- Sizes:
  - Body: 14pt
  - Headers: 20pt
  - Drill content: 32pt (big, readable)

**Spacing:**
- 8pt grid system (8, 16, 24, 32, 48)
- Consistent padding/margins
- Breathing room around tap targets

**Components:**
- Chunky buttons (thick borders, high contrast)
- Card-based drill UI (centered, focused)
- Simple segmented progress bars (not smooth gradients)
- Big tap targets (minimum 44pt for accessibility)

**Layout Principles:**
- Everything centered
- Max width constraints (don't stretch on iPad unnecessarily)
- Single-column focus (no distracting sidebars)
- High contrast for readability

---

## Technical Approach

### Development Methodology: Throwaway + TDD Hybrid

**UI (throwaway for MVP):**
- Create 3 versions of each screen quickly
- Pick the best one, move on
- Don't fall in love with code
- Prioritize speed and learning over perfection

**Controllers (durable, test-driven):**
- MVC architecture (strict separation)
- TDD for all business logic:
  - Hand comparison logic
  - Pot odds calculations
  - Level progression thresholds
  - Progress tracking
- Paranoid about testability
- Refactor-friendly from day one

**Why this split:**
We'll learn what UI works through user testing (throwaway). We won't change the math or progression logic (durable).

### Tech Stack
- **Platform:** iOS (Swift 6, SwiftUI)
- **Storage:** iCloud (seamless, no auth required)
- **Testing:** XCTest for controllers
- **Starting point:** Blank Xcode template

### MVP Timeline
**Goal:** Zero to playable in ~1 hour

**What this means:**
- Hand Recognition drill: functional at Level 1
- Pot Odds drill: functional at Level 1
- Home screen navigation
- Basic progress saving
- No polish, just working mechanics

---

## Success Metrics (Post-MVP)

**Engagement:**
- Daily active usage (are people returning?)
- Average session length (5-10 min ideal)
- Drill completion rate per session

**Learning:**
- Time to level up (are thresholds calibrated correctly?)
- Accuracy improvement over time
- Retention of skills (test with randomized earlier-level questions)

**Retention:**
- D1, D7, D30 retention
- Correlation between progress and retention

---

## Future Considerations (Not MVP)

### Additional Drills
- Equity estimation (% to win with specific hands)
- Position play (which hands to open from UTG vs Button)
- Blockers and ranges (advanced)

### Scenario Mode
- Real hand histories
- Multi-street decisions
- "What would you do here?" with expert analysis

### Social (if it makes sense)
- Share progress screenshots
- Challenge friends to beat your level

### Monetization (eventual)
- Free: First 3 levels of each drill
- Premium: All levels + future drills
- One-time purchase, no subscription (aligned with values)

---

## Open Questions

1. Should we show card suit colors (red/black) or go full monochrome for pixel art aesthetic?
2. Do we need sound effects (correct/incorrect chimes)? Adds feel but increases scope.
3. Should incorrect answers show the correct answer explanation, or just "try again"?
4. Haptic feedback on correct/incorrect (iPhone)?

---

## Philosophy

This app is **not**:
- A poker game simulator
- A social poker platform
- A "learn poker strategy" course

This app **is**:
- A focused skill-building tool
- Deliberate practice made accessible
- Progress you can see and feel

**Core belief:** Mastery comes from repetition of fundamentals, not playing more hands poorly.
