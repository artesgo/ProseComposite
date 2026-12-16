# 0012 — The app is Prose Composite; stored identifiers keep `voicestudio`

- **Status:** Accepted
- **Date:** 2026-12-15

## Context

The app shipped as **VoiceStudio Chat**, but "VoiceStudio" is also the name of the
separate local TTS service on port 3900 that the app depends on. The shared name
made the app and its speech engine look like one product, and the old name
described only half of what the app does: chat is one mode, multi-voice story
readback is the other.

## Decision

The product is renamed **Prose Composite** everywhere users see it: README, window
title, package and product names, release names, icons and the microphone usage
description (release commit, 2026-12-15).

Stored data identifiers deliberately keep the old `voicestudio` prefix: the
`localStorage` keys (`voicestudio.settings`, `voicestudio.volume`,
`voicestudio.speed`, `voicestudio.silence`, `voicestudio.progress`,
`voicestudio.readers`) and the session file format (`voicestudio-session`).
Renaming them would silently reset every saved setting and invalidate every
exported session file on upgrade.

## Consequences

**Positive**

- The app name no longer collides with the VoiceStudio TTS service.
- Existing installs keep their settings and exported sessions across the rename.

**Negative**

- The codebase mixes two names: `Prose Composite` for the product, `voicestudio`
  for the TTS service and the stored identifiers. New stored keys should follow
  the product name; existing `voicestudio` keys stay frozen for compatibility.