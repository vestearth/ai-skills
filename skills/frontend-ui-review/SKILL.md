---
name: frontend-ui-review
description: Use when implementing an approved frontend design or reviewing rendered UI against Figma, production components, responsive breakpoints, localized text, interaction states, accessibility requirements or a visual baseline.
---

# Frontend UI Review

## Use When

- Implementing a Figma frame or design-system component in frontend code.
- Reviewing whether a page matches its approved visual and interaction intent.
- Checking UI consistency, component reuse, responsive behavior, or state coverage.
- A rendered page looks inconsistent, clips translated text, loses focus or appears to have regressed.

## Do Not Use When

- The task is pure backend, API, data, or infrastructure work.
- The root cause is an unknown runtime bug; use `debugging` first.
- The task is general code correctness or merge readiness without a UI concern;
  use `code-review`.
- The user asks to create or edit a Figma file; use the applicable Figma skill.
- The user wants a new visual direction or a redesigned flow. Use
  `ui-ux-design` for open choices and return here to check the implementation.
- A project-specific design skill owns creative direction; use it for design
  generation and this skill for implementation fidelity and review.

## Goal

Produce frontend code that follows the approved design intent, reuses the
project's implementation system, covers real UI states, and is verified in the
rendered application without introducing an unrequested visual direction.

## Required Inputs

- The user request and target route, page, component, or rendered preview.
- The exact Figma file/frame/node or other approved design artifact when one is
  part of the task.
- Project design guidance such as `DESIGN.md`, `AGENTS.md`, tokens, theme
  configuration, and existing production components.
- The framework-native component library and current dependency manifest.
- For comparisons, the baseline and candidate, viewport, content, locale,
  theme, user role and UI state where known.
- Available lint, typecheck, build, test, browser, screenshot, or accessibility
  checks.

## Process

1. Respect the requested scope. Keep a review read-only. For implementation,
   change only what the approved intent requires. Resolve evidence in order:
   - explicit user or product requirement;
   - exact approved Figma frame/node;
   - existing production components, tokens, and interaction patterns;
   - project design documentation;
   - framework-native component library;
   - external design heuristics or detector suggestions.
2. Read the target implementation and closest existing components before
   creating files, components, tokens, or dependencies.
3. Compare the design and render. Map layout, hierarchy, spacing, typography,
   color, content and controls to their components and tokens. Quote expected
   and actual values when measured. Preserve matching details. For visual
   regression, pair the same route, viewport, zoom, locale, theme, role,
   **content/data** and UI state across versions. Wait for fonts and images
   to settle. If these differ, describe the visible delta and request or
   capture a matched pair before attributing it to a release.
4. Exercise the affected paths using the checks below. Distinguish supplied
   observations, checks you ran and checks still needed. Missing evidence
   leaves a state unverified. It does not prove a defect.
5. Rank confirmed findings by user impact and available workarounds. Use
   the project's scale when defined, otherwise use the levels below.
6. Implement or recommend the smallest change that preserves project patterns.
   If the approved design and production system conflict, surface the conflict
   instead of silently redesigning either side.
7. When implementing a fix, reproduce it first, capture a focused failing
   regression test or name the blocker, then repeat the same check after the
   fix. Run relevant project tests, lint, typecheck and build. A build covers
   compilation. A screenshot covers visible details at the captured size and
   state. Verify actions in a browser or interaction test, and screen reader
   behavior with the relevant assistive technology. For review only, specify
   a reproducible retest for each finding.
8. Record any assumption caused by a missing Figma state or unspecified
   behavior. Infer minimally; ask only when the decision would materially alter
   the product experience.

### Checks by risk

- **Responsive layout** — Inspect supported narrow and wide sizes. Around a
  changed breakpoint, check one CSS pixel below, at and above the threshold.
  Check wrapping, overflow, sticky elements, reachable controls and actual
  taps. Avoid hiding overflow to conceal clipped content.
- **Language** — Use the real label, a long translation and enlarged text
  (for example 200% zoom). In Thai, inspect vowels and tone marks on every
  wrapped line at the failing width and a known good width. Check loaded
  font metrics, line height and container constraints before naming a cause.
- **Interaction and accessibility** — Check semantics, labels, contrast,
  reduced motion, target size, visible focus, keyboard order and activation.
  Give hover actions a keyboard and touch path with a way to dismiss them.
  For modals, check focus entry, Tab and Shift+Tab containment, Escape when
  dismissible, and return to the opener or a logical successor.
- **States** — Follow the actual contract. Separate loading, successful data,
  successful empty, permission denied and recoverable error. Exercise validation,
  disabled and pending actions, duplicate submission protection, error
  announcements, retained input, retry and success. Include hover, focus and
  selected states where relevant. Use controlled test data for side effects.

### Severity

| Level | User impact |
| --- | --- |
| Blocker | A required journey cannot be completed safely and no viable workaround exists. |
| High | A core action is inaccessible or severely impaired for affected users with only a costly alternative. |
| Medium | A usable alternative exists but the defect causes avoidable effort or rework. |
| Low | Cosmetic deviation with no observed usability impact. |

Judge the path available to the affected user. A mouse-only fallback cannot
resolve a keyboard barrier. Keep unknowns separate from severity.

## Output Format

- Lead with the most consequential finding or the bounded review result.
- For each finding give severity, location and conditions, expected versus
  observed behavior, user impact, smallest correction and retest.
- Cite the evidence and state what passed, failed or remains unverified.
  Include unresolved design conflicts and assumptions. Omit unrelated checks.

## Anti-patterns

- Treating Figma-generated code or an external skill as implementation truth.
- Redesigning the screen, palette, radius, shadow, typography, or motion without
  explicit authority.
- Adding a second component system when the project already has an adequate one.
- Creating a component or token before checking existing production patterns.
- Allowing an anti-slop detector to override intentional brand decisions.
- Claiming visual fidelity from source inspection alone without checking the
  rendered UI when a preview can be run.
