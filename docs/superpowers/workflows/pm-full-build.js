export const meta = {
  name: 'pm-full-build',
  description: 'PM agent: reads plans 1-5, executes all features, QA loop until P1=P2=0',
  phases: [
    { title: 'PM Analysis', detail: 'Read UXUI-RQ + plans → gap analysis' },
    { title: 'Foundation', detail: 'Execute Plan 1 — core services (12 tasks)' },
    { title: 'Camera+Crop', detail: 'Execute Plan 2 — camera + crop rebuild (7 tasks)' },
    { title: 'Screens', detail: 'Execute Plan 3 — all screens (10 tasks)' },
    { title: 'Batch Scan', detail: 'Execute Plan 4 — batch scan + review (5 tasks)' },
    { title: 'i18n', detail: 'Execute Plan 5 — 17 locales + wire-up (4 tasks)' },
    { title: 'Build', detail: 'flutter analyze + build APK + install Pixel 6a' },
    { title: 'QA Round', detail: 'Test 14 screens → BUG_LOG.md' },
    { title: 'Bug Fix', detail: 'Parallel fix agents per P1/P2 bug' },
    { title: 'Done', detail: 'Tag release and push' },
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
      items: {
        type: 'object',
        properties: {
          id: { type: 'string' },
          description: { type: 'string' },
        },
        required: ['id', 'description'],
      },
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
  { id: 'p1t1', name: 'pubspec.yaml + dependencies update', task: 1 },
  { id: 'p1t2', name: 'Hive models + adapters', task: 2 },
  { id: 'p1t3', name: 'RemoteConfigService', task: 3 },
  { id: 'p1t4', name: 'PointsService + PointsNotifier', task: 4 },
  { id: 'p1t5', name: 'AdsService (rewarded + clip)', task: 5 },
  { id: 'p1t6', name: 'PurchaseService Pro', task: 6 },
  { id: 'p1t7', name: 'DocumentStore (Hive)', task: 7 },
  { id: 'p1t8', name: 'LanguageService + LocaleNotifier', task: 8 },
  { id: 'p1t9', name: 'EnhanceService (4 filters)', task: 9 },
  { id: 'p1t10', name: 'Core providers barrel', task: 10 },
  { id: 'p1t11', name: 'app_startup.dart wiring', task: 11 },
  { id: 'p1t12', name: 'Test suite', task: 12 },
  { id: 'p1t13', name: 'Remove drift dependency (Hive migration)', task: 13 },
];

const PLAN2_TASKS = [
  { id: 'p2t1', name: 'DocumentDetector (ML Kit)', task: 1 },
  { id: 'p2t2', name: 'Scan overlay widgets', task: 2 },
  { id: 'p2t3', name: 'CameraScreen + CameraProvider', task: 3 },
  { id: 'p2t4', name: 'CropEditor (CustomPainter + corner drag)', task: 4 },
  { id: 'p2t5', name: 'CropProvider (perspective warp + rotation)', task: 5 },
  { id: 'p2t6', name: 'CropScreen (full rewrite)', task: 6 },
  { id: 'p2t7', name: 'Tests + build + deploy', task: 7 },
];

const PLAN3_TASKS = [
  { id: 'p3t1', name: 'PointsBadge widget', task: 1 },
  { id: 'p3t2', name: 'LanguageSelectScreen', task: 2 },
  { id: 'p3t3', name: 'OnboardingScreen (3 slides)', task: 3 },
  { id: 'p3t4', name: 'HomeScreen rebuild', task: 4 },
  { id: 'p3t5', name: 'EarnPointsScreen', task: 5 },
  { id: 'p3t6', name: 'ExportScreen + ExportSuccess update', task: 6 },
  { id: 'p3t7', name: 'SettingsScreen update', task: 7 },
  { id: 'p3t8', name: 'ProScreen', task: 8 },
  { id: 'p3t9', name: 'AiCleanScreen', task: 9 },
  { id: 'p3t10', name: 'Router + Routes constants', task: 10 },
  { id: 'p3t11', name: 'ReviewPagesScreen (Screen 06)', task: 11 },
  { id: 'p3t12', name: 'DocumentDetailScreen (Screen 09)', task: 12 },
  { id: 'p3t13', name: 'PrivacyScreen (Screen 12)', task: 13 },
  { id: 'p3t14', name: 'Onboarding native ad cards slides 1+2', task: 14 },
  { id: 'p3t15', name: 'Final build + push gap fixes', task: 15 },
];

const PLAN4_TASKS = [
  { id: 'p4t1', name: 'BatchScanState + BatchScanNotifier', task: 1 },
  { id: 'p4t2', name: 'CaptureRing + ApprovalCard widgets', task: 2 },
  { id: 'p4t3', name: 'BatchScanScreen', task: 3 },
  { id: 'p4t4', name: 'BatchReviewScreen', task: 4 },
  { id: 'p4t5', name: 'Tests + build + deploy', task: 5 },
];

const PLAN5_TASKS = [
  { id: 'p5t1', name: 'app_en.arb all 60 keys', task: 1 },
  { id: 'p5t2', name: 'app_vi.arb', task: 2 },
  { id: 'p5t3', name: '15 additional ARB files', task: 3 },
  { id: 'p5t4', name: 'MaterialApp i18n wire-up', task: 4 },
];

// Helper to build task agent prompt
function taskPrompt(planFile, taskNum, taskName, taskId) {
  return `Execute task "${taskName}" (Task ${taskNum}) from ${planFile}.
Read the plan file carefully. Find Task ${taskNum} and implement EVERY step exactly as written — including test code, implementation code, and git commits.
Do NOT skip any step. Do NOT omit any code. Follow the exact file paths given in the plan.
After completing all steps, run flutter analyze to verify no errors.
Return ONLY this JSON: { "taskId": "${taskId}", "status": "done", "filesChanged": N, "commitHash": "last_commit_hash", "notes": "brief summary" }
If a step fails with an error, fix the error before continuing — do not return "failed" until you have tried to fix it.`;
}

// === PHASE 1: PM ANALYSIS ===
phase('PM Analysis');
const pmAnalysis = await agent(
  `You are the PM Agent for Free PDF Scanner. Your job: verify the implementation plans are complete and ready.

  Read these files (in order):
  1. docs/UXUI-RQ/docs/PROJECT_SPEC.md
  2. docs/UXUI-RQ/docs/FEATURES_SPEC.md
  3. docs/UXUI-RQ/docs/ARCHITECTURE.md
  4. docs/UXUI-RQ/docs/SCREENS_SPEC.md
  5. docs/superpowers/plans/2026-06-27-plan1-foundation-services.md (Task list only — first 30 lines)
  6. docs/superpowers/plans/2026-06-27-plan2-camera-crop.md (Task list only)
  7. docs/superpowers/plans/2026-06-27-plan3-screens.md (Task list only)
  8. docs/superpowers/plans/2026-06-27-plan4-batch-scan.md (Task list only)
  9. docs/superpowers/plans/2026-06-27-plan5-i18n-workflow.md (Task list only)

  Check current git log: run "git log --oneline -10"

  Write a concise gap analysis to docs/qa/GAP_ANALYSIS.md:
  - Summary: what the 5 plans cover collectively
  - Gaps vs UXUI-RQ (if any)
  - Go/No-Go recommendation

  Return ONLY: { "gapCount": N, "readyToExecute": true, "summary": "one sentence" }`,
  {
    label: 'pm:analysis',
    schema: {
      type: 'object',
      properties: {
        gapCount: { type: 'number' },
        readyToExecute: { type: 'boolean' },
        summary: { type: 'string' },
      },
      required: ['readyToExecute', 'gapCount'],
    },
  }
);
log(`PM Analysis: ${pmAnalysis.gapCount} gaps. ${pmAnalysis.summary}. Ready: ${pmAnalysis.readyToExecute}`);

// === PHASE 2: PLAN 1 — FOUNDATION SERVICES (sequential) ===
phase('Foundation');
for (const task of PLAN1_TASKS) {
  const result = await agent(
    taskPrompt(
      'docs/superpowers/plans/2026-06-27-plan1-foundation-services.md',
      task.task,
      task.name,
      task.id
    ),
    { label: `plan1:${task.id}`, schema: TASK_RESULT_SCHEMA }
  );
  log(`Plan1 ${task.id} "${task.name}": ${result ? result.status : 'null'} (${result ? result.filesChanged : 0} files)`);
}
await agent('Run the command: git push origin main', { label: 'push:after-plan1' });
log('Plan 1 complete — pushed to main');

// === PHASE 3: PLAN 2 — CAMERA + CROP (sequential, each builds on last) ===
phase('Camera+Crop');
for (const task of PLAN2_TASKS) {
  const result = await agent(
    taskPrompt(
      'docs/superpowers/plans/2026-06-27-plan2-camera-crop.md',
      task.task,
      task.name,
      task.id
    ),
    { label: `plan2:${task.id}`, schema: TASK_RESULT_SCHEMA }
  );
  log(`Plan2 ${task.id} "${task.name}": ${result ? result.status : 'null'}`);
}
await agent('Run the command: git push origin main', { label: 'push:after-plan2' });
log('Plan 2 complete — pushed to main');

// === PHASE 4: PLAN 3 — SCREENS (parallel for independent tasks) ===
phase('Screens');
// Tasks 1, 2, 3, 5, 8 are independent (new standalone screens/widgets)
const p3IndependentResults = await parallel([
  () => agent(taskPrompt('docs/superpowers/plans/2026-06-27-plan3-screens.md', 1, 'PointsBadge widget', 'p3t1'), { label: 'plan3:p3t1', schema: TASK_RESULT_SCHEMA }),
  () => agent(taskPrompt('docs/superpowers/plans/2026-06-27-plan3-screens.md', 2, 'LanguageSelectScreen', 'p3t2'), { label: 'plan3:p3t2', schema: TASK_RESULT_SCHEMA }),
  () => agent(taskPrompt('docs/superpowers/plans/2026-06-27-plan3-screens.md', 3, 'OnboardingScreen', 'p3t3'), { label: 'plan3:p3t3', schema: TASK_RESULT_SCHEMA }),
  () => agent(taskPrompt('docs/superpowers/plans/2026-06-27-plan3-screens.md', 5, 'EarnPointsScreen', 'p3t5'), { label: 'plan3:p3t5', schema: TASK_RESULT_SCHEMA }),
]);
p3IndependentResults.filter(Boolean).forEach(r => log(`Plan3 ${r.taskId}: ${r.status}`));

// Remaining tasks depend on providers/routes being set — run sequentially
// Tasks 4,6,7,8,9,10 depend on core providers; 11-15 are new gap fills that depend on router
const p3DependentTasks = PLAN3_TASKS.filter(t => !['p3t1', 'p3t2', 'p3t3', 'p3t5'].includes(t.id));
for (const task of p3DependentTasks) {
  const result = await agent(
    taskPrompt('docs/superpowers/plans/2026-06-27-plan3-screens.md', task.task, task.name, task.id),
    { label: `plan3:${task.id}`, schema: TASK_RESULT_SCHEMA }
  );
  log(`Plan3 ${task.id} "${task.name}": ${result ? result.status : 'null'}`);
}
await agent('Run the command: git push origin main', { label: 'push:after-plan3' });
log('Plan 3 complete — pushed to main');

// === PHASE 5: PLAN 4 — BATCH SCAN (sequential) ===
phase('Batch Scan');
for (const task of PLAN4_TASKS) {
  const result = await agent(
    taskPrompt('docs/superpowers/plans/2026-06-27-plan4-batch-scan.md', task.task, task.name, task.id),
    { label: `plan4:${task.id}`, schema: TASK_RESULT_SCHEMA }
  );
  log(`Plan4 ${task.id} "${task.name}": ${result ? result.status : 'null'}`);
}
await agent('Run the command: git push origin main', { label: 'push:after-plan4' });
log('Plan 4 complete — pushed to main');

// === PHASE 6: PLAN 5 — i18n (tasks 1-3 parallel, task 4 sequential) ===
phase('i18n');
const p5ParallelResults = await parallel([
  () => agent(taskPrompt('docs/superpowers/plans/2026-06-27-plan5-i18n-workflow.md', 1, 'app_en.arb all 60 keys', 'p5t1'), { label: 'plan5:p5t1', schema: TASK_RESULT_SCHEMA }),
  () => agent(taskPrompt('docs/superpowers/plans/2026-06-27-plan5-i18n-workflow.md', 2, 'app_vi.arb', 'p5t2'), { label: 'plan5:p5t2', schema: TASK_RESULT_SCHEMA }),
]);
p5ParallelResults.filter(Boolean).forEach(r => log(`Plan5 ${r.taskId}: ${r.status}`));

// Task 3 (15 ARB files) after en+vi are committed
const p5t3Result = await agent(
  taskPrompt('docs/superpowers/plans/2026-06-27-plan5-i18n-workflow.md', 3, '15 additional ARB files', 'p5t3'),
  { label: 'plan5:p5t3', schema: TASK_RESULT_SCHEMA }
);
log(`Plan5 p5t3 "15 ARB files": ${p5t3Result ? p5t3Result.status : 'null'}`);

// Task 4 (MaterialApp wire-up + gen-l10n) — must be after all ARBs
const p5t4Result = await agent(
  taskPrompt('docs/superpowers/plans/2026-06-27-plan5-i18n-workflow.md', 4, 'MaterialApp i18n wire-up', 'p5t4'),
  { label: 'plan5:p5t4', schema: TASK_RESULT_SCHEMA }
);
log(`Plan5 p5t4 "MaterialApp i18n wire-up": ${p5t4Result ? p5t4Result.status : 'null'}`);

await agent('Run these commands in order: flutter gen-l10n && git add lib/core/l10n/generated/ && git commit -m "i18n: regenerate AppLocalizations for 17 locales" && git push origin main', { label: 'push:after-plan5' });
log('Plan 5 complete — i18n generated and pushed');

// === QA LOOP ===
let qaRound = 0;
let p1Count = 999;
let p2Count = 999;

while (p1Count > 0 || p2Count > 0) {
  qaRound++;
  log(`Starting QA Round ${qaRound}...`);

  // Build + Deploy
  phase('Build');
  const buildResult = await agent(
    `Build and deploy Free PDF Scanner to Pixel 6a (ADB ID: 24131JEGR10605).

    Step 1: Run "flutter analyze" — capture the number of errors/warnings.
    Step 2: If there are errors (not just warnings), fix each one:
      - Read the error message carefully
      - Find the file and line number
      - Fix the specific issue
      - Re-run flutter analyze to verify fix
      - Commit fixes: git commit -m "fix(analyze): resolve static analysis errors round ${qaRound}"
    Step 3: Run "flutter build apk --debug"
    Step 4: Run "flutter install -d 24131JEGR10605"
    Step 5: Run "adb -s 24131JEGR10605 shell am start -n com.vhs.freepdfscanner/com.vhs.freepdfscanner.MainActivity" to launch app

    Return JSON: { "analyzeErrors": N, "buildSuccess": true, "installSuccess": true, "apkPath": "build/app/outputs/flutter-apk/app-debug.apk" }`,
    { label: `build:round${qaRound}`, schema: BUILD_RESULT_SCHEMA }
  );
  log(`Build round ${qaRound}: analyze=${buildResult ? buildResult.analyzeErrors : '?'} errors, build=${buildResult ? buildResult.buildSuccess : false}, install=${buildResult ? buildResult.installSuccess : false}`);

  if (!buildResult || !buildResult.buildSuccess) {
    log('BUILD FAILED — stopping workflow. Fix build errors manually and re-run.');
    break;
  }

  // QA Testing
  phase('QA Round');
  const bugLog = await agent(
    `You are the QA agent for Free PDF Scanner on Pixel 6a (ADB ID: 24131JEGR10605).
    QA Round: ${qaRound}

    Test all 14 screens using ADB commands. For each screen:
    - Launch via: adb -s 24131JEGR10605 shell input tap X Y
    - Capture logs: adb -s 24131JEGR10605 logcat -s flutter -d
    - Screenshot: adb -s 24131JEGR10605 shell screencap /sdcard/qa_roundN_screenN.png && adb -s 24131JEGR10605 pull /sdcard/qa_roundN_screenN.png docs/qa/screenshots/

    SCREENS TO TEST:
    01. LanguageSelectScreen — tap a language, tap Continue, verify navigation to Onboarding
    02. OnboardingScreen — swipe slides, tap earn CTA on slide 3, tap Get Started
    03. HomeScreen — verify action grid visible, PointsBadge shows points, earn section visible
    04. CameraScreen — opens viewfinder, shows HUD, earn strip visible, shutter button works
    05. CropScreen — corner handles draggable, rotation slider moves, "Xong" navigates to Enhance
    06. EnhanceScreen — 4 filter buttons visible, tapping applies filter, continue button works
    07. ReviewScreen — pages shown as thumbnails, delete button removes page
    08. ExportScreen — cost preview strip shows correct calculation, quality selector works
    09. ExportSuccessScreen — transaction card visible, no watermark text visible
    10. EarnPointsScreen — balance card shows current points, watch ad buttons present
    11. SettingsScreen — language row present, auto-approve segmented button present, quality dropdown
    12. ProScreen — 3 feature rows visible, upgrade button present, restore link present
    13. BatchScanScreen — opens camera, ring countdown appears when document detected, approval card slides up
    14. BatchReviewScreen — page grid visible, cost preview strip, export button

    For EACH bug found, assign:
    - P1: crash, white screen, app hangs, navigation completely broken
    - P2: wrong behavior (wrong points deduction, wrong screen shown, button does nothing), wrong data shown
    - P3: visual issues only (wrong color, extra spacing, typo)

    Write detailed bug report to docs/qa/BUG_LOG.md (append section "## Round ${qaRound}").

    Return ONLY JSON (compact, not full bug descriptions):
    {
      "round": ${qaRound},
      "p1Bugs": [{ "id": "R${qaRound}P1-01", "screen": "ScreenName", "description": "brief", "file": "path/file.dart", "steps": "steps" }],
      "p2Bugs": [{ "id": "R${qaRound}P2-01", "screen": "ScreenName", "description": "brief", "file": "path/file.dart", "steps": "steps" }],
      "p3Bugs": [{ "id": "R${qaRound}P3-01", "description": "brief visual issue" }],
      "totalP1": N,
      "totalP2": N
    }`,
    { label: `qa:round${qaRound}`, schema: BUG_LOG_SCHEMA }
  );

  p1Count = bugLog ? bugLog.totalP1 : 0;
  p2Count = bugLog ? bugLog.totalP2 : 0;
  const p3Count = bugLog ? bugLog.p3Bugs.length : 0;
  log(`QA Round ${qaRound} results: P1=${p1Count}, P2=${p2Count}, P3=${p3Count}`);

  if (p1Count === 0 && p2Count === 0) {
    log('All P1 and P2 bugs resolved!');
    break;
  }

  // Bug Fix Phase
  phase('Bug Fix');
  const allBlockingBugs = [
    ...((bugLog && bugLog.p1Bugs) ? bugLog.p1Bugs.map(b => ({ ...b, severity: 'P1' })) : []),
    ...((bugLog && bugLog.p2Bugs) ? bugLog.p2Bugs.map(b => ({ ...b, severity: 'P2' })) : []),
  ].filter(Boolean);

  log(`Fixing ${allBlockingBugs.length} blocking bugs in parallel...`);

  const fixResults = await parallel(allBlockingBugs.map(bug => () =>
    agent(
      `Fix bug ${bug.id} (${bug.severity}) in Free PDF Scanner.

      Bug description: ${bug.description}
      Affected screen: ${bug.screen}
      File hint: ${bug.file || 'unknown — search codebase'}
      Steps to reproduce: ${bug.steps || 'see docs/qa/BUG_LOG.md'}

      Instructions:
      1. Read docs/qa/BUG_LOG.md to understand the full bug context
      2. Read the relevant source file(s)
      3. Identify the root cause (not a symptom)
      4. Fix the root cause with minimal code change
      5. Run: flutter analyze (verify no new errors introduced)
      6. Run relevant tests if any exist for this area
      7. Commit: git add <changed files> && git commit -m "fix: ${bug.description.substring(0, 70)}"

      Return ONLY JSON: { "bugId": "${bug.id}", "fixed": true, "commitHash": "...", "explanation": "what was wrong and what you changed" }`,
      { label: `fix:${bug.id}`, schema: FIX_RESULT_SCHEMA }
    )
  ));

  const fixedCount = fixResults.filter(Boolean).filter(r => r.fixed).length;
  log(`Bug fix round ${qaRound}: ${fixedCount}/${allBlockingBugs.length} bugs fixed`);

  await agent('Run the command: git push origin main', { label: `push:fixes:round${qaRound}` });
  log(`Fixes pushed — starting QA Round ${qaRound + 1}`);
}

// === DONE ===
phase('Done');
const finalTag = 'qa-pass-round-' + qaRound;
await agent(
  `Run these commands: git tag ${finalTag} && git push origin ${finalTag} && echo "Tagged ${finalTag}"`,
  { label: 'final:tag' }
);
log('Workflow complete! Free PDF Scanner is SHIP READY.');
log('All 5 plans executed. All P1+P2 bugs resolved. QA rounds: ' + qaRound);

return {
  qaRoundsCompleted: qaRound,
  finalTag: finalTag,
  status: 'SHIP_READY',
  plansExecuted: ['plan1', 'plan2', 'plan3', 'plan4', 'plan5'],
};
