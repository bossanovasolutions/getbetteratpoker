# Poker Practice App - Engineering Spec

## Goal
Build a working MVP in ~1 hour: two drills (Hand Recognition + Pot Odds) with progression and iCloud sync.

---

## Architecture

**Pattern:** MVC with strict separation
- **Models:** Data structures (Hand, Drill, Progress)
- **Controllers:** Business logic (TDD required)
- **Views:** SwiftUI (throwaway, iterate fast)

**Testing Strategy:**
- ✅ **TDD for controllers** (hand comparison, pot odds math, progression logic)
- ❌ **No tests for UI** (throwaway code, will refactor based on usage)

**Storage:** iCloud KeyValue store (no auth, seamless sync)

---

## Features

### 1. Home Screen
- Display two drill cards: "Hand Recognition" and "Pot Odds"
- Show current level for each drill
- Tap card → navigate to drill

### 2. Hand Recognition Drill

**Level 1: Simple comparisons (4 cards shown)**
- Display two hands side-by-side (only cards that make the hand)
- User taps left or right
- 3-second visual timer
- Instant feedback (correct/incorrect)
- Brief teaching moment on first encounter with hand type

**Example hands:**
```
Left: K♠ K♦ | 8♥ 8♣  (two pair)
Right: 9♠ 9♦ 9♥     (three of a kind)
Answer: Right wins
```

**Controller logic to test:**
- `compareHands(hand1: Hand, hand2: Hand) -> Hand` 
- Hand ranking enum (high card < pair < two pair < trips < straight < flush < full house < quads < straight flush)
- Tie-breaking logic (same hand type, compare ranks)

### 3. Pot Odds Drill

**Level 1: Pure math (no cards)**
- Show pot size and bet amount
- User calculates break-even %
- Tap "Call" or "Fold" 
- Show explanation: `bet ÷ (pot + bet) = required equity`

**Example:**
```
Pot: $100
Bet to call: $25
Required equity: 20% (25 ÷ 125)

If you have >20% to win → Call
If you have <20% to win → Fold
```

**Controller logic to test:**
- `calculatePotOdds(pot: Int, bet: Int) -> Double` → returns required equity %
- `isProfitableCall(potOdds: Double, equity: Double) -> Bool`

---

## Progression System

**Thresholds:**
- Level up: 80% accuracy over last 20 attempts
- Level down: <60% accuracy over last 20 attempts

**Data to track per drill:**
- Current level: `Int`
- Recent attempts: `[Bool]` (last 20 results, true = correct)
- Total reps: `Int`

**Controller logic to test:**
- `updateProgress(isCorrect: Bool) -> LevelChange?`
- `calculateAccuracy(attempts: [Bool]) -> Double`
- `shouldLevelUp(accuracy: Double) -> Bool`
- `shouldLevelDown(accuracy: Double) -> Bool`

**iCloud sync:**
- Use `NSUbiquitousKeyValueStore`
- Keys: `handRecognitionLevel`, `handRecognitionAttempts`, `potOddsLevel`, `potOddsAttempts`
- Save after every drill completion

---

## Design System

**Colors:**
```swift
extension Color {
    static let appBackground = Color(hex: "#0A0E27")
    static let appPrimary = Color(hex: "#00F0FF")
    static let appSuccess = Color(hex: "#39FF14")
    static let appError = Color(hex: "#FF006E")
    static let appTextPrimary = Color.white
    static let appTextSecondary = Color(hex: "#8B92A8")
}
```

**Typography:**
- Font: `.system(.body, design: .monospaced)` (SF Mono)
- Sizes: 14pt (body), 20pt (headers), 32pt (drill content)

**Spacing:**
- Use 8pt grid: 8, 16, 24, 32, 48
- Padding modifier: `.padding(.all, 16)`

**Components to build:**
Refer to `design-system-guidelines.md` for exact specifications of:
- `DrillCard` (home screen card with title, level)
- `ChunkyButton` (thick border, high contrast, min 44pt height)
- `PlayingCard` (displays poker cards with 4-color suits)
- `FeedbackOverlay` (correct/incorrect with explanation)
- `ProgressBar` (simple accuracy indicator)

**Layout:**
- See design system for required screen structure
- Everything centered: `.frame(maxWidth: .infinity, alignment: .center)`
- Max width: 600pt (readable on iPad)
- High contrast, big tap targets (44pt minimum)

---

## UI Development Process

**For each screen:**
1. Create 3 quick variations (different layouts/hierarchies)
2. Pick the clearest one
3. Move on (don't iterate yet)

**Screens needed:**
- `HomeView`
- `HandRecognitionDrillView`
- `PotOddsDrillView`
- `FeedbackView` (reusable overlay)

---

## Hand Generation Strategy

**Hardcoded hand pairs** (not random generation)

**Why:** Controlled difficulty curve, ensure proper learning progression

**Level 1 Hand Bank (~50 pairs):**
- Clear category differences
- Easy visual distinctions
- No edge cases

**Level 2 Hand Bank (~50 pairs):**
- Same category, different ranks
- Forces rank comparison
- Still visually clear

**Level 3 Hand Bank (~50 pairs):**
- Kicker scenarios
- Close calls
- Edge cases and tie-breakers

**Implementation:**
```swift
struct HandPair {
    let hand1: Hand
    let hand2: Hand
    let winner: Int // 1 or 2
    let level: Int
}

// Hardcoded arrays in separate file
let level1Pairs: [HandPair] = [...]
let level2Pairs: [HandPair] = [...]
let level3Pairs: [HandPair] = [...]
```

**Selection:** Shuffle the array for each session, present sequentially

---

## Data Models

```swift
enum HandRank: Int, Comparable {
    case highCard = 0
    case pair = 1
    case twoPair = 2
    case threeOfAKind = 3
    case straight = 4
    case flush = 5
    case fullHouse = 6
    case fourOfAKind = 7
    case straightFlush = 8
}

struct Hand {
    let cards: [Card]
    let rank: HandRank
    let tieBreakers: [Int] // for comparing same rank hands
}

struct Card {
    let rank: Int // 2-14 (Jack=11, Queen=12, King=13, Ace=14)
    let suit: Suit
}

enum Suit: String {
    case spades = "♠"
    case hearts = "♥"
    case diamonds = "♦"
    case clubs = "♣"
    
    var color: Color {
        switch self {
        case .spades: return Color(hex: "#000000")   // Black
        case .hearts: return Color(hex: "#FF0000")   // Red
        case .diamonds: return Color(hex: "#0066FF") // Blue
        case .clubs: return Color(hex: "#00AA00")    // Green
        }
    }
}

struct DrillProgress {
    var currentLevel: Int
    var recentAttempts: [Bool] // last 20
    var totalReps: Int
    
    mutating func recordAttempt(isCorrect: Bool) -> LevelChange?
}

enum LevelChange {
    case up, down, none
}
```

---

## MVP Checklist

**Hour 1: Core mechanics**
- [ ] Project setup (Xcode, Swift 6)
- [ ] Hand comparison controller + tests
- [ ] Pot odds controller + tests
- [ ] Progress tracking controller + tests
- [ ] Hand Recognition drill (Level 1 only)
- [ ] Pot Odds drill (Level 1 only)
- [ ] Home screen navigation
- [ ] iCloud save/load

**Out of scope for MVP:**
- ❌ Level 2/3 for either drill (add after MVP works)
- ❌ Animations/polish
- ❌ Sound effects
- ❌ Haptics
- ❌ Onboarding flow
- ❌ Settings screen

---

## Testing Requirements

**Controllers (must have tests):**
```swift
// HandComparisonControllerTests
func testTwoPairBeatsOnePair()
func testHigherTwoPairWins()
func testFlushBeatsStraight()
func testSameHandComparesKickers()

// PotOddsControllerTests
func testCalculatePotOdds()
func testIsProfitableCall()

// ProgressControllerTests
func testLevelUpAt80Percent()
func testLevelDownAt60Percent()
func testRollingWindowOf20Attempts()
```

**Views (no tests needed):**
- UI is throwaway
- Manual testing via simulator

---

## File Structure

```
PokerPractice/
├── Models/
│   ├── Hand.swift
│   ├── Card.swift
│   ├── DrillProgress.swift
├── Controllers/
│   ├── HandComparisonController.swift
│   ├── PotOddsController.swift
│   ├── ProgressController.swift
│   ├── StorageController.swift
├── Views/
│   ├── HomeView.swift
│   ├── HandRecognitionDrillView.swift
│   ├── PotOddsDrillView.swift
│   ├── Components/
│   │   ├── DrillCard.swift
│   │   ├── ChunkyButton.swift
│   │   ├── HandDisplay.swift
│   │   ├── FeedbackOverlay.swift
├── Tests/
│   ├── HandComparisonControllerTests.swift
│   ├── PotOddsControllerTests.swift
│   ├── ProgressControllerTests.swift
```

---

## Key Constraints

1. **No assumptions:** Ask before implementing ambiguous features
2. **TDD for controllers:** Write tests first, then implementation
3. **Throwaway UI:** Speed over polish, we'll refactor based on usage
4. **Refactor-friendly:** Keep concerns separated (MVC strict)
5. **iCloud first:** No local-only fallback needed for MVP

---

## Design System

**CRITICAL: Follow the design system guidelines exactly as specified.**

See: `design-system-guidelines.md` for complete specifications.

**Key constraint:** DO NOT improvise on colors, fonts, spacing, or components. The design system is intentionally restrictive to maintain speed and consistency during MVP development.

**Core principles:**
- Only approved colors from palette
- Only three font sizes (14, 20, 32pt)
- Only 8pt grid spacing (8, 16, 24, 32, 48)
- Sharp corners (no rounded edges)
- High contrast
- Monospaced font only

---

## Design Decisions

1. **Card display:** 4-color suit system (colorblind friendly)
   - Spades: Black `#000000`
   - Hearts: Red `#FF0000`
   - Diamonds: Blue `#0066FF`
   - Clubs: Green `#00AA00`

2. **Sound:** Skip for MVP (add later if needed)

3. **Wrong answer behavior:** Show correct answer with brief explanation
   - Show "Incorrect" overlay (red/pink)
   - Display one-sentence explanation: "Three of a Kind beats Two Pair"
   - Move to next question after 2 seconds (time to read)
   - Balances learning with drill speed

4. **Haptics:** Use as much as possible
   - Light impact on correct answer
   - Medium impact on incorrect answer
   - Notification feedback on level up/down

---

## Success Criteria

**MVP is done when:**
- ✅ User can complete one full Hand Recognition drill (20 reps)
- ✅ User can complete one full Pot Odds drill (20 reps)
- ✅ Progress saves to iCloud and persists across app restarts
- ✅ Level up/down works correctly based on accuracy
- ✅ All controller logic has passing tests
- ✅ App runs without crashes on iPhone simulator

**Not required for MVP:**
- Perfect UI
- All levels implemented
- Edge case handling
- Error states
- Loading states
