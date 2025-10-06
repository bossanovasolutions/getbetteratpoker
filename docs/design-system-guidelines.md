# Poker Practice App - Design System (STRICT)

## RULES FOR IMPLEMENTATION

**DO NOT improvise on these guidelines.**  
**DO NOT add colors, fonts, or spacing values not listed here.**  
**DO NOT create new component variants without explicit approval.**

This is a constrained design system. The constraints are intentional. Work within them.

---

## Color Palette (COMPLETE - DO NOT ADD MORE)

### Core Colors
```swift
extension Color {
    // Background
    static let appBackground = Color(hex: "0A0E27")
    
    // Primary Actions
    static let appPrimary = Color(hex: "00F0FF")      // Bright cyan
    
    // Feedback States
    static let appSuccess = Color(hex: "39FF14")      // Neon green
    static let appError = Color(hex: "FF006E")        // Hot pink
    
    // Text
    static let appTextPrimary = Color.white           // #FFFFFF
    static let appTextSecondary = Color(hex: "8B92A8") // Gray
    
    // Card Suits (Colorblind Friendly)
    static let suitSpades = Color.black               // #000000
    static let suitHearts = Color(hex: "FF0000")      // Red
    static let suitDiamonds = Color(hex: "0066FF")    // Blue
    static let suitClubs = Color(hex: "00AA00")       // Green
}

// Helper for hex colors
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6: // RGB
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
```

**USAGE RULES:**
- Use `appBackground` for all screen backgrounds
- Use `appPrimary` for all interactive elements (buttons, selected states)
- Use `appSuccess` ONLY for correct answers
- Use `appError` ONLY for incorrect answers
- Use `appTextPrimary` for all primary text
- Use `appTextSecondary` ONLY for secondary/meta information
- Use suit colors ONLY for card suit symbols
- **DO NOT** create intermediate shades, tints, or variations

---

## Typography (COMPLETE - DO NOT ADD MORE)

### Font Family
**Only one font:** SF Mono (system monospaced)

```swift
// DO NOT use any other fonts
.font(.system(size: [SIZE], design: .monospaced))
```

### Font Sizes (ONLY THESE THREE)
```swift
enum AppFontSize {
    static let body: CGFloat = 14      // Default text, labels
    static let header: CGFloat = 20    // Screen titles, drill names
    static let content: CGFloat = 32   // Cards, numbers in drills
}
```

**USAGE RULES:**
- Body (14pt): All standard UI text, buttons, labels, explanations
- Header (20pt): Screen titles, drill card titles on home screen
- Content (32pt): Poker cards, pot/bet amounts, anything the user needs to read quickly during a drill
- **DO NOT** use custom sizes
- **DO NOT** use bold, italic, or other weights (monospace only)

---

## Spacing (8PT GRID - STRICT)

### Only These Values Are Allowed
```swift
enum AppSpacing {
    static let xs: CGFloat = 8
    static let sm: CGFloat = 16
    static let md: CGFloat = 24
    static let lg: CGFloat = 32
    static let xl: CGFloat = 48
}
```

**USAGE RULES:**
- Use `.padding(AppSpacing.sm)` not `.padding(16)`
- All margins, padding, gaps must use these values
- **DO NOT** use arbitrary values like 12, 20, 28, etc.
- **DO NOT** compound spacing (e.g., don't do `AppSpacing.sm + 4`)

### Common Patterns
```swift
// Card padding
.padding(AppSpacing.md)

// Screen edge padding
.padding(.horizontal, AppSpacing.sm)
.padding(.vertical, AppSpacing.md)

// Spacing between elements
VStack(spacing: AppSpacing.sm) { ... }
HStack(spacing: AppSpacing.xs) { ... }

// Component internal spacing
.padding(.all, AppSpacing.sm)
```

---

## Component Specifications

### 1. ChunkyButton
**Purpose:** All interactive buttons in the app

```swift
struct ChunkyButton: View {
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: AppFontSize.body, design: .monospaced))
                .foregroundColor(.appTextPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: 56) // Fixed height, minimum 44pt for tap target
                .background(Color.appPrimary)
                .cornerRadius(0) // Sharp corners (arcade style)
                .overlay(
                    RoundedRectangle(cornerRadius: 0)
                        .stroke(Color.appTextPrimary, lineWidth: 2)
                )
        }
        .padding(.horizontal, AppSpacing.sm)
    }
}
```

**RULES:**
- Height is always 56pt
- Background is always `appPrimary`
- Border is always 2pt white
- No rounded corners (sharp edges for arcade feel)
- Text is always `body` size
- **DO NOT** create size variants
- **DO NOT** create color variants

### 2. DrillCard (Home Screen)
**Purpose:** Navigate to a specific drill

```swift
struct DrillCard: View {
    let title: String
    let level: Int
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: AppSpacing.sm) {
                Text(title)
                    .font(.system(size: AppFontSize.header, design: .monospaced))
                    .foregroundColor(.appTextPrimary)
                
                Text("Level \(level)")
                    .font(.system(size: AppFontSize.body, design: .monospaced))
                    .foregroundColor(.appTextSecondary)
            }
            .frame(maxWidth: .infinity)
            .padding(AppSpacing.md)
            .background(Color.appPrimary.opacity(0.1))
            .overlay(
                RoundedRectangle(cornerRadius: 0)
                    .stroke(Color.appPrimary, lineWidth: 2)
            )
        }
        .padding(.horizontal, AppSpacing.sm)
    }
}
```

**RULES:**
- Background is always `appPrimary` at 10% opacity
- Border is always 2pt `appPrimary`
- No rounded corners
- Title is `header` size
- Level is `body` size with `appTextSecondary` color
- **DO NOT** add icons (not in MVP)

### 3. PlayingCard
**Purpose:** Display a single poker card

```swift
struct PlayingCard: View {
    let card: Card
    
    var body: some View {
        VStack(spacing: AppSpacing.xs) {
            Text(card.rankSymbol)
                .font(.system(size: AppFontSize.content, design: .monospaced))
                .foregroundColor(.appTextPrimary)
            
            Text(card.suit.rawValue)
                .font(.system(size: AppFontSize.content, design: .monospaced))
                .foregroundColor(card.suit.color)
        }
        .frame(width: 80, height: 120) // Fixed card size
        .background(Color.white)
        .overlay(
            RoundedRectangle(cornerRadius: 0)
                .stroke(Color.appTextSecondary, lineWidth: 1)
        )
    }
}
```

**RULES:**
- Card size is always 80x120pt
- Background is always white (card stock)
- Rank symbol is always `content` size, `appTextPrimary` color
- Suit symbol is always `content` size, uses suit color
- Border is 1pt `appTextSecondary`
- No rounded corners
- **DO NOT** change dimensions
- **DO NOT** add card back designs

### 4. FeedbackOverlay
**Purpose:** Show correct/incorrect feedback

```swift
struct FeedbackOverlay: View {
    let isCorrect: Bool
    let explanation: String?
    
    var body: some View {
        VStack(spacing: AppSpacing.sm) {
            Text(isCorrect ? "Correct!" : "Incorrect")
                .font(.system(size: AppFontSize.header, design: .monospaced))
                .foregroundColor(.appTextPrimary)
            
            if let explanation = explanation {
                Text(explanation)
                    .font(.system(size: AppFontSize.body, design: .monospaced))
                    .foregroundColor(.appTextPrimary)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(AppSpacing.md)
        .background(isCorrect ? Color.appSuccess : Color.appError)
        .overlay(
            RoundedRectangle(cornerRadius: 0)
                .stroke(Color.appTextPrimary, lineWidth: 2)
        )
    }
}
```

**RULES:**
- Background is `appSuccess` for correct, `appError` for incorrect
- Border is always 2pt white
- No rounded corners
- Title is `header` size
- Explanation (if present) is `body` size
- **DO NOT** add animations to this component (handled by view layer)

### 5. ProgressBar
**Purpose:** Show drill progress (accuracy %)

```swift
struct ProgressBar: View {
    let progress: Double // 0.0 to 1.0
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                // Background
                Rectangle()
                    .fill(Color.appTextSecondary.opacity(0.3))
                    .frame(height: 8)
                
                // Fill
                Rectangle()
                    .fill(Color.appPrimary)
                    .frame(width: geometry.size.width * progress, height: 8)
            }
        }
        .frame(height: 8)
    }
}
```

**RULES:**
- Height is always 8pt
- Background is `appTextSecondary` at 30% opacity
- Fill is `appPrimary`
- **DO NOT** add segments/ticks
- **DO NOT** add labels inside the bar

---

## Layout Rules

### Screen Structure (EVERY SCREEN)
```swift
struct ExampleView: View {
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack(spacing: AppSpacing.md) {
                // Content here
            }
            .frame(maxWidth: 600) // Max width constraint
            .padding(.horizontal, AppSpacing.sm)
            .padding(.vertical, AppSpacing.md)
        }
    }
}
```

**RULES:**
- Background is always `appBackground` with `ignoresSafeArea()`
- Content is always in a `VStack` with `AppSpacing.md` spacing
- Max width is always 600pt (readable on iPad)
- Horizontal padding is always `AppSpacing.sm`
- Vertical padding is always `AppSpacing.md`
- **DO NOT** use `ScrollView` unless content exceeds screen height
- **DO NOT** use `HStack` for main layout (vertical stacking only)

### Alignment
- All content is center-aligned: `.frame(maxWidth: .infinity, alignment: .center)`
- **DO NOT** left-align or right-align content

### Tap Targets
- Minimum height: 44pt (iOS accessibility standard)
- Minimum width: 44pt
- **DO NOT** make buttons smaller than this

---

## Haptic Feedback

### When to Use
```swift
// Correct answer
let generator = UIImpactFeedbackGenerator(style: .light)
generator.impactOccurred()

// Incorrect answer
let generator = UIImpactFeedbackGenerator(style: .medium)
generator.impactOccurred()

// Level up/down
let generator = UINotificationFeedbackGenerator()
generator.notificationOccurred(.success) // level up
generator.notificationOccurred(.warning) // level down
```

**RULES:**
- Light impact: correct answers only
- Medium impact: incorrect answers only
- Notification success: level up only
- Notification warning: level down only
- **DO NOT** use haptics for navigation or UI interactions

---

## What is NOT Allowed

**DO NOT add:**
- ❌ Custom animations (simple transitions only)
- ❌ Gradients
- ❌ Shadows
- ❌ Rounded corners (arcade style = sharp edges)
- ❌ Icons or images (text/symbols only)
- ❌ Custom fonts
- ❌ Sound effects
- ❌ Particle effects
- ❌ Blur effects
- ❌ Transparency except where explicitly specified

**DO NOT create:**
- ❌ Alternative color schemes
- ❌ Dark/light mode variants (always dark)
- ❌ Component size variants (sizes are fixed)
- ❌ Custom spacing values

---

## Validation Checklist

Before submitting UI code, verify:

- [ ] Only colors from the approved palette are used
- [ ] Only the three font sizes are used (14, 20, 32)
- [ ] All spacing uses the 8pt grid (8, 16, 24, 32, 48)
- [ ] All buttons are minimum 44pt tall
- [ ] All screens have `appBackground` as background
- [ ] All text uses `.monospaced` design
- [ ] No rounded corners anywhere
- [ ] No custom animations
- [ ] Haptics are used correctly (light/medium/notification)
- [ ] Max width is 600pt for content
- [ ] Content is center-aligned

---

## Philosophy

**Why these constraints?**

1. **Speed:** Limited options = faster decisions, faster implementation
2. **Consistency:** Can't go wrong if there's only one way to do it
3. **Accessibility:** High contrast, big text, clear tap targets
4. **Throwaway mindset:** Simple components are easy to replace later

**This is an MVP.** We're learning what works. The design system will evolve based on user feedback. For now, stay within the lines.

---

## Examples of Correct vs Incorrect Usage

### ✅ CORRECT
```swift
Text("Hand Recognition")
    .font(.system(size: AppFontSize.header, design: .monospaced))
    .foregroundColor(.appTextPrimary)
    .padding(AppSpacing.md)
```

### ❌ INCORRECT
```swift
Text("Hand Recognition")
    .font(.system(size: 18, weight: .bold)) // Wrong size, wrong weight
    .foregroundColor(.blue) // Wrong color
    .padding(20) // Wrong spacing
    .cornerRadius(8) // No rounded corners allowed
```

---

## When in Doubt

**Ask before:**
- Adding a new component
- Using a spacing value not in the list
- Adding visual effects
- Creating color variations

**Don't improvise. Follow the system.**
