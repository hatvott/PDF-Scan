# Free PDF Scanner — Project Specification

## Overview

A mobile PDF scanning app available on Android and iOS.
Core promise: **always free, PDF output has no watermark, everything stays on device.**

Monetization is points-based: users earn points by watching ads/videos and spend points to scan pages.

---

## Core Value Propositions

1. **Always free** — no paid subscription, no paywall
2. **No watermark** — PDF output is clean, watermark-free
3. **Privacy-first** — all processing is local; nothing is uploaded to cloud
4. **Batch scanning** — scan multiple pages with minimal taps via smart auto-detect

---

## Monetization Model (Points System)

| Event | Points |
|-------|--------|
| New install (one-time) | +100 |
| Scan 1 page | −1 |
| Watch short ad (~30s) | +5 |
| Watch video clip (rewarded interstitial) | +30 |

Rules:
- User cannot scan if `points < pagesInBatch`
- Points are stored locally (no server sync)
- Points never expire
- No in-app purchase — earning is ad-only

---

## Ad Placement Strategy (subtle, not intrusive)

| Location | Ad Type | Behavior |
|----------|---------|----------|
| Onboarding slides 1 & 2 | Native app promotion card (60px) | Static, labeled "Được tài trợ" |
| Onboarding slide 3 | Rewarded video CTA | Presented as a feature ("earn +30 points") |
| Home — between earn section and recent docs | Native banner card | Same visual style as doc cards, "Được tài trợ" label |
| Camera viewfinder — above toolbar | Dismissible earn strip | Teal strip, "Xem quảng cáo · Nhận +5đ", dismiss X; only shown when camera is idle |
| Export Success | Transaction card | Shows points spent + remaining, two earn CTAs |
| Batch Review | Cost preview strip | "N trang · −Nđ · Còn Xđ" before export |

Ad placements must never:
- Block the primary scanning action
- Use intrusive full-screen interstitials mid-flow
- Show fake metrics or inventory stats

---

## Target Users

- Students scanning lecture notes, textbooks
- Office workers digitizing documents
- General public needing quick PDF creation
- Global audience (default language: Vietnamese, i18n-ready)

---

## Platforms

- **Android** — Material 3 Expressive design language
- **iOS** — Liquid Glass / HIG design language
- Single Flutter codebase, adaptive UI (see `PLATFORM_GUIDE.md`)

---

## Privacy Commitments (display prominently in UI)

1. Không lưu trữ — Tài liệu chỉ trên máy bạn
2. Không đám mây — Không tải lên bất kỳ server nào
3. Không watermark — PDF xuất ra hoàn toàn sạch

---

## Screen List (14 screens per platform)

| # | Screen | Key Purpose |
|---|--------|-------------|
| 00 | Onboarding | 3-slide intro + first ad impression |
| 01 | Home | Dashboard, earn section, recent docs |
| 02 | Camera | Scan single page with points HUD |
| 03 | Crop | Manual crop & rotation adjustment |
| 04 | Enhance | Filter selection (Auto, Sharpen, B&W, etc.) |
| 05 | AI Clean | Before/after AI enhancement |
| 06 | Review Pages | Reorder/delete scanned pages |
| 07 | Export PDF | Quality selection + export action |
| 08 | Export Success | Confirmation + earn CTA |
| 09 | Document Detail | View/manage saved document |
| 10 | Settings | App preferences incl. auto-approve delay |
| 11 | Earn Points | Dedicated earn screen (Watch Ad / Watch Clip) |
| 12 | Privacy | Privacy policy + data handling info |
| 13 | Batch Scan | Multi-page auto-detect camera |
| 14 | Batch Review | Review batch before export |
