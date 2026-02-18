# UI Definition of Done Checklist

**Purpose**: Quality gates for UI component/feature development. Use this before marking any UI work as "done".

---

## Visual Design

### Layout & Spacing

- [ ] Component matches design mockup/specification
- [ ] Spacing is consistent with design system
- [ ] Alignment is correct (left, center, right as intended)
- [ ] No layout jank or jumps (content doesn't shift during load)

### Typography

- [ ] Font family matches design system
- [ ] Font sizes correct for all text elements
- [ ] Font weights correct (regular, medium, bold)
- [ ] Line height appropriate for readability
- [ ] Text truncation handled (ellipsis for overflow)

### Colors & Theming

- [ ] Colors match design system palette
- [ ] Sufficient contrast for readability (WCAG AA minimum)
- [ ] Dark mode supported (if project has dark mode)
- [ ] Hover/active/focus states styled correctly

### Visual Polish

- [ ] No visual glitches or artifacts
- [ ] Borders and shadows match design
- [ ] Icons aligned and sized appropriately
- [ ] Loading states look good (spinners, skeletons, etc.)

---

## Responsiveness

### Breakpoints

- [ ] Tested on mobile (320px-480px)
- [ ] Tested on tablet (481px-768px)
- [ ] Tested on desktop (769px+)
- [ ] Tested on large screens (1920px+)

### Responsive Behavior

- [ ] Layout adapts appropriately at all breakpoints
- [ ] No horizontal scrolling (unless intentional)
- [ ] Touch targets are 44px minimum on mobile (WCAG)
- [ ] Text is readable without zooming on mobile

### Images & Media

- [ ] Images scale correctly (no distortion)
- [ ] Responsive images used (srcset or similar)
- [ ] Images optimized (WebP, compressed)
- [ ] Loading="lazy" for below-fold images

---

## Functionality

### Core Features

- [ ] All interactive elements work as expected
- [ ] Form submission works correctly
- [ ] Form validation provides clear feedback
- [ ] Success/error states display correctly

### Edge Cases

- [ ] Empty states handled gracefully (no data)
- [ ] Error states handled (API failure, network error)
- [ ] Loading states shown during async operations
- [ ] Long text doesn't break layout (text wrapping)
- [ ] Special characters handled (emoji, accents, etc.)

### Data Handling

- [ ] Inputs sanitized before submission
- [ ] Client-side validation implemented (UX)
- [ ] Server-side validation confirmed (security)
- [ ] Optimistic updates work correctly (if applicable)

---

## Accessibility (a11y)

### Keyboard Navigation

- [ ] All interactive elements keyboard-accessible
- [ ] Tab order is logical
- [ ] Focus indicators visible
- [ ] Escape key closes modals/dropdowns
- [ ] Enter/Space activates buttons/links

### Screen Readers

- [ ] All images have alt text (descriptive, not "image")
- [ ] Form inputs have proper labels (not just placeholders)
- [ ] ARIA labels used where needed
- [ ] Heading hierarchy correct (h1 → h2 → h3)
- [ ] Tested with screen reader (preferably NVDA or JAWS)

### Color & Contrast

- [ ] Text contrast ratio ≥ 4.5:1 (WCAG AA)
- [ ] Information not conveyed by color alone
- [ ] Focus indicators have 3:1 contrast

### Other a11y

- [ ] No autoplay videos/audio (or user control provided)
- [ ] No flashing content (seizure risk)
- [ ] Landmarks used (nav, main, aside, footer)

---

## Performance

### Load Performance

- [ ] Initial render happens quickly (< 1s)
- [ ] No layout shift (CLS score good)
- [ ] Images optimized and lazy-loaded
- [ ] No render-blocking resources

### Runtime Performance

- [ ] Animations smooth (60 FPS)
- [ ] No janky scrolling
- [ ] No memory leaks (test with devtools profiler)
- [ ] Component re-renders optimized (React.memo, useMemo, etc.)

### Bundle Impact

- [ ] Component doesn't bloat bundle significantly
- [ ] Heavy libraries are code-split if possible
- [ ] Unused code removed

---

## Browser Compatibility

### Tested On

- [ ] Chrome/Edge (latest)
- [ ] Firefox (latest)
- [ ] Safari (latest) — especially iOS Safari
- [ ] Tested on real mobile device (not just devtools emulator)

### Polyfills & Fallbacks

- [ ] Modern CSS features have fallbacks (or polyfills)
- [ ] JavaScript features supported in target browsers
- [ ] Graceful degradation if feature unavailable

---

## Code Quality

### Component Structure

- [ ] Component follows project patterns
- [ ] Props are well-typed (TypeScript) or documented
- [ ] Component is reusable (not overly specific)
- [ ] No prop drilling (state lifted appropriately)

### State Management

- [ ] State in appropriate scope (local vs global)
- [ ] No unnecessary re-renders
- [ ] State updates are batched where possible

### Code Cleanliness

- [ ] No linter errors
- [ ] No console.log statements (or justified)
- [ ] No commented-out code (remove or document why)
- [ ] No hardcoded strings (use constants or i18n)

---

## Testing

### Automated Tests

- [ ] Component unit tests written
- [ ] User interactions tested (click, input, etc.)
- [ ] Edge cases tested (empty, error states)
- [ ] Test coverage >80% for critical components

### Visual Regression (if applicable)

- [ ] Screenshot tests pass (Percy, Chromatic, etc.)
- [ ] Or manual visual verification completed

### Manual Testing

- [ ] Tested happy path
- [ ] Tested error cases
- [ ] Tested with real data (not just mock data)

---

## User Experience

### Interaction Feedback

- [ ] User receives feedback for actions (button press, form submit)
- [ ] Loading indicators shown for async operations
- [ ] Success messages shown after successful actions
- [ ] Error messages are helpful and actionable

### Error Handling

- [ ] Errors don't crash the UI
- [ ] Error boundaries in place (React)
- [ ] Fallback UI for errors is helpful

### Usability

- [ ] Interface is intuitive (minimal learning curve)
- [ ] Primary actions are obvious and accessible
- [ ] Destructive actions have confirmation (delete, etc.)
- [ ] Undo available for destructive actions (if feasible)

---

## Documentation

### Code Documentation

- [ ] Complex logic is commented
- [ ] Props documented (JSDoc or similar)
- [ ] Usage examples in Storybook (if using)

### Component Library

- [ ] Component added to design system (if reusable)
- [ ] Variants documented
- [ ] Examples provided

---

## Deployment Readiness

### Assets

- [ ] All assets (images, fonts) included in build
- [ ] No broken asset links
- [ ] CDN URLs correct (if using CDN)

### Configuration

- [ ] Environment variables configured
- [ ] Feature flags set correctly
- [ ] Analytics tracking added (if required)

### Monitoring

- [ ] Error tracking configured (Sentry, etc.)
- [ ] Important user actions logged

---

## Checklist Summary

**Before marking UI work as done, confirm**:

- ✅ Visually matches design
- ✅ Responsive across all breakpoints
- ✅ Fully functional (happy path + edge cases)
- ✅ Accessible (keyboard, screen reader, color)
- ✅ Performant (fast load, smooth animations)
- ✅ Browser compatible
- ✅ Tested (automated + manual)
- ✅ Code quality standards met
- ✅ Good user experience
- ✅ Ready for deployment

**If ANY item unchecked → work is NOT done.**
