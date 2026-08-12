# Design Thinking Log - Registration Flow

## Understand
I identified the primary user as a candidate who wants to create an account quickly and continue to job search. Likely pain points are unclear password rules, duplicate email accounts, too many fields, weak mobile layouts, and errors that appear only after submission. Accessibility needs include visible labels, keyboard access, understandable errors, and adequate contrast.

## Explore
I considered a long single form, a two-step form, and social sign-in. For the assignment prototype I kept a short single-page form so the core registration task remains visible and easy to compare between web and mobile. Optional profile details are deferred until after account creation.

## Prototype
The low-fidelity Excalidraw-style sketch establishes hierarchy and field order. The higher-fidelity screen uses reusable input, button, card, navigation, and status patterns. Fields: full name, email, password, confirm password, location, and primary skill.

## Evaluate
I reviewed the flow against accessibility and Nielsen heuristics. Improvements included persistent labels instead of placeholder-only fields, visible password guidance, clear error space, a direct sign-in path, consistent primary actions, and a confirmation state after successful registration.

## AI Assist Review
A local-LLM-style draft suggested full name, email, password, confirm password, phone, date of birth, address, skills, resume, and consent. I retained only fields needed for account creation and early job matching. Phone, date of birth, full street address, and resume upload were removed from initial registration because they add friction or are unnecessary at this stage. Validation retained: required fields, valid email format, duplicate-email check, password minimum of 12 characters, matching confirmation, and clear inline errors.
