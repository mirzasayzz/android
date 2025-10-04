# 🎨 AppleAI Pro – Premium Multi-Platform UI Enhancement Plan

## 1. Experience North Star
- Deliver a premium, cinematic experience that feels native on every platform while maintaining a unified brand identity.
- Emphasize clarity, elegance, and flow: interactions should feel confident, intentional, and effortless.
- Blend productivity and delight: quick access to power features with subtle motion and tactile feedback.

## 2. Visual Language
- **Brand Palette**: Deep charcoal backgrounds (#0F0F0F), twilight indigo accents (#6366F1), emerald highlights (#10B981), warm amber for warnings (#F59E0B).
- **Typography**: Inter (400/500/600/700). Introduce variable font sizing based on breakpoints (14–18pt body, 22–28pt titles).
- **Elevation**: Glassmorphic cards (blur + soft light border), shadow layers for depth, gradient glows for hero elements.
- **Iconography**: Duotone icons for AI models, stroked line icons for navigation, Lottie/Rive micro-animations for status indicators.
- **Texture**: Subtle noise overlays on hero areas, animated gradient orbs in backgrounds for liveliness.

## 3. Adaptive Layout Architecture
- **Breakpoints**: Already defined (mobile < 600, tablet 600–1024, desktop 1024–1440, large desktop > 1440).
- **Navigation**:
  - Mobile: Bottom navigation (3 tabs) + FAB quick command, slide-out command palette.
  - Tablet: Side rail with floating cards, overlay quick actions.
  - Desktop/Web: Persistent navigation sidebar with collapsible sections + top app bar + spotlight command palette.
- **Scaffolding**: Extend `AdaptiveScaffold` to include animated transitions between rail, drawer, and sidebar modes.
- **Spacing**: 8pt grid, 24pt section spacing on desktop, 16pt on mobile.

## 4. Core Screens & Premium Treatments
### 4.1 Home Dashboard
- Hero banner with animated gradient background, app stats, profile.
- AI model carousel with 3D tilt + glow matched to model brand color.
- Quick actions grid (New Chat, Prompt Library, Upload Doc, Compare Models) with micro-interactions.
- Recent activity timeline (cards with avatars, status tags, time ago).

### 4.2 Chat Workspace
- Collapsible sidebar (conversation list, prompt library, knowledge base).
- Main conversation area with staged entrance animations for messages (slide + fade), streaming pulse indicator.
- Context panel (AI model details, tone sliders, conversation settings) floating card with glassmorphic treatment.
- Bottom input bar with multi-line composer, attach button, slash commands, send button with progress animation.
- Desktop: Split-screen mode (two AI models side-by-side) with draggable divider.
- Mobile: bottom sheet for AI model settings, swipe gestures to switch conversations.

### 4.3 Prompt Library & Templates
- Card grid with thumbnail decals, categories, favorite badges.
- Dedicated preview panel with before/after examples.
- Drag-and-drop reordering (desktop), long-press reorder (mobile).

### 4.4 Settings & Preferences (current)
- Enhance with animated page transitions, progressive disclosure, snapshot preview of theme changes.

### 4.5 Command Palette
- Spotlight overlay (⌘K / Ctrl+K) with fuzzy search, grouped results, icon badges.
- Type-ahead animations, subtle parallax on background blur.

## 5. Animation & Motion System
- **Tokenization**:
  - `MotionTokens.fast` = 150ms (button taps, toggles)
  - `MotionTokens.medium` = 240ms (card transitions, list inserts)
  - `MotionTokens.slow` = 360ms (page transitions, overlays)
- **Streaming Indicator**: morphing dots + shimmer across message bubble.
- **Layout Transitions**: use `AnimatedSwitcher`, `PageTransitionSwitcher`, `AnimatedSize`.
- **Glassmorphism**: blur radius animate on hover/focus.
- **Feedback**: Haptics on mobile (medium for confirmations, light for toggles).
- **Reduced Motion Mode**: abide accessibility by replacing animations with fades.

## 6. Component Library Blueprint
| Component | Description | Notes |
|-----------|-------------|-------|
| `AiModelCard` | Animated card with brand glow, capability chips, configure button | 3D tilt on hover (desktop), pulse on selection |
| `ConversationListTile` | Avatar, snippet, status dot, unread badge | Slide reveal actions (pin/archive) |
| `MessageBubble` | Markdown support, code blocks with syntax highlight, inline attachments | Streaming cursor animation |
| `InputBar` | Multi-line composer, slash command hints, token usage indicator | Expand/collapse animation |
| `QuickActionTile` | Icon, label, accelerator | Press state = scale + shadow |
| `FloatingToolbar` | Desktop quick actions | Appears on selection with fade/scale |
| `AdaptiveNav` | Drawer/Rail/Sidebar | Animated morph between navigation types |

## 7. Multi-Platform Nuances
- **Desktop/Web**: Window chrome integration, keyboard shortcuts, drag & drop support, pointer hover states, high-density layouts.
- **Tablet**: Split-view support, drag gestures, responsive bottom sheet behaviors.
- **Mobile**: Bottom nav, larger touch targets, gesture-driven transitions, haptics.
- **Web**: PWA readiness, custom cursor tooltips, focus outline for keyboard users.

## 8. Accessibility & Performance
- Ensure 4.5:1 contrast ratio minimum.
- Support large text (up to 1.3x) without clipping.
- Reduced motion toggle (respect OS setting).
- Lazy load heavy elements, use `RepaintBoundary`, memoize expensive widgets.
- Precache hero images, use asset variants for retina/HiDPI.

## 9. Implementation Roadmap (6-Week Sprint)
### Week 1: UI Foundation & Theme Enhancements
- Implement motion token system + theme extensions.
- Build glassmorphic container + gradient primitives.
- Extend typography and spacing scales.

### Week 2: Navigation & Layout
- Upgrade `AdaptiveScaffold` with animated transitions.
- Build navigation rail/sidebar + bottom nav variations.
- Introduce command palette shell.

### Week 3: Dashboard Experience
- Implement hero banner, AI model carousel, quick action grid, activity timeline.
- Add skeleton loaders with shimmer animations.

### Week 4: Chat Workspace & Components
- Build message list with streaming animation.
- Create new input bar with attachments, slash commands.
- Add context panel + split-view layout.

### Week 5: Prompt Library & Command Palette
- Design prompt cards, library filters, preview panel.
- Implement command palette with search + keyboard support.

### Week 6: Polish, Accessibility, Performance
- Add Rive/Lottie animations (typing indicator, success, failure).
- Integrate haptic feedback, hover states, focus management.
- Optimize rendering, address accessibility audits.

## 10. Risk & Mitigation
- **Performance**: heavy animations → use optimized widgets, lazy loading.
- **Complexity**: multiple breakpoints → create shared design tokens/extensions.
- **Consistency**: unify animations via centralized motion manager.
- **Asset availability**: require AI brand SVGs/Lottie assets → prepare placeholders, coordinate asset handoff.

## 11. Tooling & Dependencies
- `rive` or `lottie` for micro-interactions.
- `go_router` (already planned) for structured navigation.
- `flutter_animate` for concise animation API.
- `responsive_framework` (optional) for breakpoint utilities.
- `universal_html` or `flutter_web_plugins` for PWA enhancements.

## 12. Success Criteria
- Unified visual identity across all platforms.
- Smooth, consistent animations even on lower hardware.
- Settings-driven personalization (themes, motion preferences).
- Positive UX metrics: first meaningful paint < 2s, interactive transitions < 120ms, 60fps maintained during animations.

---

**Next Action**: Begin Week 1 tasks – extend theming, define motion tokens, and craft foundational components.
