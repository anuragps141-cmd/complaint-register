# 📱 UI VISUAL REFERENCE & LAYOUTS

## COMPLETE HOME PAGE WIREFRAME

```
╔═════════════════════════════════════════════════════╗
║                    STATUS BAR                       ║
╠═════════════════════════════════════════════════════╣
║ Complaint Register  🔔₍₂₎        [Avatar ▼]         ║  AppBar
╠═════════════════════════════════════════════════════╣
║                                                     ║
║  ┌─────────────────────────────────────────────┐   ║
║  │ Welcome, John!            [Checked In ✓]    │   ║  Welcome
║  │ Engineering Department                       │   ║  Section
║  │ Dec 12, 2024              In: 09:30         │   ║
║  └─────────────────────────────────────────────┘   ║
║                                                     ║
║  ┌──────────────┐  ┌──────────────┐                ║
║  │ 📋       5   │  │ ⏳       2    │                ║  Summary
║  │ My           │  │ Pending      │                ║  Cards
║  │ Complaints   │  │              │                ║  (2x2)
║  └──────────────┘  └──────────────┘                ║
║  ┌──────────────┐  ┌──────────────┐                ║
║  │ ✅       3   │  │ 📅  Present  │                ║
║  │ Resolved     │  │ Today        │                ║
║  │              │  │              │                ║
║  └──────────────┘  └──────────────┘                ║
║                                                     ║
║  Quick Actions                                      ║  Quick
║  ┌──────────────┐  ┌──────────────┐                ║  Actions
║  │ ➕           │  │ ✓            │                ║  (2x2)
║  │ New          │  │ Mark         │                ║
║  │ Complaint    │  │ Attendance   │                ║
║  └──────────────┘  └──────────────┘                ║
║  ┌──────────────┐  ┌──────────────┐                ║
║  │ 📄           │  │ 👤           │                ║
║  │ View         │  │ My           │                ║
║  │ Complaints   │  │ Profile      │                ║
║  └──────────────┘  └──────────────┘                ║
║                                                     ║
║  ┌─────────────────────────────────────────────┐   ║
║  │ Attendance Check-in/out                     │   ║  Attendance
║  │ ┌───────────────────────────────────────┐   │   ║  Widget
║  │ │        🟢 Check In (Green)            │   │   ║
║  │ └───────────────────────────────────────┘   │   ║
║  └─────────────────────────────────────────────┘   ║
║                                                     ║
║  Recent Complaints                                  ║
║  ┌─────────────────────────────────────────────┐   ║  Complaints
║  │ WiFi Issue                      [Pending]   │   ║  List
║  │ IT & Infrastructure                         │   ║
║  │ No internet connection...                   │   ║
║  │ Dec 10, 2024                      [HIGH]   │   ║
║  └─────────────────────────────────────────────┘   ║
║  ┌─────────────────────────────────────────────┐   ║
║  │ Broken Chair                    [Resolved]  │   ║
║  │ Facilities                                  │   ║
║  │ Chair in meeting room B...                  │   ║
║  │ Dec 8, 2024                    [MEDIUM]    │   ║
║  └─────────────────────────────────────────────┘   ║
║                                                     ║
║  ⚙️ Settings    👤 Profile    ❓ Help              ║  Footer
║                                                     ║
╚═════════════════════════════════════════════════════╝
```

---

## WELCOME SECTION (Collapsed)

```
┌──────────────────────────────────────────┐
│ Welcome, John!           [Checked In ✓]  │
│ Engineering Department                    │
│ Dec 12, 2024             In: 09:30       │
└──────────────────────────────────────────┘
```

**Colors:**
- Background: Blue gradient (#2196F3 → #1565C0)
- Text: White
- Badge: Green (checked in) / Orange (not checked in)

---

## SUMMARY CARDS - EMPLOYEE VIEW

```
┌──────────────┐  ┌──────────────┐
│    📋        │  │      ⏳       │
│              │  │              │
│    5         │  │      2       │
│              │  │              │
│ My Comps     │  │ Pending      │
│ Complaints   │  │              │
└──────────────┘  └──────────────┘

┌──────────────┐  ┌──────────────┐
│    ✅        │  │      📅      │
│              │  │              │
│    3         │  │   Present    │
│              │  │              │
│ Resolved     │  │ Today's      │
│              │  │ Status       │
└──────────────┘  └──────────────┘
```

**Colors:**
- Purple: My Complaints
- Amber: Pending
- Green: Resolved
- Green/Red: Today's Status

---

## SUMMARY CARDS - ADMIN VIEW

```
┌──────────────┐  ┌──────────────┐
│    👥        │  │      📋      │
│              │  │              │
│    250       │  │      48      │
│              │  │              │
│ Total        │  │ Total        │
│ Employees    │  │ Complaints   │
└──────────────┘  └──────────────┘

┌──────────────┐  ┌──────────────┐
│    ⏳        │  │      👤      │
│              │  │              │
│    8         │  │      5       │
│              │  │              │
│ Pending      │  │ Today's      │
│              │  │ Absentees    │
└──────────────┘  └──────────────┘
```

---

## QUICK ACTIONS - EMPLOYEE VIEW

```
┌──────────────┐  ┌──────────────┐
│              │  │              │
│     ➕       │  │      ✓       │
│              │  │              │
│  New         │  │  Mark        │
│  Complaint   │  │  Attendance  │
└──────────────┘  └──────────────┘

┌──────────────┐  ┌──────────────┐
│              │  │              │
│     📄       │  │      👤      │
│              │  │              │
│  View        │  │  My          │
│  Complaints  │  │  Profile     │
└──────────────┘  └──────────────┘
```

---

## QUICK ACTIONS - ADMIN VIEW

```
┌──────────────┐  ┌──────────────┐
│              │  │              │
│     📊       │  │      👥      │
│              │  │              │
│  Reports     │  │  Employees   │
│              │  │              │
└──────────────┘  └──────────────┘

┌──────────────┐  ┌──────────────┐
│              │  │              │
│     🔍       │  │      ⚙️      │
│              │  │              │
│  Search      │  │  Settings    │
│  Employees   │  │              │
└──────────────┘  └──────────────┘
```

---

## ATTENDANCE WIDGET STATES

### State 1: Not Checked In
```
┌─────────────────────────────────┐
│ Attendance Check-in/out         │
│                                 │
│ ┌───────────────────────────┐   │
│ │  🔵 Check In              │   │
│ │  (Tap to check in)        │   │
│ └───────────────────────────┘   │
│                                 │
└─────────────────────────────────┘
```

### State 2: Checked In, Not Out
```
┌─────────────────────────────────┐
│ Attendance Check-in/out         │
│                                 │
│ ┌───────────────────────────┐   │
│ │  🔴 Check Out             │   │
│ │  (Tap to check out)       │   │
│ └───────────────────────────┘   │
│                                 │
└─────────────────────────────────┘
```

### State 3: Checked In & Out
```
┌─────────────────────────────────┐
│ Attendance Check-in/out         │
│                                 │
│ Check In: 09:30  →  Check Out   │
│ 17:45                           │
│ (Complete - Read only)          │
│                                 │
└─────────────────────────────────┘
```

---

## COMPLAINT CARD LAYOUT

```
┌────────────────────────────────────┐
│ WiFi Issue              [Pending]   │
│ IT & Infrastructure                 │
│                                     │
│ No internet connection in meeting   │
│ room. Please fix ASAP.Affects       │
│                                     │
│ Dec 10, 2024            [HIGH]     │
└────────────────────────────────────┘

┌────────────────────────────────────┐
│ Title (max 1 line)    [Status]      │
│ Category (small gray text)          │
│                                     │
│ Description (max 2 lines)...        │
│                                     │
│ Date                   [Priority]  │
└────────────────────────────────────┘
```

**Status Badge Colors:**
- Pending: Amber background with Amber text
- In-Progress: Blue background with Blue text
- Resolved: Green background with Green text
- Rejected: Red background with Red text

**Priority Badge:**
- High: Red background with Red text
- Medium/Low: Blue background with Blue text

---

## PROFILE MENU

```
┌────────────────────────────┐
│                            │
│      ┌────────────┐        │
│      │ ⭕ JD      │        │
│      │  John Doe  │        │
│      │ john@...   │        │
│      └────────────┘        │
│                            │
│ ┌──────────────────────┐   │
│ │ 👤 View Profile      │   │
│ └──────────────────────┘   │
│ ┌──────────────────────┐   │
│ │ ⚙️  Settings         │   │
│ └──────────────────────┘   │
│ ┌──────────────────────┐   │
│ │ 🚪 Logout           │   │
│ └──────────────────────┘   │
│                            │
└────────────────────────────┘
```

---

## COLOR REFERENCE GUIDE

### Status Colors
```
Pending:       ■■■■■  #FFC107 (Amber)
In-Progress:   ■■■■■  #2196F3 (Blue)
Resolved:      ■■■■■  #4CAF50 (Green)
Rejected:      ■■■■■  #F44336 (Red)
```

### Priority Colors
```
High:          ■■■■■  #F44336 (Red)
Medium:        ■■■■■  #FF9800 (Orange)
Low:           ■■■■■  #2196F3 (Blue)
```

### Action Colors
```
New Complaint: ■■■■■  #2196F3 (Blue)
Check-in:      ■■■■■  #4CAF50 (Green)
Check-out:     ■■■■■  #F44336 (Red)
View:          ■■■■■  #FF9800 (Orange)
Profile:       ■■■■■  #9C27B0 (Purple)
```

---

## RESPONSIVE BREAKPOINTS

### Mobile (360-599dp)
```
Layout: Single column, full width
Cards: 2x2 grid (100% width per row)
AppBar: Standard height (56dp)
Buttons: Full width (100%)
Padding: 16dp sides
```

### Tablet (600-839dp)
```
Layout: Two columns where applicable
Cards: 2x2 grid (50% width each)
AppBar: Standard height + space
Buttons: 48% width each
Padding: 24dp sides
```

### Large (840dp+)
```
Layout: Three columns where applicable
Cards: 2x2 or 3x3 grid
AppBar: Extended height option
Buttons: Expanded with more spacing
Padding: 32dp sides
```

---

## ANIMATION & TRANSITIONS

### Card Animations
```
On Load: Fade in + Slide up (200ms ease-out)
On Error: Shake (100ms ease-in-out)
On Success: Pulse (300ms ease-in-out)
```

### Button Interactions
```
On Tap: Ink splash (300ms)
On Hover: Elevation increase
On Disabled: Opacity 0.5
```

### List Animations
```
Item Add: Slide in from bottom (200ms)
Item Remove: Fade out (150ms)
Item Update: Subtle highlight (100ms)
```

---

## SPACING & PADDING GUIDE

```
┌──────────────────────────────────────┐
│ [16dp]                               │
│       ┌────────────────────────┐     │
│       │  Content Area          │     │
│       │  [Padding varies]      │     │
│       └────────────────────────┘     │
│                  [16dp gap]          │
│       ┌────────────────────────┐     │
│       │  Content Area          │     │
│       └────────────────────────┘     │
│ [16dp]                               │
└──────────────────────────────────────┘

Vertical spacing:
- Between major sections: 24dp
- Between cards: 12-16dp
- Between elements within card: 8-12dp

Horizontal spacing:
- Page padding: 16dp
- Card padding: 12-16dp
- Element gap: 8dp
```

---

## EMPTY STATES

### No Complaints
```
┌────────────────────────────────┐
│                                │
│           📭                   │
│                                │
│      No complaints yet         │
│   Start by filing a complaint  │
│                                │
│  [File New Complaint Button]   │
│                                │
└────────────────────────────────┘
```

### Loading State
```
┌────────────────────────────────┐
│                                │
│      ⟳ Loading...             │
│                                │
│   Please wait while we fetch   │
│   your data...                 │
│                                │
└────────────────────────────────┘
```

### Error State
```
┌────────────────────────────────┐
│                                │
│         ⚠️  Error              │
│                                │
│   Failed to load data.         │
│   Please try again.            │
│                                │
│  [Retry Button]               │
│                                │
└────────────────────────────────┘
```

