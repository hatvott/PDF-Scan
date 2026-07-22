# Screen-by-Screen Specification

Visual reference: see `/screens/android/` and `/screens/ios/` HTML files in this project.
Tokens: see `DESIGN_TOKENS.md`. Platform rules: see `PLATFORM_GUIDE.md`.

---

## 00 — Onboarding

**File:** `00-onboarding.html`
**Route:** `/onboarding` (shown on first launch only)

### Slides

| Slide | Title | Body | Ad |
|-------|-------|------|-----|
| 1 | "Scan siêu nhanh" | Camera auto-detect, 1-tap scan | Native app promo card bottom (60px, labeled "Được tài trợ") |
| 2 | "Làm đẹp ngay lập tức" | AI clean, filters, before/after | Native app promo card bottom |
| 3 | "Miễn phí vĩnh viễn" | Dark bg, points explainer, reward CTA | Rewarded video CTA "Xem clip nhận +30 điểm" integrated into slide |

**Controls:**
- Swipe left/right to navigate
- Dot pagination (active: pill 28px teal, inactive: 8px circle muted)
- "Bỏ qua" top-right (fades on slide 3)
- "Bắt đầu" CTA only on last slide (52px filled teal, pill radius)

**On complete:** navigate to `/` (home), mark `first_launch: false`

---

## 01 — Home

**File:** `01-home.html`
**Route:** `/`

### Sections (top → bottom)

1. **App bar** — brand icon + name left, `PointsBadge` + search + notification icons right
2. **Action grid** (2×2 or 1+1 row)
   - Scan đơn (primary container / teal)
   - Scan lô (secondary teal filled)
   - Thư viện
   - Làm đẹp AI
3. **Earn section** (header "Nạp điểm miễn phí")
   - Card 1: 📺 icon → "Xem quảng cáo · +5 điểm" → taps → `AdsService.showRewardedAd()`
   - Card 2: 🎬 icon → "Xem video clip · +30 điểm" → taps → `AdsService.showVideoClipAd()`
4. **Native ad card** — same visual style as doc cards, "Được tài trợ" label top-right
5. **Tài liệu gần đây** — horizontal scroll or 2-col grid, tap → `/document/:id`

**Navigation:** Bottom nav (Android M3 NavigationBar / iOS glass CupertinoTabBar)
**FAB:** Scan FAB floating (Android: ExtendedFAB, iOS: circle 60px)

---

## 02 — Camera

**File:** `02-camera.html`
**Route:** `/scan`
**Full-screen dark** (bg `#0F1117`)

### Elements

- **Top bar** (transparent over viewfinder): `×` close, Flash toggle (Auto/On/Off), Grid toggle
- **Viewfinder** — live camera preview fills screen
- **Scan overlay** — teal corner brackets + animated horizontal scan line
- **Points HUD pill** — top-right, teal surface: "87 điểm · −1đ/trang". Turns amber when < 10đ
- **Earn nudge strip** — 52px, bg `#B7EDD8`, above bottom toolbar. "Xem quảng cáo · +5đ" + "×" dismiss. Only shown when camera is idle (no active detection)
- **Bottom toolbar** — bg `#1C2128`, 28px top radius: gallery thumbnail | shutter 64px | flip camera

### Logic

- Check `points >= 1` before allowing capture. If not → navigate to `/earn-points`
- After capture → navigate to `/crop` with captured file

---

## 03 — Crop

**File:** `03-crop.html`
**Route:** `/crop`
**Full-screen dark** (bg `#000000`)

### Elements

- **Nav bar** (glass on iOS, transparent M3 on Android): "← Chụp lại" | "Chỉnh góc" | "Tự động" (teal)
- **Document preview** — cream paper `#f0ead6`, crop overlay with 4 corner handles (white circles, teal ring shadow)
- **Bottom toolbar**: Xoay icon | "Xong" pill button | Đặt lại icon

### Logic

- "Tự động" re-runs edge detection and resets handles
- "Xong" → navigate to `/enhance` with cropped file
- "Chụp lại" → pop back to camera

---

## 04 — Enhance (Filters)

**File:** `04-enhance.html`
**Route:** `/enhance`
**Full-screen dark**

### Elements

- **Nav bar**: "← Quay lại" | "Bộ lọc" | "Tiếp tục ›" (teal)
- **Document preview** — current file rendered
- **Filter chips** (horizontal scroll): Tự động ✓ | Sắc nét | Trắng đen | Gốc | Ảnh màu
- **"Áp dụng"** — full-width filled button above system nav

### Logic

Apply `EnhanceService` method corresponding to selected filter (async, show spinner on preview)

---

## 05 — AI Clean

**File:** `05-ai-clean.html`
**Route:** `/ai-clean`
**Full-screen dark**

### Elements

- **Nav bar**: "×" | "AI Làm đẹp ✨" | "Xong" (teal)
- **AI status banner**: "✓ Hoàn thành" in success green
- **Before/After split view** — left: yellowed original, right: clean AI output, vertical divider with drag handle
- **Quality segmented control**: Nhanh | Cân bằng (active) | Tốt nhất
- **Bottom actions**: "Giữ bản gốc" outlined | "Lưu bản AI" filled

### Logic

"Lưu bản AI" → navigate to `/review` with enhanced file added to page list
This screen is optional in the flow (can be skipped in settings)

---

## 06 — Review Pages

**File:** `06-review-pages.html`
**Route:** `/review`

### Elements

- **Nav bar**: "← Quay lại" | "Xem lại trang" | "Thêm +" (teal — re-opens camera)
- **2-column page grid** — each card: white, rounded, page thumbnail, page number badge, red delete badge, drag to reorder
- **Add page card** — dashed border, "+" icon
- **Points info row** — "3 trang · −3 điểm · Còn 84 điểm" + "Xuất PDF" filled button
- **Bottom nav** + Scan FAB

### Logic

- "Xuất PDF" → check points gate → if ok, navigate to `/export`
- "Thêm +" → navigate back to `/scan`
- Reorder via drag

---

## 07 — Export PDF

**File:** `07-export-pdf.html`
**Route:** `/export`

### Cards

1. **File info** — PDF red icon, filename (editable), page count, estimated size, "Không watermark ✓" badge
2. **Quality picker** — segmented: Nhỏ gọn / Cân bằng / Cao nhất
3. **Privacy** — shield icon + "Lưu trên thiết bị · Không tải lên đám mây"
4. **Points** — coin icon + "−N điểm sẽ trừ khi xuất · Còn X điểm"

### Actions

- "Lưu vào thư mục" — saves to downloads
- "Chia sẻ" — share sheet
- "Xuất & Lưu" — primary, triggers `handleExport()`

---

## 08 — Export Success

**File:** `08-export-success.html`
**Route:** `/export/success`

### Elements

- Large teal checkmark animation
- "PDF đã lưu!" headline
- "Không watermark · Hoàn toàn miễn phí" badge
- **Transaction card**: "−N điểm vừa trừ · Còn lại X điểm"
- **Earn row**: "Nạp thêm điểm:" + "📺 +5đ" button + "🎬 +30đ" button (side-by-side)
- "Mở PDF" + "Về trang chủ" actions

---

## 09 — Document Detail

**File:** `09-document-detail.html`
**Route:** `/document/:id`

### Elements

- **Nav bar**: back + document name (editable) + more "⋯" menu
- **PDF preview** — first page thumbnail large
- **Metadata row** — page count, file size, creation date
- **Page thumbnails grid** — horizontal scroll
- **Actions**: Share | Export to formats | Delete

---

## 10 — Settings

**File:** `10-settings.html`
**Route:** `/settings`

### Sections

| Section | Settings |
|---------|----------|
| Scan | Auto-approve delay: 3s / 4s / 5s |
| Chất lượng | Default output quality: Nhỏ gọn / Cân bằng / Cao nhất |
| Giao diện | Show earn strip in camera: toggle |
| Quyền riêng tư | Privacy policy link |
| Giới thiệu | App version, rate us, share app |

---

## 11 — Earn Points

**File:** `11-earn-points.html`
**Route:** `/earn-points`

### Elements

- **Header** — large points balance: "87 điểm" (animated counter)
- **How it works table**: Cài đầu tiên +100 | Scan 1 trang −1 | Xem quảng cáo +5 | Xem video +30
- **Earn Option 1** — "Xem quảng cáo · ~30 giây · +5 điểm" → CTA button → `showRewardedAd()`
- **Earn Option 2** — "Xem video clip · ~60 giây · +30 điểm" → CTA button → `showVideoClipAd()`
- **Welcome banner** (first-time only) — "🎉 Bạn nhận 100 điểm chào mừng"

### Logic

After earning, points badge in header updates immediately. Reload ads after each show.

---

## 12 — Privacy

**File:** `12-privacy.html`
**Route:** `/privacy`

### Sections

1. **Privacy commitments** (3 cards, teal icons):
   - Không lưu trữ đám mây
   - Xử lý toàn bộ trên thiết bị
   - Không chia sẻ dữ liệu với bên thứ 3
2. **Data collected** — only ad identifiers (IDFA/GAID) for Google Ads
3. **Full privacy policy text** (scrollable)

---

## 13 — Batch Scan

**File:** `13-batch-scan.html`
**Route:** `/scan/batch`
**Full-screen dark** — same as camera but with batch controls

### Elements

- **Top bar**: "×" close | "Scan lô · N trang" | "Kết thúc" (teal)
- **Viewfinder** — full screen
- **Corner bracket guide** — teal corners animate from red→teal as confidence rises
- **Page counter pill** — "3 trang đã scan" top-left
- **Capture countdown ring** — animates on shutter button when confidence ≥ 0.85, 1.5s to auto-capture
- **Approval card** (slides up from bottom, height ~200px):
  - Thumbnail of just-captured page
  - Yellow countdown progress bar (3–5s per settings)
  - "Từ chối" text button | "Giữ trang này" filled button
- **Bottom toolbar**: page counter | large shutter with ring animation | flip camera

### Settings panel (accessible from "⚙" icon)

- Auto-approve delay: 3s / 4s / 5s (CupertinoSlider / M3 Slider)
- Off = manual approval required

---

## 14 — Batch Review

**File:** `14-batch-review.html`
**Route:** `/batch-review`

### Elements

- **Nav bar**: "← Quay lại" | "N trang đã scan" | "Thêm +"
- **Full-page grid** — all scanned pages as cards, reorderable, deletable
- **Cost preview strip** (teal surface, above export button):
  "N trang · −N điểm · Còn X điểm" + "Nạp thêm →" text button
- **"Xuất PDF"** — primary button full-width

### Logic

- "Nạp thêm →" → navigate to `/earn-points` and come back
- "Xuất PDF" → points gate → `/export`
- "Thêm +" → navigate back to `/scan/batch` to add more pages

---

## Ad Placement Summary

| Screen | Ad Type | Position | Dismissible |
|--------|---------|----------|-------------|
| Onboarding slide 1 & 2 | Native card 60px | Bottom of slide | No |
| Onboarding slide 3 | Rewarded video CTA | Integrated into slide narrative | N/A |
| Home | Native app promo card | Between earn section and recent docs | No |
| Camera | Earn nudge strip 52px | Above bottom toolbar, bg #B7EDD8 | Yes (×) |
| Export Success | Earn action row | Below transaction card | No |
| Batch Review | Cost preview strip | Above export button | No |
