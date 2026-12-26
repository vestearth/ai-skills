---
name: ui-ux-design
description: Use when designing a new page, app screen, form or component, choosing a visual system, redesigning a flow, or improving UI hierarchy, usability or visual character where design choices remain open.
---

# UI/UX Design

## Use When

- A brief leaves decisions about what users see first, how they act, or how the interface looks.
- The user asks for a redesign, specific UX improvements, or a critique with design alternatives.
- Examples include “ออกแบบหน้าใหม่”, “ปรับ UX ให้จบในขั้นตอนเดียว” and “ทำให้หน้านี้ดูมีเอกลักษณ์ขึ้น”.

## Do Not Use When

- The goal is exact implementation of an approved frame, checking fidelity, or testing existing states, responsiveness or accessibility. Use `frontend-ui-review`.
- A runtime defect needs diagnosis first, the change is nonvisual, or the task only concerns installing design tools.
- A project-specific design skill already settles the question. Use this skill only for remaining decisions.

## Goal

Give the intended audience a clear next step and a visual hierarchy grounded in the product. Deliver the requested proposal, critique or working UI even when all three reference skills are absent.

## Required Inputs

- Target surface, audience, main task, constraints and requested deliverable. Infer low-risk gaps from the brief and state consequential assumptions.
- Available evidence such as approved frames, real content and assets, product and design notes, neighboring screens, tokens, components and the actual stack. A missing design document alone says nothing about creative freedom.

## Process

1. Set scope. For new work, identify what is open. For refinement, keep the identity and change only the requested friction. For redesign, identify what may change and preserve facts, routes, controls, data and behavior outside that scope. Keep a critique or plan read-only.
2. Name the user's task and success signal. Sketch the shortest path from entry through action to feedback and recovery. Decide what must remain visible on a small screen.
3. Select relevant references below. For every selected row, apply the built-in guidance even if the optional skill cannot run. Skip decisions already settled by the brief or project.
4. Resolve conflicts in favor of explicit requirements, approved artifacts and the project's actual patterns, in that order. Keep accessibility and working interactions intact. Surface material conflicts. Deliver one coherent direction unless alternatives were requested.
5. Check the result at the level the deliverable allows. For a plan, walk the path with representative content and specify acceptance checks. Include one observable check for the actual language, such as whether Thai vowel and tone marks remain visible when a long label wraps at the narrowest supported width. For code, inspect the rendered result at narrow and wide sizes, exercise the main action and a failure path, and run relevant project checks. Use `frontend-ui-review` for detailed fidelity checks when available.

### Optional references

Use the session's skill catalog. Open only matching skills by name and consult the indicated capability. If explicitly requested, prioritize that reference within its supported scope. Combine rows only for distinct open questions. A new public page may need all three. A single error message rarely does.

| Open decision | Reference to use when available | Built-in guidance |
| --- | --- | --- |
| Which pattern, palette, type, chart or interaction suits the product and platform? | **UI UX Pro Max** (`ui-ux-pro-max`). Use design-system search for a new system, one domain for a specific question, stack guidance only for a detected stack. Check match quality. | Apply **System** below. |
| Where does the flow confuse users, feel noisy or break under real usage? | **Impeccable** (`impeccable`). Choose one relevant playbook such as shape, critique, polish, clarify, adapt or harden. | Apply **Flow and finish** below. |
| What makes a new website or page specific to its subject when composition is open? | **Hallmark** (`hallmark`). Consult its composition and material guidance. On an existing design use Hallmark only for an explicitly named Hallmark redesign or audit. | Apply **Composition** below within the allowed scope. |

If a reference is missing, incompatible, fails, or returns no relevant result, continue with that row locally. Other rows remain usable. No installation, network access, helper script or generated file is required. Consult references as advice. Do not inherit setup prompts, project writes, branding stamps, uploads or unrelated workflow steps. Distinguish actual lookups from local reasoning.

### System

- Start with the closest production component. Reuse its tokens for text, surface, accent, focus and status. Without an existing system, pick a readable body face with language coverage, distinguish headings and labels by role, and use a consistent spacing scale. Keep related items closer than separate groups.
- Reserve the strongest contrast for what users need to find first. Check foreground and background pairs in each supported theme, including errors and focus. Pair color with a label or shape. Test real strings, including Thai marks and long labels where relevant.
- Choose the display by the question. Use aligned rows with units for exact comparisons, bars for ranking and a time axis for trends. Provide a readable text equivalent.

### Flow and finish

- For a tool, prioritize scanning and frequent actions. For a decision page, put evidence near the action. For reading, order headings and limit line length. For a showcase, let the work occupy the most space.
- Trace relevant loading, empty, validation, pending, success and failure states. Explain what happened and how to recover. Retain valid input and avoid duplicate submissions.
- Check semantic controls, labels, keyboard order, visible focus, contrast, touch access, zoom and wrapping. Keep motion purposeful and respect reduced motion. Fix overflow at its source.
- On a crowded screen, demote secondary actions before shrinking labels. For example, keep the failed payment, its reason and the recovery action together. Move technical details behind a disclosure and check that users can still reach them.

### Composition

Inventory real assets and claims. Choose one focal point that helps the main task, then order sections by the questions users need answered. Remove interchangeable filler. If another product's name could replace this one unchanged, use a more specific artifact or interaction. A rehearsal room page could lead with an actual availability grid and a booking action. Without availability data, show the supplied room details and a truthful way to inquire.

## Output Format

- Deliver the requested artifact first. Explain the key choice in terms of the user's task and what was preserved.
- For critique, pair each observed problem with its effect, the smallest proposed change and how to check it.
- State relevant references actually used or local fallback, checks performed, and any material assumptions or unverified states.

## Anti-patterns

- Running three full workflows for every UI task or making an optional dependency a blocker.
- Replacing a working design system during polish or applying marketing layouts to task-heavy screens.
- Inventing testimonials, metrics, partner logos or working controls to fill a layout.
- Claiming a database match, rendered result or accessibility pass without evidence.
