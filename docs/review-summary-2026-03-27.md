# Review Summary — Trading Discipline Companion

**Ngày:** 2026-03-27
**Repo:** trading-discipline (renamed từ restorefoto)
**Trạng thái:** CEO Review + Eng Review CLEARED. Sẵn sàng implement.

---

## Mục tiêu

Xây dựng Flutter mobile app giúp crypto traders Việt Nam kiểm soát FOMO, revenge trading, và panic selling. App hoạt động như một "CBT-for-traders" (liệu pháp hành vi nhận thức cho trader), can thiệp ngay tại thời điểm trader sắp đưa ra quyết định bốc đồng.

**Target user:** Crypto trader mới (1-2 năm kinh nghiệm), 20-35 tuổi, dùng Binance/Bybit, đã mất tiền nhiều lần vì FOMO.

**Positioning:** Vietnamese-first, offline-first, privacy-focused. Khác biệt với Lock In (lockin.trade) — Lock In là analytics ("bạn đang sai"), app này là therapy ("hãy xử lý cảm xúc trước khi hành động").

---

## Việc đã làm

### 1. CEO Review (`/plan-ceo-review`)

**Landscape check:**
- Tìm thấy competitor trực tiếp: Lock In (lockin.trade) — "real-time decision intelligence layer" cho traders
- Lock In là English, cloud-based, analytics-focused
- Kết luận: cần positioning khác biệt rõ ràng

**Premise challenge:**
- Chọn hướng D) Vietnamese-first + CBT emotion processing
- Lock In = analytics, app này = therapy. Hai sản phẩm bổ sung nhau, không cạnh tranh trực tiếp

**Mode:** SELECTIVE EXPANSION — giữ scope hiện tại, cherry-pick thêm expansions

**5 Expansion proposals:**

| # | Proposal | Effort | Quyết định |
|---|----------|--------|-----------|
| 1 | Onboarding Quiz (3 personality profiles) | S | ACCEPTED |
| 2 | Haptic feedback + sound cho breathing | S | ACCEPTED |
| 3 | "Hồi ký FOMO" weekly summary | S | ACCEPTED |
| 4 | Homescreen widget 1-tap FOMO Reset | L | DEFERRED → Phase 2 |
| 5 | Streak Shield gamification | S | ACCEPTED |

**10 review sections hoàn thành:**
- Architecture: 2 issues (widget data sharing, DB backup) → resolved
- Error Map: 8 error paths mapped, 4 gaps → all resolved
- Security: 1 issue (notification privacy on lock screen) → resolved
- Data Flow: 10 edge cases mapped, 3 gaps → resolved
- Code Quality: 1 issue (List<bool> → Map<String,bool>) → resolved
- Tests: diagram produced, priorities identified
- Performance: 1 issue (missing indexes) → noted
- Observability: 1 gap (no crash reporting) → Firebase added
- Deploy: 0 risks
- Design: 1 issue (empty state for Patterns tab) → resolved

**Outside voice (Claude subagent):** 14 findings. 3 cross-model tensions resolved:
1. Isar → Drift/SQLite (Isar maintainer risk)
2. Widget deferred to Phase 2 (unvalidated value for L effort)
3. Cooldown: 2-min fixed → 1-min default, configurable

**CEO plan persisted:** `~/.gstack/projects/restorefoto/ceo-plans/2026-03-27-trading-psychology-companion.md`

---

### 2. Eng Review (`/plan-eng-review`)

**Step 0 — Scope challenge:**
- 32 files estimated (structural cho Flutter, không overbuilt)
- State management chưa specified → quyết định: **Riverpod**
- Search check: tất cả packages là Layer 1 (standard Flutter ecosystem)

**Architecture decisions locked:**

| Quyết định | Giá trị | Lý do |
|-----------|---------|-------|
| State management | Riverpod | Lightweight reactive, tốt với Drift streams |
| Database | Drift/SQLite | Actively maintained, SQL-based, Postgres migration path |
| DailyStats | Computed view (không stored table) | 1 source of truth, giảm stale data risk |
| Gate checks | Map<String, bool> | Extensible cho personality profiles |
| Emotion field | Dart enum + Drift intEnum | Type-safe, queryable |
| Trigger field | trigger_tag (enum) + trigger_note (String?) | Tách queryable tag và free-text context |
| Cooldown | 1-min default, configurable 1-5 min | Outside voice: 2-min quá lâu cho crypto |
| Timer state | Persist to Drift on app pause | Survive app kill, resume on next open |
| Analytics | Firebase Crashlytics + Analytics | Free tier, SDK-only (không cần backend) |
| Notifications | Generic titles on lock screen | Privacy cho traders |

**Section reviews:**
- Architecture: 2 issues (DailyStats computed, timer lifecycle) → resolved
- Code Quality: 2 issues (emotion enum, trigger split) → resolved
- Tests: 54 test cases identified (37 unit, 17 widget, 8 E2E) — greenfield, all gaps expected
- Performance: 0 issues, indexes noted for Drift schema

**Files tạo trong review:**
- `CLAUDE.md` — project config cho Claude Code sessions
- `TODOS.md` — 3 deferred items

---

## Kết quả

### Review Readiness Dashboard

```
+====================================================================+
|                    REVIEW READINESS DASHBOARD                       |
+====================================================================+
| Review          | Runs | Last Run            | Status        | Req  |
|-----------------|------|---------------------|---------------|------|
| Eng Review      |  1   | 2026-03-27          | CLEAR (PLAN)  | YES  |
| CEO Review      |  1   | 2026-03-27          | CLEAR         | no   |
| Design Review   |  0   | —                   | —             | no   |
| Outside Voice   |  1   | 2026-03-27          | ISSUES (claude)| no  |
+--------------------------------------------------------------------+
| VERDICT: CLEARED — ready to implement                               |
+====================================================================+
```

### Tổng hợp issues

- **Issues found:** CEO=10, Eng=4. **Total: 14**
- **Critical gaps:** 0
- **Unresolved decisions:** 0
- **Scope changes:** 4 expansions accepted, 1 deferred, 3 cross-model revisions

### TODOS còn lại

| Priority | Item | Effort |
|----------|------|--------|
| P1 | Re-spec data model cho Drift/SQLite schema | S (CC: ~15 min) |
| P2 | Competitive deep dive Lock In (lockin.trade) | S (human: 2h) |
| Deferred | Homescreen widget iOS + Android | L (Phase 2) |

### Files trong repo

```
trading-discipline/
├── CLAUDE.md                    # Project config cho CC
├── TODOS.md                     # Deferred items
├── docs/
│   └── review-summary-2026-03-27.md   # File này
└── plans/
    ├── design-trading-psychology-companion.md  # Full plan + review report
    ├── wireframe.html            # 3-screen wireframe source
    └── wireframe.png             # 3-screen wireframe screenshot
```

### Phased Execution Plan

**Phase 0 (Days 1-2):** User interviews — tìm 5 crypto traders đã mất tiền gần đây
**Phase 1 (Days 3-7):** Behavioral Core — Gate + FOMO Reset + Emotion Log + Quiz + Streak + Weekly Summary
**Phase 2 (Days 8-21):** Intelligence Layer — Supabase sync + pattern detection + widget
**Phase 3 (Week 3+):** Monetization — RevenueCat + ASO + App Store submission

---

## Next Step

Restart Claude Code từ root repo và bắt đầu implement Phase 1. `CLAUDE.md` có đầy đủ architecture decisions. Plan file có review report. Sẵn sàng code.
