# Free PDF Scanner - Product Requirements & UX/UI Proposal

Version: 1.2  
Date: 2026-06-17  
Target: Global iOS and Android launch  
Positioning: Free local-first PDF scanner, no watermark, no sign-in, no subscription pressure

## 1. Executive Summary

Free PDF Scanner is a global mobile app for quickly scanning paper documents into clean, lightweight PDF files. The product competes in a saturated scanner market by becoming the anti-bloat scanner: free core scanning, no watermark, no forced sign-in, local-first storage, respectful ads, and a fast path from paper to shareable PDF.

The product promise is simple:

> Open the app, scan a document, clean it, export a no-watermark PDF, and share it in under 20 seconds.

The core product should not try to beat CamScanner, Adobe Scan, or iScanner feature-by-feature. It should win a narrower moment: users who need a reliable, free, privacy-friendly scanner for everyday documents such as IDs, receipts, forms, contracts, homework, invoices, certificates, and office paperwork.

The wedge is:

**Free PDF scanner for everyday documents. No watermark. No sign-in. Private by default.**

## 2. Strategic Positioning

### 2.1 Product Name

Recommended primary name:

**Free PDF Scanner**

Alternative global-friendly names:

- Clean PDF Scanner
- ScanLite PDF
- ClearScan PDF
- PDF Scanner Free

Recommendation: use **Free PDF Scanner** if available and acceptable in store metadata. It has strong keyword value and instantly communicates the promise. If the name is too generic or unavailable, use **Clean PDF Scanner** with subtitle "Free scan to PDF, no watermark".

### 2.2 One-Line Positioning

**A fast, free, local-first document scanner that creates clean PDF files with no watermark.**

### 2.3 Differentiation

The competitive edge should be built around seven points:

- Free scan to PDF
- No watermark on free exports
- No account required
- Local-first storage by default
- Lightweight PDF files
- Clean document enhancement
- Respectful ads that never interrupt scanning
- One-time remove-ads option instead of subscription pressure

### 2.4 Primary Market Wedge

This product should be positioned as an **anti-bloat scanner**.

Competitors often compete by adding more: OCR, AI chat, cloud sync, PDF editing, signatures, fax, templates, teams, and subscriptions. Free PDF Scanner should compete by removing friction:

- No login before scanning.
- No watermark on free PDFs.
- No cloud upload by default.
- No subscription popup before first value.
- No ad before camera opens.
- No ad between scanned pages.
- No confusing file workflow.

The user should feel:

> This app respects my time and my documents.

### 2.5 What The Product Is Not

Free PDF Scanner should not be positioned as:

- A full PDF editor
- A cloud document workspace
- An enterprise document management platform
- An OCR-first app
- An AI document assistant
- A subscription productivity suite
- A bloated all-in-one office app

These markets are harder, more expensive, and already owned by large incumbents.

### 2.6 Best Competitive Niches

Recommended niche priority:

1. No-watermark free scanner
2. Local-first private scanner
3. Fast everyday PDF scanner
4. Small PDF scanner for messaging and email
5. Student and homework scanner
6. ID, receipt, and contract scanner modes

Avoid using "AI scanner" as the primary wedge at launch. AI should support better scan quality, not become the main promise.

## 3. Target Users

### 3.1 Primary Users

Students:

- Scan assignments, notes, certificates, forms, and exam documents.
- Need free usage, small PDFs, quick sharing through email, WhatsApp, Telegram, Zalo, Messenger, Google Drive, and school platforms.

Office workers:

- Scan contracts, receipts, invoices, IDs, signed papers, internal forms.
- Need readable scans, fast export, and file naming.

Freelancers and small businesses:

- Scan invoices, expenses, receipts, delivery notes, tax documents, agreements.
- Need clean output without paying a recurring subscription.

Casual users:

- Occasionally scan ID cards, insurance papers, visa forms, bank documents, warranties, and official paperwork.
- Very sensitive to forced sign-in and subscription screens.

### 3.2 Global Market Requirement

The app must be built for global launch from day one:

- English-first UX copy.
- Store listing localized for top markets.
- No region-specific assumptions in UI.
- Date and paper size formats should support international needs.
- Ads and privacy consent should support GDPR/EEA requirements.
- Payment should use Apple In-App Purchase and Google Play Billing for digital unlocks.

Recommended initial localization:

- English
- Vietnamese
- Spanish
- Portuguese
- Indonesian
- Hindi
- Arabic
- French
- German
- Japanese
- Korean

## 4. Product Goals

### 4.1 Business Goals

- Reach global users searching for free scan-to-PDF tools.
- Convert a small but meaningful percentage of users to one-time remove-ads purchase.
- Keep operating costs low by using local/on-device processing and no mandatory backend.
- Build strong retention through speed, reliability, and no-watermark exports.
- Win users who are leaving or avoiding bloated, subscription-heavy, cloud-first scanner apps.

### 4.2 User Goals

- Scan documents quickly.
- Get readable, straightened pages.
- Export PDF without watermark.
- Keep file size small enough to share.
- Avoid login, cloud lock-in, and forced subscription.
- Trust that sensitive documents are not uploaded unnecessarily.
- Avoid ads during urgent scan moments.

### 4.3 Product Success Metrics

Activation:

- First scan completed within first session.
- First PDF exported within 2 minutes of install.

Core usage:

- Scans per active user per week.
- PDF exports per active user per week.
- Share actions per exported PDF.

Quality:

- Crash-free sessions above 99.5%.
- Export failure rate below 1%.
- Median scan-to-PDF time below 20 seconds for a 3-page document.

Monetization:

- Remove-ads purchase conversion.
- Ad impressions per daily active user.
- Ads revenue per daily active user.

Retention:

- D1, D7, D30 retention.
- Repeat scan rate.
- Number of users with 3 or more documents created.

Store:

- Keyword ranking for "pdf scanner", "free pdf scanner", "scan to pdf", "document scanner".
- Keyword ranking for "no watermark scanner", "private scanner", "small PDF scanner", "homework scanner".
- Install conversion from store listing.
- Rating above 4.5.

## 5. Core Product Requirements

### 5.1 MVP Scope

MVP must include:

- Scan document using camera.
- Auto edge detection.
- Perspective correction.
- Multi-page scan.
- Page review.
- Manual crop adjustment.
- Basic filters: Original, Clean, B&W, Grayscale.
- PDF export.
- PDF compression presets.
- Share PDF.
- Recent documents.
- Rename document.
- Delete document.
- Local document storage.
- No watermark on exported PDFs.
- Ads with respectful placement.
- One-time remove-ads purchase.
- Clear privacy promise: documents stay on device by default.
- PDF compression presets optimized for sharing.

MVP should not include:

- Cloud sync.
- Account system.
- Full PDF editor.
- E-signature.
- Document collaboration.
- Complex OCR workflow.
- AI chat with document.
- Fax.
- Subscription-first paywall.
- Mandatory cloud backup.

MVP may include lightweight AI-assisted behavior only when it supports the core scan flow:

- Auto Clean preset selection.
- Better edge/corner detection through native scanner SDKs.
- Smart filename suggestions using local heuristics or on-device OCR where available.

### 5.2 Camera & Scan Requirements

Required:

- Open camera quickly from home screen.
- Detect paper boundaries.
- Auto-crop scanned document.
- Correct perspective distortion.
- Support manual corner adjustment.
- Support retake.
- Support add page.
- Support batch/multi-page scan.
- Support import from gallery.

Recommended:

- Auto capture when document is stable.
- Flash control.
- Guidance overlay when document is not detected.
- Haptic feedback after capture.
- Real-time edge outline.

### 5.3 Document Enhancement Requirements

Required filters:

- Original: preserve image.
- Clean: brighten background and enhance text.
- B&W: high contrast black and white.
- Grayscale: low color, readable document.

Recommended enhancement:

- Auto white balance.
- Shadow reduction.
- Contrast boost.
- Noise reduction.
- Sharpen text edges.
- Remove mild background stain.

Constraint:

- Enhancement must prioritize readability over dramatic visual effects.
- Filters should not destroy stamps, signatures, handwritten notes, or light pencil marks.

### 5.4 PDF Requirements

Required:

- Export selected pages as PDF.
- Preserve page order.
- Reorder pages before export.
- Rename file before export.
- Share to system share sheet.
- Save locally.

Compression presets:

- Best Quality
- Balanced
- Small File
- Email Size

Default preset:

- Balanced

Recommended:

- Display estimated output file size before final export.
- Auto-generate filename using date and time.
- Allow custom filename.

### 5.5 Local Storage Requirements

Required:

- Store document metadata locally.
- Store scanned images locally.
- Store exported PDFs locally.
- Allow document deletion.
- Allow individual page deletion.

Recommended:

- Search by document name.
- Sort by recent, name, size.
- Group pages into document folders.

### 5.6 Privacy Requirements

Product principle:

**User documents stay on the device by default.**

Required:

- No account required.
- No upload by default.
- Clear privacy policy.
- Explain camera/photo permissions in plain language.
- Do not collect scanned document contents.
- Avoid unnecessary permissions.
- Provide local delete for documents and generated PDFs.
- Do not require internet for scan, edit, export, or local share actions.

Important for global store review:

- Apple requires accurate metadata, privacy information, screenshots, and app behavior disclosures.
- Google Play requires accurate Data Safety disclosures and compliant store listing assets.
- Third-party SDKs such as ads, analytics, crash reporting, and purchase SDKs must be disclosed correctly.

References:

- Apple App Review Guidelines: https://developer.apple.com/app-store/review/guidelines/
- Apple App Store Connect app information: https://developer.apple.com/help/app-store-connect/reference/app-information/app-information
- Google Play store listing best practices: https://support.google.com/googleplay/android-developer/answer/13393723
- Google Play preview assets: https://support.google.com/googleplay/android-developer/answer/9866151

## 6. AI Product Requirements

### 6.1 AI Strategy

AI should make the scanner faster and cleaner, not turn the product into a heavy AI document suite.

The recommended AI positioning is:

**AI-enhanced scans, still free and private.**

AI features must support the main product promise:

- Cleaner scanned pages.
- Fewer manual crop adjustments.
- Faster export.
- Better filenames.
- Less friction for casual users.

AI should not require user documents to be uploaded in the MVP. Use on-device SDKs, native vision APIs, rule-based enhancement, and lightweight local models first.

AI must remain a supporting capability. The main user-facing promise remains:

**No watermark. No sign-in. Private by default.**

### 6.2 Priority AI Features

Priority 1: AI Auto Clean

Goal:

- Improve scanned page readability with one default enhancement path.

Capabilities:

- Whiten paper background.
- Improve text contrast.
- Reduce shadows.
- Reduce noise.
- Sharpen text edges.
- Preserve handwriting, stamps, signatures, and colored marks.

UX:

- Expose as **Clean** or **Auto Clean**, not as a complex AI editor.
- Default to Clean for text documents.
- Allow users to switch back to Original, B&W, or Grayscale.

Priority 2: Smart Crop & Straighten

Goal:

- Reduce manual crop correction after capture.

Capabilities:

- Detect document boundaries.
- Correct perspective distortion.
- Auto rotate page.
- Handle low contrast between paper and background.
- Recover from partial edge detection when possible.

UX:

- Show edge outline in camera.
- Show crop result immediately after capture.
- Let users manually adjust corners when AI detection is wrong.

Priority 3: Smart Document Type Detection

Goal:

- Apply the best enhancement preset automatically based on document type.

Document types:

- Receipt
- ID card
- Passport
- Contract
- Form
- Notebook
- Certificate
- Invoice

Preset behavior:

- Receipt: stronger contrast, narrow crop, smaller PDF.
- ID/passport: preserve color and avoid aggressive B&W.
- Contract/form: prioritize Clean or B&W.
- Notebook/handwriting: preserve handwriting and reduce noise gently.
- Certificate: preserve color, stamp, and layout.

UX:

- The app may show a subtle label such as "Receipt detected" or "ID mode".
- Users can change the mode manually.
- Never block export if classification is uncertain.

Priority 4: Smart Filename

Goal:

- Reduce the need to rename scanned PDFs manually.

Examples:

- Receipt_2026-06-16.pdf
- Invoice_2026-06-16.pdf
- ID_Card.pdf
- Signed_Contract.pdf
- Scan_2026-06-16_14-30.pdf

Implementation:

- Start with document type + date.
- Later use on-device OCR to detect invoice, receipt, ID, or contract keywords.
- Avoid sending document text to cloud services in MVP.

Priority 5: OCR and Searchable PDF

Goal:

- Add paid or advanced value after the scanner core is strong.

Capabilities:

- Extract text.
- Copy text.
- Search within local documents.
- Create searchable PDF.
- Detect language.

Recommendation:

- Do not include complex OCR in the first MVP unless implementation cost is low.
- Add OCR in Phase 3 as a Pro feature or advanced free feature with usage limits.

### 6.3 AI Features To Avoid At Launch

Do not include these in MVP:

- Chat with PDF.
- AI document summary.
- Cloud AI translation.
- Legal or contract analysis.
- AI signature generation.
- Automatic upload for enhancement.
- Any feature that implies the app understands legal, medical, financial, or identity documents.

Reason:

- Scanned documents are often sensitive.
- Cloud AI adds privacy, consent, cost, latency, and compliance complexity.
- The product should first earn trust as a fast local scanner.

### 6.4 AI UX Principles

AI must stay invisible until it is helpful.

Rules:

- Use plain labels such as Clean, Smart Crop, Auto, and Suggested Name.
- Do not overuse "AI" in every button.
- Always allow manual override.
- Never make AI required to export.
- Avoid scary or vague language such as "uploading for intelligence".
- Explain privacy clearly when any online AI feature is introduced later.

Suggested UI copy:

- Clean text, whiter page
- Smart crop applied
- Suggested filename
- Processing on device
- Original is always available

### 6.5 AI Technical Direction

MVP:

- Use native document scanner SDKs for edge detection, crop, rotation, and base enhancement.
- Use rule-based local image enhancement for Clean/B&W/Grayscale.
- Use document type heuristics where possible.
- Use local filename templates.

Phase 2:

- Improve Auto Clean quality with native image processing.
- Add better document type detection.
- Add optional on-device OCR for filenames.
- Add ID card and receipt-specific modes.

Phase 3:

- Add OCR and searchable PDF.
- Add local document search.
- Add paid advanced export features.

Phase 4:

- Consider opt-in cloud AI only if there is a strong reason.
- Require clear consent before upload.
- Explain what data is uploaded, why, and how long it is kept.
- Provide a local-only mode.

### 6.6 AI Acceptance Criteria

AI-assisted features are acceptable when:

- Auto Clean improves readability in common low-light and shadow conditions.
- AI enhancement does not remove signatures, stamps, handwriting, or important marks.
- Smart Crop reduces manual crop edits compared with baseline detection.
- Users can switch back to Original at any time.
- The app can export PDF without internet.
- No document image or document text is uploaded by default.
- Store metadata does not claim AI features beyond what the app actually provides.

## 7. Monetization Requirements

### 7.1 Monetization Model

Recommended model:

- Free app.
- Unlimited scan to PDF.
- No watermark.
- Ads shown respectfully.
- One-time purchase to remove ads forever.
- No subscription pressure in MVP.

Optional later:

- Lifetime Pro bundle.
- Advanced OCR as paid feature.
- Cloud sync as paid feature.

Avoid at launch:

- Hard subscription wall.
- Watermark removal paywall.
- Export limit paywall.
- Login requirement before first scan.
- Premium popup before first successful PDF export.
- Blocking "rate us" prompt before first successful outcome.

### 7.2 Ads UX Policy

Ads must never block the core scan moment.

Allowed:

- Banner on home screen.
- Interstitial after successful export.
- Native ad in document list after several items.

Not allowed:

- Ad before camera opens.
- Ad between scanning pages.
- Ad before saving a scan.
- Ad that covers document preview.
- Ad that creates accidental taps.

Recommended frequency:

- No interstitial during first successful export.
- Show first interstitial after second or third export.
- Add cooldown between interstitials.
- Never show more than one full-screen ad in a single scan/export journey.

### 7.3 Remove Ads Purchase

Offer:

**Remove Ads Forever**

Recommended pricing:

- US: $1.99 to $4.99 one-time.
- Vietnam: 29,000 to 99,000 VND one-time.
- India/Indonesia/Brazil: localized low-price tiers.

Purchase screen copy:

- Remove all ads
- Keep unlimited scans
- No watermark, always
- One-time purchase
- No subscription

Avoid:

- Fake countdowns.
- Dark patterns.
- Misleading "free trial" language if no subscription exists.

## 8. UX Strategy

### 8.1 UX Principle

The app should feel like a tool, not a funnel.

The most important user moment is:

> I have a paper in front of me and need a PDF right now.

Every design decision should reduce the time between opening the app and sharing a clean PDF.

The UX should express the anti-bloat promise:

- Start in the document list, not a marketing page.
- Primary action is always Scan.
- Advanced tools stay out of the way.
- Monetization appears after value, not before.
- Privacy is stated plainly in settings and store screenshots.

### 8.2 First Launch Flow

Recommended first launch:

1. Show home screen immediately.
2. Primary action: Scan.
3. Ask camera permission only after user taps Scan.
4. If permission is denied, show clear recovery instructions.
5. Do not force onboarding slides.
6. Do not force sign-in.
7. Do not show purchase popup before first scan.

Optional onboarding:

- A lightweight one-screen value statement may appear after first successful export, not before.

Example:

"Free scans. No watermark. Remove ads anytime."

Better first-value copy:

"Free scans. No watermark. Documents stay on your device."

### 8.3 Primary User Flow

Main flow:

1. Open app.
2. Tap Scan.
3. Capture first page.
4. Auto crop and enhance.
5. Add more pages or review.
6. Adjust crop/filter if needed.
7. Export PDF.
8. Share or save.

Target:

- One-page document: under 10 seconds.
- Three-page document: under 20 seconds.

### 8.4 Home Screen UX

Home screen layout:

- Top: app name and settings.
- Search field if documents exist.
- Recent documents list.
- Floating primary Scan button.
- Secondary import button.
- Optional small ad area that does not dominate the screen.
- Tiny trust line in empty state: "No sign-in. No watermark."

Empty state:

"Scan your first document"

Actions:

- Scan
- Import Photos

Do not use:

- Marketing hero sections.
- Large subscription card.
- Complex tabs before the user has documents.
- AI feature carousel before first scan.

### 8.5 Camera Screen UX

Camera screen must prioritize the document.

Required controls:

- Close
- Flash
- Auto/manual capture toggle
- Shutter
- Gallery import
- Page count

Overlay:

- Edge detection outline.
- Guidance text only when needed.

Guidance examples:

- Move closer
- Hold steady
- Place document on a contrasting background
- Document detected

### 8.6 Crop Screen UX

Required:

- Four draggable corners.
- Magnifier while dragging.
- Rotate.
- Retake.
- Confirm.

Recommended:

- Auto button to restore detected crop.
- Page thumbnail at bottom.
- Keep touch targets large enough for one-handed use.

### 8.7 Enhance Screen UX

Required filters:

- Original
- Clean
- B&W
- Grayscale

UX rule:

- Filter selection should be instant or feel instant.
- User should see a large page preview, not a small thumbnail.

Advanced controls should be hidden by default:

- Brightness
- Contrast
- Sharpness

Recommended:

- Default to Clean for text documents.
- Remember user's last selected filter.
- Show "Smart crop applied" or "Clean applied" as subtle feedback when AI-assisted processing improves the page.

### 8.8 Review & Export UX

Review screen:

- Large current page preview.
- Horizontal page thumbnails.
- Add page.
- Reorder pages.
- Delete page.
- Export PDF.

Export sheet:

- Filename
- Quality preset
- Estimated size
- Save
- Share
- No-watermark confirmation

Default action:

- Export PDF

After export:

- Show success state.
- Offer Share, Open, Rename.
- Ads may appear only after success and only with frequency control.

Success state copy should reinforce the wedge:

- PDF saved
- No watermark added
- Share now

## 9. UI Direction

### 9.1 Visual Personality

The app should feel:

- Fast
- Clean
- Practical
- Trustworthy
- Global
- Calm
- Unbloated

Avoid:

- Heavy gradients.
- Decorative illustrations.
- Overly playful design.
- Too many colors.
- Dense dashboard feel.
- Large marketing cards.
- Premium-heavy UI.
- Feature clutter in the camera flow.

### 9.2 Color System

Recommended palette:

- Background: #F7F8FA
- Surface: #FFFFFF
- Primary: #147D64 or #176BFF
- Text primary: #111827
- Text secondary: #6B7280
- Border: #E5E7EB
- Success: #10B981
- Warning: #F59E0B
- Error: #EF4444

Use one clear primary color. Keep document surfaces white and neutral so scans remain visually dominant.

### 9.3 Typography

Principles:

- Use system font for performance and platform familiarity.
- Prioritize legibility.
- Avoid oversized headings inside tool screens.

Suggested hierarchy:

- Screen title: 20-24
- Section title: 16-18
- Body: 14-16
- Toolbar labels: 12-14
- Button text: 14-16

### 9.4 Iconography

Use familiar symbols:

- Camera for scan
- Image for import
- Crop for crop
- Rotate for rotate
- Sliders for adjust
- Share for share
- Download/save for save
- Trash for delete
- Crown or slash-ad icon for remove ads
- Sparkle only for AI-assisted enhancement, used sparingly

Do not use text-heavy toolbar buttons where icons are obvious.

### 9.5 Navigation

Recommended bottom navigation:

- Documents
- Scan
- Settings

Alternative:

- No bottom nav at MVP.
- Home screen with central Scan action and settings icon.

Recommendation:

Use the simpler no-tab MVP first. Add tabs later only when document management becomes more complex.

## 10. Global ASO Strategy

### 10.1 Keyword Strategy

Primary English keywords:

- pdf scanner
- free pdf scanner
- document scanner
- scan to pdf
- camera scanner
- scan document
- receipt scanner
- id scanner
- photo to pdf
- pdf maker
- no watermark scanner
- no sign in scanner
- private scanner
- offline scanner
- small pdf scanner
- homework scanner
- receipt to pdf
- id to pdf

Vietnamese keywords:

- scan tài liệu
- quét tài liệu
- scan sang pdf
- tạo pdf từ ảnh
- scan miễn phí
- scan không watermark
- scan CCCD
- scan hóa đơn
- scan hợp đồng

Spanish:

- escáner pdf
- escanear documento
- escáner gratis
- documento a pdf

Portuguese:

- scanner pdf
- digitalizar documento
- scanner grátis
- documento para pdf

Indonesian:

- scan dokumen
- scanner pdf
- scan ke pdf
- pemindai dokumen

Hindi:

- pdf scanner
- document scanner
- photo to pdf
- scan document

### 10.2 App Store Metadata

App name:

Free PDF Scanner

Subtitle:

No watermark, no sign-in

Promotional text:

Scan paper documents into clean PDF files. Free export, no watermark, no sign-in, and local storage by default.

Description opening:

Free PDF Scanner helps you scan documents, receipts, IDs, forms, contracts, homework, invoices, and notes into clean PDF files in seconds. Scan for free, export without watermark, and share lightweight PDFs anywhere. No account required.

### 10.3 Google Play Metadata

App title:

Free PDF Scanner - Scan to PDF

Short description:

Scan documents to clean PDF files for free. No watermark. No sign-in.

Long description opening:

Free PDF Scanner is a fast, local-first document scanner for turning paper into clean, shareable PDF files. Scan receipts, IDs, forms, notes, contracts, homework, invoices, and certificates with auto crop, document enhancement, and lightweight PDF export. No watermark and no account required.

### 10.4 Screenshot Strategy

Screenshot order:

1. Free scan to PDF
2. No watermark on exports
3. No sign-in required
4. Documents stay on your device
5. Auto crop and straighten pages
6. Clean text, white background
7. Small PDF, easy to share
8. Remove ads forever

Optional AI-focused screenshot after core screenshots:

- AI Clean for clearer text
- Smart crop, fewer edits
- Suggested filenames

Screenshot rules:

- Show real product UI.
- Show before/after scan enhancement.
- Show actual PDF export result.
- Avoid generic lifestyle images.
- Avoid claims not present in the app.
- Localize screenshots for major markets.

## 11. Technical Product Approach

Recommended stack:

- Flutter for shared app UI and business logic.
- Native Android bridge for Google ML Kit Document Scanner.
- Native iOS bridge for VisionKit or custom Swift scanner flow.
- On-device or native AI-assisted image processing where feasible.
- Local database for document metadata.
- Local file storage for scanned images and PDFs.
- In-app purchase for remove ads.
- AdMob or equivalent for ads.
- Crash reporting with minimal data collection.

Processing principle:

- Perform scan and enhancement on-device.
- Do not upload user documents unless a future cloud feature is explicitly added and opted into.
- Keep backend optional. MVP should work without a backend.
- Treat account creation and cloud sync as later opt-in features, not default requirements.

## 12. Roadmap

### Phase 1: MVP

- Camera scan
- Auto crop
- Manual crop
- Four filters
- AI-assisted Auto Clean where feasible
- Smart filename templates
- Multi-page PDF
- PDF compression
- Share
- Local documents
- Ads
- Remove ads purchase
- English and Vietnamese localization
- No-watermark export
- No-sign-in first scan
- Local-first privacy messaging

### Phase 2: Quality & Growth

- More localizations
- Better enhancement presets
- Better smart crop and document type detection
- On-device OCR for filename suggestions
- Gallery import
- Document search
- Smart filename templates
- ID card mode
- Receipt mode
- Homework mode
- Contract mode
- App rating prompt after successful exports

### Phase 3: Paid Value Expansion

- OCR
- Searchable PDF
- Local document search
- PDF password protection
- Cloud backup
- Cross-device sync
- Batch import
- Advanced export presets

Cloud backup and sync must be opt-in and should not weaken the local-first positioning.

Do not start Phase 3 until MVP retention and rating are healthy.

## 13. Competitive UX Advantages

The app can create real competitive advantage through execution, not feature count:

- First scan without onboarding friction.
- No watermark even for free users.
- No forced account.
- No cloud upload by default.
- Ads never interrupt scanning.
- Clean output with small file size.
- AI-assisted cleanup that feels useful but does not require cloud upload.
- Export flow that works well for global sharing apps.
- Privacy messaging that is specific and believable.
- One-time remove-ads pricing instead of subscription-first monetization.
- A calmer, smaller product surface than all-in-one scanner suites.

## 14. Acceptance Criteria

MVP is acceptable when:

- A new user can export a one-page PDF without sign-in.
- Exported PDFs have no watermark.
- Multi-page PDF export works reliably.
- Manual crop can correct wrong edge detection.
- Clean and B&W filters improve text readability.
- AI-assisted Clean and Smart Crop can be disabled or manually overridden.
- App does not upload scanned documents by default.
- Scan, crop, enhance, export, and local save work offline.
- PDF share works on both iOS and Android.
- App works offline after install.
- Ads do not appear before or during scanning.
- No subscription or purchase screen is shown before first successful PDF export.
- Remove-ads purchase disables ads.
- Store metadata does not overclaim features.
- Privacy disclosures match actual SDK behavior.

## 15. Risks & Mitigation

Risk: Scanner market is saturated.  
Mitigation: Focus on the anti-bloat wedge: no-watermark, no-sign-in, local-first, fast free export.

Risk: Ads hurt UX and ratings.  
Mitigation: Ads only after successful outcomes, with cooldown.

Risk: Plugin quality differs between iOS and Android.  
Mitigation: Use Flutter for UI but keep native scanner bridge under product control.

Risk: Users expect OCR.  
Mitigation: Mention PDF scanning first. Add OCR later as paid/advanced feature.

Risk: Free positioning attracts low monetization users.  
Mitigation: Keep operating costs low, process on-device, avoid mandatory backend, monetize with respectful ads and one-time remove-ads.

Risk: AI claims increase privacy concerns.  
Mitigation: Keep AI on-device by default, avoid cloud AI in MVP, and explain processing clearly.

Risk: AI enhancement damages important document details.  
Mitigation: Always preserve Original, allow manual filter switching, and test against signatures, stamps, handwriting, IDs, receipts, and low-light scans.

Risk: App Store rejection for clone/low value.  
Mitigation: Deliver polished UX, accurate metadata, strong privacy, and no misleading claims.

Risk: Privacy disclosure mismatch.  
Mitigation: Keep SDK list short and document data collection per SDK.

## 16. Recommended MVP Screen List

- Home / Documents
- Camera Scan
- Crop
- Enhance
- AI Clean feedback state
- Review Pages
- Export PDF
- Export Success
- Document Detail
- Settings
- Remove Ads
- Privacy Policy WebView or external link

## 17. Final Product Direction

Build a globally accessible, utility-first scanner that earns trust by doing fewer things extremely well:

- Scan clearly.
- Correct the page.
- Make text readable.
- Use AI only where it makes scans cleaner or faster.
- Export lightweight PDF.
- Never watermark free users.
- Never force sign-in.
- Keep documents local by default.
- Keep ads respectful.

The market is red, but the user pain is still obvious. A product that feels honest, fast, local-first, and calm can still win a meaningful niche globally.
