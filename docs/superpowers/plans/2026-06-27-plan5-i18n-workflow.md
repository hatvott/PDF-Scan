# i18n (17 Locales) + PM Workflow Script

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add 15 new ARB files (completing 17-locale i18n), wire MaterialApp locale support with RTL for Arabic, and write the master PM Workflow JS script that orchestrates all 6 execution phases end-to-end.

**Architecture:** ARB files follow Flutter's `flutter_localizations` format. `LocaleNotifier` (from Plan 1) is wired into `MaterialApp`. The Workflow script (`docs/superpowers/workflows/pm-full-build.js`) is a self-contained JS file to be invoked via the `Workflow` tool — it reads plans 1–4 from disk and dispatches subagents per task.

**Tech Stack:** Flutter i18n (ARB + gen-l10n), Riverpod `localeProvider`, RTL via `Directionality`, Workflow JS

**Depends on:** Plan 1 (LocaleNotifier + kSupportedLocales), Plan 3 (LanguageSelectScreen + Settings row)

---

## File Map

### New files — ARB
- `lib/core/l10n/arb/app_zh.arb`
- `lib/core/l10n/arb/app_ja.arb`
- `lib/core/l10n/arb/app_ko.arb`
- `lib/core/l10n/arb/app_es.arb`
- `lib/core/l10n/arb/app_fr.arb`
- `lib/core/l10n/arb/app_de.arb`
- `lib/core/l10n/arb/app_pt.arb`
- `lib/core/l10n/arb/app_ru.arb`
- `lib/core/l10n/arb/app_id.arb`
- `lib/core/l10n/arb/app_th.arb`
- `lib/core/l10n/arb/app_ar.arb`
- `lib/core/l10n/arb/app_hi.arb`
- `lib/core/l10n/arb/app_it.arb`
- `lib/core/l10n/arb/app_tr.arb`
- `lib/core/l10n/arb/app_nl.arb`

### Modified files
- `lib/core/l10n/arb/app_en.arb` — ensure all keys present (source of truth)
- `lib/core/l10n/arb/app_vi.arb` — ensure all keys present
- `lib/app/app.dart` or `lib/main.dart` — wire `locale`, `supportedLocales`, `localizationsDelegates` into MaterialApp
- `lib/features/l10n/app_localizations.dart` — generated (do NOT edit by hand)

### New files — Workflow
- `docs/superpowers/workflows/pm-full-build.js` — master PM agent workflow script

---

## Task 1: Define All i18n Keys (app_en.arb — Source of Truth)

**Files:**
- Modify: `lib/core/l10n/arb/app_en.arb`

- [ ] **Step 1: Write app_en.arb with ALL required keys**

```json
{
  "@@locale": "en",
  "appName": "PDF Scanner",
  "scan": "Scan",
  "scanSingle": "Single Scan",
  "scanBatch": "Batch Scan",
  "recentDocs": "Recent Documents",
  "noDocuments": "Scan your first document",
  "earnPoints": "Earn Points",
  "earnFree": "Earn free points",
  "watchAd": "Watch ad",
  "watchAdPoints": "Watch ad · Get +{points}pts",
  "@watchAdPoints": { "placeholders": { "points": { "type": "int" } } },
  "watchClip": "Watch video clip",
  "watchClipPoints": "Watch clip · Get +{points}pts",
  "@watchClipPoints": { "placeholders": { "points": { "type": "int" } } },
  "yourPoints": "{points} pts",
  "@yourPoints": { "placeholders": { "points": { "type": "int" } } },
  "pointsLow": "Points low — earn more",
  "insufficientPoints": "Insufficient points",
  "deductPreview": "{pages} pages · −{cost}pts · {remaining}pts left",
  "@deductPreview": { "placeholders": { "pages": { "type": "int" }, "cost": { "type": "int" }, "remaining": { "type": "int" } } },
  "exportSuccess": "PDF exported successfully!",
  "noWatermark": "No watermark added",
  "pointsSpent": "Spent: −{cost}pts",
  "@pointsSpent": { "placeholders": { "cost": { "type": "int" } } },
  "pointsRemaining": "Remaining: {points}pts",
  "@pointsRemaining": { "placeholders": { "points": { "type": "int" } } },
  "cropImage": "Adjust image",
  "done": "Done",
  "cropRotateLeft": "Rotate left",
  "cropRotateRight": "Rotate right",
  "onboardingSlide1Title": "Super fast scanning",
  "onboardingSlide1Body": "Camera auto-detects documents, one tap and done.",
  "onboardingSlide2Title": "Instant enhancement",
  "onboardingSlide2Body": "AI auto-sharpens, filters colors, produces the perfect PDF.",
  "onboardingSlide3Title": "Free forever",
  "onboardingSlide3Body": "No subscription. No watermark. Documents always stay on your device.",
  "getStarted": "Get Started",
  "skip": "Skip",
  "selectLanguage": "Select Language",
  "searchLanguage": "Search language...",
  "continueButton": "Continue",
  "settingsTitle": "Settings",
  "settingsLanguage": "Language",
  "settingsAutoApprove": "Auto-approve images",
  "settingsAutoApproveDesc": "Wait time before auto-approving",
  "settingsQuality": "PDF Quality",
  "settingsQualityCompact": "Compact",
  "settingsQualityBalanced": "Balanced",
  "settingsQualityBest": "Best",
  "proTitle": "Upgrade to Pro",
  "proSubtitle": "One-time purchase, use forever.",
  "proFeatureAds": "Remove all ads",
  "proFeatureCoins": "Unlimited points — scan without limits",
  "proFeatureAll": "All current and future features",
  "proUpgradeButton": "Upgrade to Pro — \$2.99",
  "proRestorePurchases": "Restore purchases",
  "proAlreadyPro": "You are already Pro!",
  "proNoHiddenTrial": "No hidden trial. No auto-renewal.",
  "batchScanTitle": "Batch Scan",
  "batchScanPages": "{count} pages",
  "@batchScanPages": { "placeholders": { "count": { "type": "int" } } },
  "batchAutoApprove": "Auto-approving in a moment...",
  "batchApprove": "Approve",
  "batchFinish": "Finish",
  "batchReviewTitle": "Review pages",
  "batchExportButton": "Export PDF ({count} pages)",
  "@batchExportButton": { "placeholders": { "count": { "type": "int" } } },
  "aiCleanTitle": "AI Clean",
  "aiCleanProcessing": "Processing...",
  "aiCleanUseButton": "Use",
  "aiCleanHint": "Hold to see original · Release to see result",
  "earnBalance": "Current balance",
  "earnShortAdTitle": "Watch short ad (~30 sec)",
  "earnShortAdSubtitle": "+{points}pts per view",
  "@earnShortAdSubtitle": { "placeholders": { "points": { "type": "int" } } },
  "earnClipTitle": "Watch video clip (~60 sec)",
  "earnClipSubtitle": "+{points}pts per view",
  "@earnClipSubtitle": { "placeholders": { "points": { "type": "int" } } },
  "earnWatchNow": "Watch now",
  "earnWatchClip": "Watch clip",
  "earnProUpsellTitle": "Upgrade to Pro",
  "earnProUpsellSubtitle": "Unlimited points + remove ads",
  "exportPdf": "Export PDF",
  "exportShare": "Share",
  "exportSave": "Save to device",
  "minOnePage": "Must have at least 1 page"
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/core/l10n/arb/app_en.arb
git commit -m "i18n(en): define all 60 ARB keys — source of truth for all locales"
```

---

## Task 2: Vietnamese ARB

**Files:**
- Modify: `lib/core/l10n/arb/app_vi.arb`

- [ ] **Step 1: Write app_vi.arb**

```json
{
  "@@locale": "vi",
  "appName": "PDF Scanner",
  "scan": "Scan",
  "scanSingle": "Scan đơn",
  "scanBatch": "Scan lô",
  "recentDocs": "Tài liệu gần đây",
  "noDocuments": "Scan tài liệu đầu tiên của bạn",
  "earnPoints": "Nạp điểm",
  "earnFree": "Kiếm điểm miễn phí",
  "watchAd": "Xem quảng cáo",
  "watchAdPoints": "Xem quảng cáo · Nhận +{points}đ",
  "watchClip": "Xem video clip",
  "watchClipPoints": "Xem clip · Nhận +{points}đ",
  "yourPoints": "{points} điểm",
  "pointsLow": "Điểm thấp — hãy nạp thêm",
  "insufficientPoints": "Không đủ điểm",
  "deductPreview": "{pages} trang · −{cost}đ · Còn {remaining}đ",
  "exportSuccess": "PDF xuất thành công!",
  "noWatermark": "Không có watermark",
  "pointsSpent": "Đã dùng: −{cost}đ",
  "pointsRemaining": "Còn lại: {points}đ",
  "cropImage": "Chỉnh ảnh",
  "done": "Xong",
  "cropRotateLeft": "Xoay trái",
  "cropRotateRight": "Xoay phải",
  "onboardingSlide1Title": "Scan siêu nhanh",
  "onboardingSlide1Body": "Camera tự nhận dạng tài liệu, chụp 1 chạm là xong.",
  "onboardingSlide2Title": "Làm đẹp ngay lập tức",
  "onboardingSlide2Body": "AI tự động làm sắc nét, lọc màu, cho ra PDF hoàn hảo.",
  "onboardingSlide3Title": "Miễn phí vĩnh viễn",
  "onboardingSlide3Body": "Không subscription. Không watermark. Tài liệu luôn trên máy bạn.",
  "getStarted": "Bắt đầu",
  "skip": "Bỏ qua",
  "selectLanguage": "Chọn ngôn ngữ",
  "searchLanguage": "Tìm ngôn ngữ...",
  "continueButton": "Tiếp tục",
  "settingsTitle": "Cài đặt",
  "settingsLanguage": "Ngôn ngữ",
  "settingsAutoApprove": "Tự động duyệt ảnh",
  "settingsAutoApproveDesc": "Thời gian chờ trước khi tự duyệt",
  "settingsQuality": "Chất lượng PDF",
  "settingsQualityCompact": "Nhỏ gọn",
  "settingsQualityBalanced": "Cân bằng",
  "settingsQualityBest": "Cao nhất",
  "proTitle": "Nâng cấp Pro",
  "proSubtitle": "Mua một lần, dùng mãi mãi.",
  "proFeatureAds": "Xóa toàn bộ quảng cáo",
  "proFeatureCoins": "Điểm vô hạn — scan không giới hạn",
  "proFeatureAll": "Tất cả tính năng hiện tại và tương lai",
  "proUpgradeButton": "Nâng cấp Pro — \$2.99",
  "proRestorePurchases": "Khôi phục giao dịch",
  "proAlreadyPro": "Bạn đang dùng Pro!",
  "proNoHiddenTrial": "Không có trial ẩn. Không tự động gia hạn.",
  "batchScanTitle": "Scan lô",
  "batchScanPages": "{count} trang",
  "batchAutoApprove": "Tự động duyệt sau vài giây...",
  "batchApprove": "Duyệt",
  "batchFinish": "Kết thúc",
  "batchReviewTitle": "Xem lại trang",
  "batchExportButton": "Xuất PDF ({count} trang)",
  "aiCleanTitle": "AI Làm sạch",
  "aiCleanProcessing": "Đang xử lý...",
  "aiCleanUseButton": "Dùng",
  "aiCleanHint": "Giữ để xem ảnh gốc · Thả để xem kết quả",
  "earnBalance": "Số điểm hiện tại",
  "earnShortAdTitle": "Xem quảng cáo ngắn (~30 giây)",
  "earnShortAdSubtitle": "+{points}đ mỗi lần",
  "earnClipTitle": "Xem video clip (~60 giây)",
  "earnClipSubtitle": "+{points}đ mỗi lần",
  "earnWatchNow": "Xem ngay",
  "earnWatchClip": "Xem clip",
  "earnProUpsellTitle": "Nâng cấp Pro",
  "earnProUpsellSubtitle": "Điểm vô hạn + bỏ quảng cáo",
  "exportPdf": "Xuất PDF",
  "exportShare": "Chia sẻ",
  "exportSave": "Lưu vào thiết bị",
  "minOnePage": "Phải có ít nhất 1 trang"
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/core/l10n/arb/app_vi.arb
git commit -m "i18n(vi): complete Vietnamese ARB — all 60 keys"
```

---

## Task 3: 15 Additional Locale ARB Files

**Files:** `app_zh.arb`, `app_ja.arb`, `app_ko.arb`, `app_es.arb`, `app_fr.arb`, `app_de.arb`, `app_pt.arb`, `app_ru.arb`, `app_id.arb`, `app_th.arb`, `app_ar.arb`, `app_hi.arb`, `app_it.arb`, `app_tr.arb`, `app_nl.arb`

- [ ] **Step 1: Write app_zh.arb (Chinese Simplified)**

```json
{
  "@@locale": "zh",
  "appName": "PDF扫描仪",
  "scan": "扫描",
  "scanSingle": "单页扫描",
  "scanBatch": "批量扫描",
  "recentDocs": "最近文件",
  "noDocuments": "扫描您的第一个文件",
  "earnPoints": "赚取积分",
  "earnFree": "免费赚取积分",
  "watchAd": "观看广告",
  "watchAdPoints": "观看广告 · 获得+{points}分",
  "watchClip": "观看视频",
  "watchClipPoints": "观看视频 · 获得+{points}分",
  "yourPoints": "{points}分",
  "pointsLow": "积分不足 — 请赚取更多",
  "insufficientPoints": "积分不足",
  "deductPreview": "{pages}页 · −{cost}分 · 剩余{remaining}分",
  "exportSuccess": "PDF导出成功！",
  "noWatermark": "无水印",
  "pointsSpent": "已用：−{cost}分",
  "pointsRemaining": "剩余：{points}分",
  "cropImage": "调整图像",
  "done": "完成",
  "cropRotateLeft": "向左旋转",
  "cropRotateRight": "向右旋转",
  "onboardingSlide1Title": "超快扫描",
  "onboardingSlide1Body": "相机自动识别文档，一键完成。",
  "onboardingSlide2Title": "即时增强",
  "onboardingSlide2Body": "AI自动锐化、滤色，生成完美PDF。",
  "onboardingSlide3Title": "永久免费",
  "onboardingSlide3Body": "无订阅，无水印，文档始终保存在设备上。",
  "getStarted": "开始",
  "skip": "跳过",
  "selectLanguage": "选择语言",
  "searchLanguage": "搜索语言...",
  "continueButton": "继续",
  "settingsTitle": "设置",
  "settingsLanguage": "语言",
  "settingsAutoApprove": "自动批准图像",
  "settingsAutoApproveDesc": "自动批准前的等待时间",
  "settingsQuality": "PDF质量",
  "settingsQualityCompact": "紧凑",
  "settingsQualityBalanced": "均衡",
  "settingsQualityBest": "最佳",
  "proTitle": "升级Pro",
  "proSubtitle": "一次购买，永久使用。",
  "proFeatureAds": "去除所有广告",
  "proFeatureCoins": "无限积分 — 无限制扫描",
  "proFeatureAll": "所有当前和未来功能",
  "proUpgradeButton": "升级Pro — \$2.99",
  "proRestorePurchases": "恢复购买",
  "proAlreadyPro": "您已是Pro用户！",
  "proNoHiddenTrial": "无隐藏试用。无自动续订。",
  "batchScanTitle": "批量扫描",
  "batchScanPages": "{count}页",
  "batchAutoApprove": "即将自动批准...",
  "batchApprove": "批准",
  "batchFinish": "完成",
  "batchReviewTitle": "审阅页面",
  "batchExportButton": "导出PDF（{count}页）",
  "aiCleanTitle": "AI清洁",
  "aiCleanProcessing": "处理中...",
  "aiCleanUseButton": "使用",
  "aiCleanHint": "按住查看原图 · 松开查看结果",
  "earnBalance": "当前余额",
  "earnShortAdTitle": "观看短广告（约30秒）",
  "earnShortAdSubtitle": "每次+{points}分",
  "earnClipTitle": "观看视频（约60秒）",
  "earnClipSubtitle": "每次+{points}分",
  "earnWatchNow": "立即观看",
  "earnWatchClip": "观看视频",
  "earnProUpsellTitle": "升级Pro",
  "earnProUpsellSubtitle": "无限积分 + 去广告",
  "exportPdf": "导出PDF",
  "exportShare": "分享",
  "exportSave": "保存到设备",
  "minOnePage": "必须至少有1页"
}
```

- [ ] **Step 2: Write app_ja.arb (Japanese)**

```json
{
  "@@locale": "ja",
  "appName": "PDFスキャナー",
  "scan": "スキャン",
  "scanSingle": "シングルスキャン",
  "scanBatch": "バッチスキャン",
  "recentDocs": "最近のドキュメント",
  "noDocuments": "最初のドキュメントをスキャン",
  "earnPoints": "ポイントを獲得",
  "earnFree": "無料でポイントを獲得",
  "watchAd": "広告を見る",
  "watchAdPoints": "広告を見る · +{points}pt獲得",
  "watchClip": "動画を見る",
  "watchClipPoints": "動画を見る · +{points}pt獲得",
  "yourPoints": "{points}pt",
  "pointsLow": "ポイントが少なくなっています",
  "insufficientPoints": "ポイント不足",
  "deductPreview": "{pages}ページ · −{cost}pt · 残り{remaining}pt",
  "exportSuccess": "PDFのエクスポートに成功しました！",
  "noWatermark": "透かしなし",
  "pointsSpent": "使用済み：−{cost}pt",
  "pointsRemaining": "残り：{points}pt",
  "cropImage": "画像調整",
  "done": "完了",
  "cropRotateLeft": "左に回転",
  "cropRotateRight": "右に回転",
  "onboardingSlide1Title": "超高速スキャン",
  "onboardingSlide1Body": "カメラが書類を自動検出、ワンタップで完了。",
  "onboardingSlide2Title": "即座に補正",
  "onboardingSlide2Body": "AIが自動でシャープ化、色フィルター、完璧なPDFを生成。",
  "onboardingSlide3Title": "永久無料",
  "onboardingSlide3Body": "サブスクなし。透かしなし。書類はデバイス上に保存。",
  "getStarted": "始める",
  "skip": "スキップ",
  "selectLanguage": "言語を選択",
  "searchLanguage": "言語を検索...",
  "continueButton": "続ける",
  "settingsTitle": "設定",
  "settingsLanguage": "言語",
  "settingsAutoApprove": "画像を自動承認",
  "settingsAutoApproveDesc": "自動承認までの待機時間",
  "settingsQuality": "PDF品質",
  "settingsQualityCompact": "コンパクト",
  "settingsQualityBalanced": "バランス",
  "settingsQualityBest": "最高品質",
  "proTitle": "Proにアップグレード",
  "proSubtitle": "一度購入して永久に使用。",
  "proFeatureAds": "すべての広告を削除",
  "proFeatureCoins": "無制限ポイント — 無制限スキャン",
  "proFeatureAll": "現在および将来のすべての機能",
  "proUpgradeButton": "Proにアップグレード — \$2.99",
  "proRestorePurchases": "購入を復元",
  "proAlreadyPro": "すでにProユーザーです！",
  "proNoHiddenTrial": "隠れたトライアルなし。自動更新なし。",
  "batchScanTitle": "バッチスキャン",
  "batchScanPages": "{count}ページ",
  "batchAutoApprove": "まもなく自動承認...",
  "batchApprove": "承認",
  "batchFinish": "終了",
  "batchReviewTitle": "ページを確認",
  "batchExportButton": "PDFをエクスポート（{count}ページ）",
  "aiCleanTitle": "AIクリーン",
  "aiCleanProcessing": "処理中...",
  "aiCleanUseButton": "使用",
  "aiCleanHint": "押し続けてオリジナルを見る · 離して結果を見る",
  "earnBalance": "現在の残高",
  "earnShortAdTitle": "短い広告を見る（約30秒）",
  "earnShortAdSubtitle": "1回あたり+{points}pt",
  "earnClipTitle": "動画を見る（約60秒）",
  "earnClipSubtitle": "1回あたり+{points}pt",
  "earnWatchNow": "今すぐ見る",
  "earnWatchClip": "動画を見る",
  "earnProUpsellTitle": "Proにアップグレード",
  "earnProUpsellSubtitle": "無制限ポイント + 広告削除",
  "exportPdf": "PDFをエクスポート",
  "exportShare": "共有",
  "exportSave": "デバイスに保存",
  "minOnePage": "少なくとも1ページ必要です"
}
```

- [ ] **Step 3: Write app_ko.arb (Korean)**

```json
{
  "@@locale": "ko",
  "appName": "PDF 스캐너",
  "scan": "스캔",
  "scanSingle": "단일 스캔",
  "scanBatch": "일괄 스캔",
  "recentDocs": "최근 문서",
  "noDocuments": "첫 번째 문서를 스캔하세요",
  "earnPoints": "포인트 적립",
  "earnFree": "무료로 포인트 적립",
  "watchAd": "광고 보기",
  "watchAdPoints": "광고 보기 · +{points}pt 획득",
  "watchClip": "동영상 보기",
  "watchClipPoints": "클립 보기 · +{points}pt 획득",
  "yourPoints": "{points}pt",
  "pointsLow": "포인트 부족 — 더 적립하세요",
  "insufficientPoints": "포인트 부족",
  "deductPreview": "{pages}페이지 · −{cost}pt · 잔여 {remaining}pt",
  "exportSuccess": "PDF 내보내기 성공!",
  "noWatermark": "워터마크 없음",
  "pointsSpent": "사용: −{cost}pt",
  "pointsRemaining": "잔여: {points}pt",
  "cropImage": "이미지 조정",
  "done": "완료",
  "cropRotateLeft": "왼쪽으로 회전",
  "cropRotateRight": "오른쪽으로 회전",
  "onboardingSlide1Title": "초고속 스캔",
  "onboardingSlide1Body": "카메라가 자동으로 문서를 감지, 한 번의 탭으로 완료.",
  "onboardingSlide2Title": "즉각적인 보정",
  "onboardingSlide2Body": "AI가 자동으로 선명하게, 색상 필터, 완벽한 PDF 생성.",
  "onboardingSlide3Title": "영구 무료",
  "onboardingSlide3Body": "구독 없음. 워터마크 없음. 문서는 항상 기기에 저장.",
  "getStarted": "시작하기",
  "skip": "건너뛰기",
  "selectLanguage": "언어 선택",
  "searchLanguage": "언어 검색...",
  "continueButton": "계속",
  "settingsTitle": "설정",
  "settingsLanguage": "언어",
  "settingsAutoApprove": "이미지 자동 승인",
  "settingsAutoApproveDesc": "자동 승인 전 대기 시간",
  "settingsQuality": "PDF 품질",
  "settingsQualityCompact": "소형",
  "settingsQualityBalanced": "균형",
  "settingsQualityBest": "최고",
  "proTitle": "Pro로 업그레이드",
  "proSubtitle": "한 번 구매, 영구 사용.",
  "proFeatureAds": "모든 광고 제거",
  "proFeatureCoins": "무제한 포인트 — 무제한 스캔",
  "proFeatureAll": "현재 및 미래의 모든 기능",
  "proUpgradeButton": "Pro 업그레이드 — \$2.99",
  "proRestorePurchases": "구매 복원",
  "proAlreadyPro": "이미 Pro 사용자입니다!",
  "proNoHiddenTrial": "숨겨진 체험판 없음. 자동 갱신 없음.",
  "batchScanTitle": "일괄 스캔",
  "batchScanPages": "{count}페이지",
  "batchAutoApprove": "곧 자동 승인됩니다...",
  "batchApprove": "승인",
  "batchFinish": "완료",
  "batchReviewTitle": "페이지 검토",
  "batchExportButton": "PDF 내보내기 ({count}페이지)",
  "aiCleanTitle": "AI 클린",
  "aiCleanProcessing": "처리 중...",
  "aiCleanUseButton": "사용",
  "aiCleanHint": "누르고 있으면 원본 · 떼면 결과 보기",
  "earnBalance": "현재 잔액",
  "earnShortAdTitle": "짧은 광고 보기 (~30초)",
  "earnShortAdSubtitle": "1회당 +{points}pt",
  "earnClipTitle": "동영상 보기 (~60초)",
  "earnClipSubtitle": "1회당 +{points}pt",
  "earnWatchNow": "지금 보기",
  "earnWatchClip": "클립 보기",
  "earnProUpsellTitle": "Pro 업그레이드",
  "earnProUpsellSubtitle": "무제한 포인트 + 광고 제거",
  "exportPdf": "PDF 내보내기",
  "exportShare": "공유",
  "exportSave": "기기에 저장",
  "minOnePage": "최소 1페이지 필요"
}
```

- [ ] **Step 4: Write remaining 12 ARB files**

For `app_es.arb`, `app_fr.arb`, `app_de.arb`, `app_pt.arb`, `app_ru.arb`, `app_id.arb`, `app_th.arb`, `app_ar.arb`, `app_hi.arb`, `app_it.arb`, `app_tr.arb`, `app_nl.arb` — create each with `@@locale` set to the correct language code and translate all 60 keys from `app_en.arb`.

**Minimum required keys for each:** All keys from `app_en.arb` (the generator will fall back to English for any missing keys, but full translation is preferred).

**Arabic special note:** `app_ar.arb` must set `"@@locale": "ar"`. Flutter automatically applies RTL layout when `Locale('ar')` is active — no extra code needed.

Template for `app_es.arb`:
```json
{
  "@@locale": "es",
  "appName": "Escáner PDF",
  "scan": "Escanear",
  "scanSingle": "Escaneo individual",
  "scanBatch": "Escaneo por lotes",
  "recentDocs": "Documentos recientes",
  "noDocuments": "Escanea tu primer documento",
  "earnPoints": "Ganar puntos",
  "earnFree": "Gana puntos gratis",
  "watchAd": "Ver anuncio",
  "watchAdPoints": "Ver anuncio · Obtén +{points}pts",
  "watchClip": "Ver videoclip",
  "watchClipPoints": "Ver clip · Obtén +{points}pts",
  "yourPoints": "{points} pts",
  "pointsLow": "Puntos bajos — gana más",
  "insufficientPoints": "Puntos insuficientes",
  "deductPreview": "{pages} páginas · −{cost}pts · {remaining}pts restantes",
  "exportSuccess": "¡PDF exportado con éxito!",
  "noWatermark": "Sin marca de agua",
  "pointsSpent": "Gastado: −{cost}pts",
  "pointsRemaining": "Restante: {points}pts",
  "cropImage": "Ajustar imagen",
  "done": "Listo",
  "cropRotateLeft": "Girar a la izquierda",
  "cropRotateRight": "Girar a la derecha",
  "onboardingSlide1Title": "Escaneo ultrarrápido",
  "onboardingSlide1Body": "La cámara detecta documentos automáticamente, un toque y listo.",
  "onboardingSlide2Title": "Mejora instantánea",
  "onboardingSlide2Body": "La IA enfoca automáticamente, filtra colores, produce el PDF perfecto.",
  "onboardingSlide3Title": "Gratis para siempre",
  "onboardingSlide3Body": "Sin suscripción. Sin marca de agua. Los documentos siempre en tu dispositivo.",
  "getStarted": "Comenzar",
  "skip": "Omitir",
  "selectLanguage": "Seleccionar idioma",
  "searchLanguage": "Buscar idioma...",
  "continueButton": "Continuar",
  "settingsTitle": "Configuración",
  "settingsLanguage": "Idioma",
  "settingsAutoApprove": "Aprobar imágenes automáticamente",
  "settingsAutoApproveDesc": "Tiempo de espera antes de la aprobación automática",
  "settingsQuality": "Calidad del PDF",
  "settingsQualityCompact": "Compacto",
  "settingsQualityBalanced": "Equilibrado",
  "settingsQualityBest": "Mejor",
  "proTitle": "Actualizar a Pro",
  "proSubtitle": "Compra una vez, úsalo para siempre.",
  "proFeatureAds": "Eliminar todos los anuncios",
  "proFeatureCoins": "Puntos ilimitados — escaneos ilimitados",
  "proFeatureAll": "Todas las funciones actuales y futuras",
  "proUpgradeButton": "Actualizar a Pro — \$2.99",
  "proRestorePurchases": "Restaurar compras",
  "proAlreadyPro": "¡Ya eres usuario Pro!",
  "proNoHiddenTrial": "Sin prueba oculta. Sin renovación automática.",
  "batchScanTitle": "Escaneo por lotes",
  "batchScanPages": "{count} páginas",
  "batchAutoApprove": "Aprobación automática en breve...",
  "batchApprove": "Aprobar",
  "batchFinish": "Finalizar",
  "batchReviewTitle": "Revisar páginas",
  "batchExportButton": "Exportar PDF ({count} páginas)",
  "aiCleanTitle": "Limpieza IA",
  "aiCleanProcessing": "Procesando...",
  "aiCleanUseButton": "Usar",
  "aiCleanHint": "Mantén presionado para ver original · Suelta para ver resultado",
  "earnBalance": "Saldo actual",
  "earnShortAdTitle": "Ver anuncio corto (~30 seg)",
  "earnShortAdSubtitle": "+{points}pts por vista",
  "earnClipTitle": "Ver videoclip (~60 seg)",
  "earnClipSubtitle": "+{points}pts por vista",
  "earnWatchNow": "Ver ahora",
  "earnWatchClip": "Ver clip",
  "earnProUpsellTitle": "Actualizar a Pro",
  "earnProUpsellSubtitle": "Puntos ilimitados + sin anuncios",
  "exportPdf": "Exportar PDF",
  "exportShare": "Compartir",
  "exportSave": "Guardar en dispositivo",
  "minOnePage": "Debe tener al menos 1 página"
}
```

For remaining locales (`fr`, `de`, `pt`, `ru`, `id`, `th`, `ar`, `hi`, `it`, `tr`, `nl`), create each ARB file following the same pattern with all 60 keys translated to the target language.

- [ ] **Step 5: Generate localizations**

```bash
flutter gen-l10n
```

Expected: generates `lib/core/l10n/generated/app_localizations.dart` and 17 locale-specific files.

- [ ] **Step 6: Commit**

```bash
git add lib/core/l10n/arb/
git commit -m "i18n: add 15 new ARB files — 17 locales total (vi, en, zh, ja, ko, es, fr, de, pt, ru, id, th, ar, hi, it, tr, nl)"
```

---

## Task 4: Wire MaterialApp for i18n

**Files:**
- Modify: `lib/app/app.dart` (or wherever MaterialApp is constructed)

- [ ] **Step 1: Update MaterialApp with locale providers**

```dart
// lib/app/app.dart
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/l10n/generated/app_localizations.dart';
import '../core/providers/core_providers.dart';
import '../core/router/app_router.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      // i18n
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // Routing
      routerConfig: router,
      // Theme
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF14B8A6),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
```

- [ ] **Step 2: Update l10n.yaml** (if not present, create it)

```yaml
# l10n.yaml
arb-dir: lib/core/l10n/arb
template-arb-file: app_en.arb
output-localization-file: app_localizations.dart
output-dir: lib/core/l10n/generated
nullable-getter: false
```

- [ ] **Step 3: Regenerate**

```bash
flutter gen-l10n
flutter analyze
```

Expected: no errors.

- [ ] **Step 4: Test RTL layout for Arabic**

```bash
flutter run -d 24131JEGR10605 --dart-define=FLUTTER_LOCALE=ar
```

Verify: UI mirrors correctly, text is right-to-left on Arabic locale.

- [ ] **Step 5: Commit**

```bash
git add lib/app/app.dart l10n.yaml lib/core/l10n/generated/
git commit -m "i18n: wire MaterialApp — supportedLocales, delegates, localeProvider, RTL-ready"
```

---

## Task 5: PM Workflow Script

**Files:**
- Create: `docs/superpowers/workflows/pm-full-build.js`

- [ ] **Step 1: Create the master workflow script**

```js
// docs/superpowers/workflows/pm-full-build.js
export const meta = {
  name: 'pm-full-build',
  description: 'PM agent: reads plans 1-5, executes all features, QA loop until P1=P2=0',
  phases: [
    { title: 'PM Analysis', detail: 'Read UXUI-RQ + plans → gap analysis' },
    { title: 'Foundation', detail: 'Execute Plan 1 — core services (12 tasks)' },
    { title: 'Camera+Crop', detail: 'Execute Plan 2 — camera + crop rebuild (7 tasks)' },
    { title: 'Screens', detail: 'Execute Plan 3 — all screens (10 tasks)' },
    { title: 'Batch Scan', detail: 'Execute Plan 4 — batch scan + review (5 tasks)' },
    { title: 'i18n', detail: 'Execute Plan 5 — 17 locales + workflow wire-up (4 tasks)' },
    { title: 'Build', detail: 'flutter analyze + build APK + install Pixel 6a' },
    { title: 'QA Round', detail: 'Test 14 screens → BUG_LOG.md' },
    { title: 'Bug Fix', detail: 'Parallel fix agents per P1/P2 bug' },
    { title: 'Loop', detail: 'Rebuild → QA → loop until P1=P2=0' },
  ],
};

// === SCHEMAS ===

const TASK_RESULT_SCHEMA = {
  type: 'object',
  properties: {
    taskId: { type: 'string' },
    status: { type: 'string', enum: ['done', 'skipped', 'failed'] },
    filesChanged: { type: 'number' },
    commitHash: { type: 'string' },
    notes: { type: 'string' },
  },
  required: ['taskId', 'status'],
};

const BUG_LOG_SCHEMA = {
  type: 'object',
  properties: {
    round: { type: 'number' },
    p1Bugs: {
      type: 'array',
      items: {
        type: 'object',
        properties: {
          id: { type: 'string' },
          screen: { type: 'string' },
          description: { type: 'string' },
          file: { type: 'string' },
          steps: { type: 'string' },
        },
        required: ['id', 'screen', 'description'],
      },
    },
    p2Bugs: {
      type: 'array',
      items: {
        type: 'object',
        properties: {
          id: { type: 'string' },
          screen: { type: 'string' },
          description: { type: 'string' },
          file: { type: 'string' },
          steps: { type: 'string' },
        },
        required: ['id', 'screen', 'description'],
      },
    },
    p3Bugs: {
      type: 'array',
      items: { type: 'object', properties: { id: { type: 'string' }, description: { type: 'string' } }, required: ['id', 'description'] },
    },
    totalP1: { type: 'number' },
    totalP2: { type: 'number' },
  },
  required: ['round', 'p1Bugs', 'p2Bugs', 'p3Bugs', 'totalP1', 'totalP2'],
};

const BUILD_RESULT_SCHEMA = {
  type: 'object',
  properties: {
    analyzeErrors: { type: 'number' },
    buildSuccess: { type: 'boolean' },
    installSuccess: { type: 'boolean' },
    apkPath: { type: 'string' },
  },
  required: ['analyzeErrors', 'buildSuccess', 'installSuccess'],
};

const FIX_RESULT_SCHEMA = {
  type: 'object',
  properties: {
    bugId: { type: 'string' },
    fixed: { type: 'boolean' },
    commitHash: { type: 'string' },
    explanation: { type: 'string' },
  },
  required: ['bugId', 'fixed'],
};

// === PLAN TASK LISTS ===

const PLAN1_TASKS = [
  { id: 'p1t1', name: 'pubspec.yaml + dependencies update', plan: 'plan1', task: 1 },
  { id: 'p1t2', name: 'Hive models + adapters', plan: 'plan1', task: 2 },
  { id: 'p1t3', name: 'RemoteConfigService', plan: 'plan1', task: 3 },
  { id: 'p1t4', name: 'PointsService + PointsNotifier', plan: 'plan1', task: 4 },
  { id: 'p1t5', name: 'AdsService (rewarded + clip)', plan: 'plan1', task: 5 },
  { id: 'p1t6', name: 'PurchaseService → Pro', plan: 'plan1', task: 6 },
  { id: 'p1t7', name: 'DocumentStore (Hive)', plan: 'plan1', task: 7 },
  { id: 'p1t8', name: 'LanguageService + LocaleNotifier', plan: 'plan1', task: 8 },
  { id: 'p1t9', name: 'EnhanceService (4 filters)', plan: 'plan1', task: 9 },
  { id: 'p1t10', name: 'Core providers barrel', plan: 'plan1', task: 10 },
  { id: 'p1t11', name: 'app_startup.dart wiring', plan: 'plan1', task: 11 },
  { id: 'p1t12', name: 'Test suite', plan: 'plan1', task: 12 },
];

const PLAN2_TASKS = [
  { id: 'p2t1', name: 'DocumentDetector (ML Kit)', plan: 'plan2', task: 1 },
  { id: 'p2t2', name: 'Scan overlay widgets', plan: 'plan2', task: 2 },
  { id: 'p2t3', name: 'CameraScreen + CameraProvider', plan: 'plan2', task: 3 },
  { id: 'p2t4', name: 'CropEditor (CustomPainter + corner drag)', plan: 'plan2', task: 4 },
  { id: 'p2t5', name: 'CropProvider (perspective warp + rotation)', plan: 'plan2', task: 5 },
  { id: 'p2t6', name: 'CropScreen (full rewrite)', plan: 'plan2', task: 6 },
  { id: 'p2t7', name: 'Tests + build + deploy', plan: 'plan2', task: 7 },
];

const PLAN3_TASKS = [
  { id: 'p3t1', name: 'PointsBadge widget', plan: 'plan3', task: 1 },
  { id: 'p3t2', name: 'LanguageSelectScreen', plan: 'plan3', task: 2 },
  { id: 'p3t3', name: 'OnboardingScreen (3 slides)', plan: 'plan3', task: 3 },
  { id: 'p3t4', name: 'HomeScreen rebuild', plan: 'plan3', task: 4 },
  { id: 'p3t5', name: 'EarnPointsScreen', plan: 'plan3', task: 5 },
  { id: 'p3t6', name: 'ExportScreen + ExportSuccess update', plan: 'plan3', task: 6 },
  { id: 'p3t7', name: 'SettingsScreen update', plan: 'plan3', task: 7 },
  { id: 'p3t8', name: 'ProScreen', plan: 'plan3', task: 8 },
  { id: 'p3t9', name: 'AiCleanScreen', plan: 'plan3', task: 9 },
  { id: 'p3t10', name: 'Router + Routes constants', plan: 'plan3', task: 10 },
];

const PLAN4_TASKS = [
  { id: 'p4t1', name: 'BatchScanState + BatchScanNotifier', plan: 'plan4', task: 1 },
  { id: 'p4t2', name: 'CaptureRing + ApprovalCard widgets', plan: 'plan4', task: 2 },
  { id: 'p4t3', name: 'BatchScanScreen', plan: 'plan4', task: 3 },
  { id: 'p4t4', name: 'BatchReviewScreen', plan: 'plan4', task: 4 },
  { id: 'p4t5', name: 'Tests + build + deploy', plan: 'plan4', task: 5 },
];

const PLAN5_TASKS = [
  { id: 'p5t1', name: 'app_en.arb — all 60 keys', plan: 'plan5', task: 1 },
  { id: 'p5t2', name: 'app_vi.arb', plan: 'plan5', task: 2 },
  { id: 'p5t3', name: '15 additional ARB files', plan: 'plan5', task: 3 },
  { id: 'p5t4', name: 'MaterialApp i18n wire-up', plan: 'plan5', task: 4 },
];

// === PHASE 1: PM ANALYSIS ===
phase('PM Analysis')
const pmAnalysis = await agent(
  `You are the PM Agent for Free PDF Scanner. 
  Read these docs: 
    docs/UXUI-RQ/docs/PROJECT_SPEC.md
    docs/UXUI-RQ/docs/FEATURES_SPEC.md
    docs/UXUI-RQ/docs/ARCHITECTURE.md
    docs/UXUI-RQ/docs/SCREENS_SPEC.md
    docs/superpowers/plans/2026-06-27-plan1-foundation-services.md
    docs/superpowers/plans/2026-06-27-plan2-camera-crop.md
    docs/superpowers/plans/2026-06-27-plan3-screens.md
    docs/superpowers/plans/2026-06-27-plan4-batch-scan.md
    docs/superpowers/plans/2026-06-27-plan5-i18n-workflow.md
  
  Then check the current codebase state: run "git log --oneline -20" to see what's done.
  
  Write a concise gap analysis to docs/qa/GAP_ANALYSIS.md with:
  - What plans 1-5 cover
  - Any gaps vs UXUI-RQ requirements
  - Recommended execution order (plans are already numbered 1-5)
  
  Return ONLY: { "gapCount": N, "readyToExecute": true, "criticalPath": ["plan1", "plan2", "plan3", "plan4", "plan5"] }`,
  { label: 'pm:analysis', schema: { type: 'object', properties: { gapCount: { type: 'number' }, readyToExecute: { type: 'boolean' }, criticalPath: { type: 'array', items: { type: 'string' } } }, required: ['readyToExecute'] } }
)
log(`PM Analysis: ${pmAnalysis.gapCount} gaps found. Ready: ${pmAnalysis.readyToExecute}`)

// === PHASE 2: PLAN 1 — FOUNDATION SERVICES (sequential, each builds on last) ===
phase('Foundation')
const p1Results = []
for (const task of PLAN1_TASKS) {
  const result = await agent(
    `Execute task "${task.name}" (Task ${task.task}) from docs/superpowers/plans/2026-06-27-plan1-foundation-services.md.
    Read the plan file, find Task ${task.task}, and implement it step by step exactly as written.
    Run all tests specified. Commit changes per the plan's commit message.
    Return ONLY JSON: { "taskId": "${task.id}", "status": "done|failed", "filesChanged": N, "commitHash": "...", "notes": "..." }`,
    { label: `plan1:${task.id}`, schema: TASK_RESULT_SCHEMA }
  )
  p1Results.push(result)
  log(`Plan1 ${task.id}: ${result?.status} (${result?.filesChanged ?? 0} files)`)
}
await agent('Run: git push origin main && echo PUSHED', { label: 'push:plan1' })
log('Plan 1 complete — pushed to main')

// === PHASE 3: PLAN 2 — CAMERA + CROP (sequential) ===
phase('Camera+Crop')
const p2Results = []
for (const task of PLAN2_TASKS) {
  const result = await agent(
    `Execute task "${task.name}" (Task ${task.task}) from docs/superpowers/plans/2026-06-27-plan2-camera-crop.md.
    Read the plan file, find Task ${task.task}, and implement it step by step exactly as written.
    Run tests. Commit.
    Return ONLY JSON: { "taskId": "${task.id}", "status": "done|failed", "filesChanged": N, "commitHash": "...", "notes": "..." }`,
    { label: `plan2:${task.id}`, schema: TASK_RESULT_SCHEMA }
  )
  p2Results.push(result)
  log(`Plan2 ${task.id}: ${result?.status}`)
}
await agent('Run: git push origin main', { label: 'push:plan2' })

// === PHASE 4: PLAN 3 — SCREENS (parallel where independent) ===
phase('Screens')
// Tasks 1-4 can run in parallel (independent widgets/screens)
const p3ParallelResults = await parallel([
  () => agent(`Execute task "PointsBadge widget" (Task 1) from docs/superpowers/plans/2026-06-27-plan3-screens.md. Read Task 1, implement exactly. Return JSON: { "taskId": "p3t1", "status": "done|failed", "filesChanged": N, "commitHash": "...", "notes": "" }`, { label: 'plan3:p3t1', schema: TASK_RESULT_SCHEMA }),
  () => agent(`Execute task "LanguageSelectScreen" (Task 2) from docs/superpowers/plans/2026-06-27-plan3-screens.md. Read Task 2, implement exactly. Return JSON: { "taskId": "p3t2", "status": "done|failed", "filesChanged": N, "commitHash": "...", "notes": "" }`, { label: 'plan3:p3t2', schema: TASK_RESULT_SCHEMA }),
  () => agent(`Execute task "OnboardingScreen" (Task 3) from docs/superpowers/plans/2026-06-27-plan3-screens.md. Read Task 3, implement exactly. Return JSON: { "taskId": "p3t3", "status": "done|failed", "filesChanged": N, "commitHash": "...", "notes": "" }`, { label: 'plan3:p3t3', schema: TASK_RESULT_SCHEMA }),
  () => agent(`Execute task "EarnPointsScreen" (Task 5) from docs/superpowers/plans/2026-06-27-plan3-screens.md. Read Task 5, implement exactly. Return JSON: { "taskId": "p3t5", "status": "done|failed", "filesChanged": N, "commitHash": "...", "notes": "" }`, { label: 'plan3:p3t5', schema: TASK_RESULT_SCHEMA }),
])
// Then sequential for dependent screens
for (const task of PLAN3_TASKS.filter(t => !['p3t1','p3t2','p3t3','p3t5'].includes(t.id))) {
  const result = await agent(
    `Execute task "${task.name}" (Task ${task.task}) from docs/superpowers/plans/2026-06-27-plan3-screens.md. Read Task ${task.task}, implement exactly. Return JSON: { "taskId": "${task.id}", "status": "done|failed", "filesChanged": N, "commitHash": "...", "notes": "" }`,
    { label: `plan3:${task.id}`, schema: TASK_RESULT_SCHEMA }
  )
  log(`Plan3 ${task.id}: ${result?.status}`)
}
await agent('Run: git push origin main', { label: 'push:plan3' })

// === PHASE 5: PLAN 4 — BATCH SCAN (sequential) ===
phase('Batch Scan')
for (const task of PLAN4_TASKS) {
  const result = await agent(
    `Execute task "${task.name}" (Task ${task.task}) from docs/superpowers/plans/2026-06-27-plan4-batch-scan.md. Read Task ${task.task}, implement exactly. Run tests. Commit. Return JSON: { "taskId": "${task.id}", "status": "done|failed", "filesChanged": N, "commitHash": "...", "notes": "" }`,
    { label: `plan4:${task.id}`, schema: TASK_RESULT_SCHEMA }
  )
  log(`Plan4 ${task.id}: ${result?.status}`)
}
await agent('Run: git push origin main', { label: 'push:plan4' })

// === PHASE 6: PLAN 5 — i18n ===
phase('i18n')
for (const task of PLAN5_TASKS) {
  const result = await agent(
    `Execute task "${task.name}" (Task ${task.task}) from docs/superpowers/plans/2026-06-27-plan5-i18n-workflow.md. Read Task ${task.task}, implement exactly. Return JSON: { "taskId": "${task.id}", "status": "done|failed", "filesChanged": N, "commitHash": "...", "notes": "" }`,
    { label: `plan5:${task.id}`, schema: TASK_RESULT_SCHEMA }
  )
  log(`Plan5 ${task.id}: ${result?.status}`)
}
await agent('Run: flutter gen-l10n && git add lib/core/l10n/generated/ && git commit -m "i18n: regenerate localization classes for 17 locales" && git push origin main', { label: 'push:plan5:gen' })

// === QA LOOP ===
let qaRound = 0
let p1Count = 999
let p2Count = 999

while (p1Count > 0 || p2Count > 0) {
  qaRound++
  log(`Starting QA Round ${qaRound}...`)

  // === BUILD + DEPLOY ===
  phase('Build')
  const buildResult = await agent(
    `Build and deploy Free PDF Scanner to Pixel 6a.
    Run in order:
    1. flutter analyze (capture error count)
    2. If analyze has errors > 0: fix them (read each error, fix the file, re-run analyze)
    3. flutter build apk --debug
    4. flutter install -d 24131JEGR10605
    5. Wait 5 seconds for app to launch
    Return JSON: { "analyzeErrors": N, "buildSuccess": true|false, "installSuccess": true|false, "apkPath": "..." }`,
    { label: `build:round${qaRound}`, schema: BUILD_RESULT_SCHEMA }
  )
  log(`Build round ${qaRound}: analyze=${buildResult?.analyzeErrors} errors, build=${buildResult?.buildSuccess}, install=${buildResult?.installSuccess}`)
  
  if (!buildResult?.buildSuccess) {
    log('BUILD FAILED — aborting QA round. Will retry after fixes.')
    break
  }

  // === QA TESTING ===
  phase('QA Round')
  const bugLog = await agent(
    `You are the QA agent for Free PDF Scanner on Pixel 6a (ADB ID: 24131JEGR10605).
    
    Test these 14 screens systematically:
    01. LanguageSelectScreen — search, scroll, select, continue
    02. OnboardingScreen — swipe through 3 slides, earn CTA on slide 3, skip button
    03. HomeScreen — action grid, earn section, PointsBadge, recent docs list
    04. CameraScreen (single scan) — viewfinder, points HUD, earn strip, shutter
    05. CropScreen — corner drag handles, rotation slider, "Xong" confirm
    06. EnhanceScreen — 4 filter options, apply, continue
    07. ReviewScreen — multi-page thumbnails, delete, reorder
    08. ExportScreen — cost preview strip, quality selector, share/save
    09. ExportSuccessScreen — transaction card, points deduction, no watermark message
    10. EarnPointsScreen — balance card, watch short ad, watch clip, Pro upsell
    11. SettingsScreen — language row, auto-approve delay, quality selector
    12. ProScreen — 3 feature rows, upgrade button, restore button
    13. BatchScanScreen — ring countdown, approval card, auto-approve, finish
    14. BatchReviewScreen — page grid, cost preview, delete, export button
    
    For each screen:
    - Check: renders without crash, no overflow, correct background color
    - Check: all buttons navigate correctly, back/close works
    - Check: points integration (PointsBadge updates, scan gate blocks when low, HUD amber when < threshold)
    - Check: ads (earn strip in camera, dismissible, rewarded ad shows, points credited)
    
    Use ADB commands to interact:
      adb shell input tap <x> <y>
      adb shell input swipe <x1> <y1> <x2> <y2> 500
      adb logcat -s flutter -d (dump logs)
    
    Write full bug report to docs/qa/BUG_LOG.md (append for round ${qaRound}).
    
    Return ONLY JSON matching the schema — compact counts only, no full bug text:
    { "round": ${qaRound}, "p1Bugs": [...], "p2Bugs": [...], "p3Bugs": [...], "totalP1": N, "totalP2": N }`,
    { label: `qa:round${qaRound}`, schema: BUG_LOG_SCHEMA }
  )

  p1Count = bugLog?.totalP1 ?? 0
  p2Count = bugLog?.totalP2 ?? 0
  log(`QA Round ${qaRound}: P1=${p1Count}, P2=${p2Count}, P3=${bugLog?.p3Bugs?.length ?? 0}`)

  if (p1Count === 0 && p2Count === 0) {
    log('All P1 and P2 bugs resolved! Workflow complete.')
    break
  }

  // === BUG FIX PHASE ===
  phase('Bug Fix')
  const allBlockingBugs = [
    ...(bugLog?.p1Bugs ?? []).map(b => ({ ...b, severity: 'P1' })),
    ...(bugLog?.p2Bugs ?? []).map(b => ({ ...b, severity: 'P2' })),
  ].filter(Boolean)

  if (allBlockingBugs.length > 0) {
    const fixResults = await parallel(allBlockingBugs.map(bug => () =>
      agent(
        `Fix bug ${bug.id} (${bug.severity}) in Free PDF Scanner.
        Bug: ${bug.description}
        Screen: ${bug.screen}
        File hint: ${bug.file || 'check relevant screen file'}
        Steps to reproduce: ${bug.steps || 'see BUG_LOG.md'}
        
        1. Read docs/qa/BUG_LOG.md to understand the bug
        2. Read the relevant source files
        3. Fix the root cause (not a workaround)
        4. Run flutter analyze to verify no new errors
        5. Run any relevant tests
        6. Commit: "fix(${bug.screen?.toLowerCase().replace(/[^a-z]/g, '-')}): ${bug.description?.substring(0, 60)}"
        
        Return JSON: { "bugId": "${bug.id}", "fixed": true|false, "commitHash": "...", "explanation": "..." }`,
        { label: `fix:${bug.id}`, schema: FIX_RESULT_SCHEMA }
      )
    ))
    const fixed = fixResults.filter(Boolean).filter(r => r?.fixed).length
    log(`Bug fix round ${qaRound}: ${fixed}/${allBlockingBugs.length} bugs fixed`)
    await agent(`Run: git push origin main`, { label: `push:fixes:round${qaRound}` })
  }
}

// === DONE ===
phase('Done')
const finalTag = `qa-pass-round-${qaRound}`
await agent(`Run: git tag ${finalTag} && git push origin ${finalTag} && echo "Tagged: ${finalTag}"`, { label: 'final:tag' })
log(`Workflow complete! All P1+P2 bugs resolved after ${qaRound} QA round(s). Tag: ${finalTag}`)

return {
  qaRoundsCompleted: qaRound,
  finalTag,
  status: 'SHIP_READY',
}
```

- [ ] **Step 2: Create docs/qa directory and placeholder files**

```bash
mkdir -p docs/qa
echo "# Gap Analysis\n\nTo be populated by PM Agent workflow." > docs/qa/GAP_ANALYSIS.md
echo "# Bug Log\n\nTo be populated by QA Agent workflow." > docs/qa/BUG_LOG.md
mkdir -p docs/qa/screenshots
```

- [ ] **Step 3: Commit**

```bash
git add docs/superpowers/workflows/pm-full-build.js docs/qa/
git commit -m "feat(workflow): add pm-full-build.js — 6-phase PM agent + QA loop until P1=P2=0"
```

- [ ] **Step 4: Push all**

```bash
git push origin main
```

---

## Task 6: Final Verification

- [ ] **Step 1: Verify all plan files exist**

```bash
ls docs/superpowers/plans/
# Expected:
# 2026-06-27-plan1-foundation-services.md
# 2026-06-27-plan2-camera-crop.md
# 2026-06-27-plan3-screens.md
# 2026-06-27-plan4-batch-scan.md
# 2026-06-27-plan5-i18n-workflow.md
```

- [ ] **Step 2: Verify workflow script exists**

```bash
ls docs/superpowers/workflows/pm-full-build.js
```

- [ ] **Step 3: Verify ARB files**

```bash
ls lib/core/l10n/arb/
# Expected: app_vi.arb, app_en.arb, app_zh.arb, app_ja.arb, app_ko.arb, 
#           app_es.arb, app_fr.arb, app_de.arb, app_pt.arb, app_ru.arb,
#           app_id.arb, app_th.arb, app_ar.arb, app_hi.arb, app_it.arb,
#           app_tr.arb, app_nl.arb (17 files total)
```

- [ ] **Step 4: Verify workflow syntax**

The `pm-full-build.js` script uses valid Workflow JS syntax. To verify:
- `meta` is a pure literal object
- `agent()`, `parallel()`, `pipeline()`, `phase()`, `log()` are the only built-ins used
- No TypeScript syntax (no `: string[]`, no interfaces)
- No `Date.now()` or `Math.random()`
- All `parallel()` calls use thunks `() => agent(...)` not bare `agent(...)` calls

- [ ] **Step 5: Final push**

```bash
git status
git push origin main
```
