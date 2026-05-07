# Design System

## Theme

Light. Scene: a 28-year-old Egyptian software engineer on their couch after work, warm living room light, phone in hand, checking how much salary is left. Calm, warm ambient, quick glance. Light theme with warm tints.

Dark theme: follows system preference. Inverts to warm dark surfaces, not cold blue-black.

## Color Palette

Strategy: **Restrained.** Tinted warm neutrals + single muted accent ≤10%.

Avoid the finance-reflex palette (navy + gold). Avoid the second-order reflex (terminal-dark, editorial-typographic). Use warm charcoal as primary and muted copper as accent for a calm, premium feel.

### Light Mode

| Role | Hex | Usage |
|------|-----|-------|
| Primary | `#2C3339` | Headers, active nav, primary buttons, key UI anchors |
| Primary Light | `#3D4852` | Hover states, secondary emphasis |
| Primary Dark | `#1A2028` | Pressed states |
| Accent | `#C08552` | CTAs, active indicators, progress, links (≤10% of surface) |
| Accent Muted | `#D4A574` | Accent backgrounds at 10% opacity |
| Background | `#F6F4F1` | Scaffold background, warm stone |
| Surface | `#FDFBF8` | Cards, sheets, elevated surfaces |
| Text Primary | `#1A1D20` | Body text, headings |
| Text Secondary | `#6D7580` | Labels, captions, timestamps |
| Success | `#5A9E6F` | Income, positive balance indicators |
| Error | `#C4554D` | Expense amounts, delete actions, validation errors |
| Info | `#5B8FA8` | Informational badges, links |
| Divider | `#E8E5E0` | Separators, borders |

### Dark Mode

| Role | Hex |
|------|-----|
| Primary | `#E8E4DF` | 
| Accent | `#D4A574` |
| Background | `#151718` |
| Surface | `#1E2022` |
| Text Primary | `#E8E4DF` |
| Text Secondary | `#8A8F96` |
| Divider | `#2A2D30` |

## Typography

**Family:** Plus Jakarta Sans (Google Fonts). Geometric, warm, modern. Avoids the IBM-equals-banking association. One family for everything.

| Role | Size | Weight | Letter Spacing |
|------|------|--------|----------------|
| Display (balance) | 32 | 700 | -0.5 |
| Heading 1 | 24 | 700 | -0.3 |
| Heading 2 | 20 | 600 | -0.2 |
| Title | 16 | 600 | 0 |
| Body | 14 | 400 | 0.1 |
| Caption | 12 | 500 | 0.2 |
| Overline | 11 | 600 | 0.8 |

Scale ratio: ~1.15 (tight, product-appropriate).

## Spacing

Base unit: 4px. Scale: 4, 8, 12, 16, 20, 24, 32, 40, 48, 64.

- Page padding: 20px (mobile), 32px (tablet+)
- Section gaps: 24-32px (varied for rhythm, not uniform)
- Card padding: 20px
- Inline element spacing: 8-12px

## Radius

| Element | Radius |
|---------|--------|
| Cards | 16px |
| Buttons | 12px |
| Chips/Pills | 20px (full round) |
| Input fields | 12px |
| Avatars | full circle |
| Bottom sheet | 24px top |

## Elevation

Minimal. Use background tint differentiation over shadows.

| Level | Usage | Shadow |
|-------|-------|--------|
| 0 | Flat elements | none |
| 1 | Cards, pills | `0 1px 3px rgba(0,0,0,0.04)` |
| 2 | Bottom nav, FAB | `0 4px 12px rgba(0,0,0,0.06)` |
| 3 | Modals, sheets | `0 8px 24px rgba(0,0,0,0.08)` |

## Motion

- Duration: 150-250ms for state transitions. No orchestrated sequences.
- Curve: `Curves.easeOutQuart` (expo-out family). No bounce, no elastic.
- Use: state changes, feedback, loading, reveal. Nothing decorative.
- Respect `MediaQuery.of(context).disableAnimations` for reduced motion.

## Components

### Balance Display
Clean typographic display. Large number, small currency symbol prefix, subtle label above. No skeuomorphic card, no gradients, no card-number patterns.

### Transaction Row
Category icon in tinted circle + name + date on left. Amount on right. Soft divider between items, not a bottom border per row.

### Income/Expense Summary
Two soft containers side by side. Icon + label + amount. Muted success/error tints on the icon backgrounds.

### Period Selector
Horizontal pill row. Selected = filled primary. Unselected = transparent with secondary text. Sentence case, not ALL CAPS.

### Empty States
Illustrative but minimal. Short heading + one-line description + primary CTA. No sad-face emojis, no "nothing here" text.

### Bottom Navigation
4 items. Subtle top border instead of heavy shadow. Selected = primary color fill. Unselected = secondary text color.
