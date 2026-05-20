# Inline Word Lookup Design

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this spec task-by-task.

**Goal:** Allow users to look up any word during reading without leaving the article, and optionally add it to their wordbook.

**Core interaction:** Floating button → Search bar → Inline result card → Tap outside to dismiss

**Status flow:**
```
FloatingButton ──tap──→ SearchBar ──enter──→ ResultCard + SearchBar ──tap-outside──→ FloatingButton
```

---

## Components

### FloatingSearchButton
- **Position:** bottom-right of the reading content area (within a Stack)
- **Size:** 40×40 circle
- **Visual:** Semi-transparent tinted background, low opacity (alpha ~0.85)
- **Icon:** 🔍
- **Tap:** Expands into `WordSearchBar`, hides itself

### WordSearchBar
- **Position:** Fixed at bottom of the reading screen
- **Appearance:** Rounded rectangle (radius 14), white background, thin border + subtle shadow
- **Content:** 🔍 icon + text input field + return-key hint
- **Submission:** On Enter, calls `WordRepository.findWord()` with the current scope
- **Max length:** 50 characters

### LookupResultCard
- **Position:** Above the search bar (separated by ~8px gap)
- **Appearance:** Rounded rectangle (radius 14), white background, shadow, border
- **Content blocks:**
  - Word + phonetic + part-of-speech badge (row, top)
  - Definition(s) — multiple senses separated by · (middle)
  - Etymology / root breakdown (optional, inside tinted container)
  - Collocation (optional, inside tinted container)
  - "加入单词本" button + "关闭" button (row, bottom)
- **Dismiss:** Tap outside the card area → both card + search bar collapse back to floating button
- **Not-found state:** Show "未在词库中找到该单词" with a neutral icon
- **Already-added state:** Button shows "已加入 ✓" with green styling, disabled

---

## Data Flow

```
User types word + presses Enter
        │
        ▼
WordRepository.findWord(text, scopeType, scopeId)
  ┌─────┴─────┐
  │           │
  Found    Not Found
  │           │
  ▼           ▼
Show card  Show "not found"
  │           │
  ▼           ▼
User taps   User taps
"加入单词本"  "关闭" or outside
  │           │
  ▼           ▼
ReviewRepo   Collapse to
.addUserWord floating button
```

**Search behavior:**
- Case-insensitive — convert user input to lowercase before matching
- Search within current article's scope (scopeType + scopeId) first
- If not found in current scope, also search across all scopes as fallback

**Add-to-wordbook behavior:**
- Creates `UserWord` with `WordStatus.new_`
- Uses the article's scope (scopeType, scopeId) for the word entry
- Button shows immediate feedback: text changes to "已加入 ✓", turns green, disabled

---

## Files to Modify

### New: `lib/presentation/widgets/inline_word_search.dart`
A single `InlineWordSearch` StatefulWidget that encapsulates all search state:

```dart
class InlineWordSearch extends StatefulWidget {
  final ScopeType scopeType;
  final String scopeId;
  final WordRepository wordRepository;
  final ReviewRepository reviewRepository;

  const InlineWordSearch({
    super.key,
    required this.scopeType,
    required this.scopeId,
    required this.wordRepository,
    required this.reviewRepository,
  });
}
```

**Internal state:** `_isOpen` (bool), `_query` (String), `_result` (Word?), `_isAdded` (Set<String>), `_isSearching` (bool), `_notFound` (bool)

**Widget tree:**
```
Positioned(bottom: EdgeInsets, child: Column(mainAxisSize: min, children: [
  ?LookupResultCard   // shown when result is available
  WordSearchBar       // shown when _isOpen
  ?FloatingSearchButton // shown when !_isOpen
]))
```

**Animations:** (optional — can be added later)
- Floating button → search bar: cross-fade
- Result card: slide-up + fade-in

### Modified: `lib/presentation/screens/reading_screen.dart`
- Change `body: FutureBuilder(...)` → `body: Stack(children: [FutureBuilder(...), InlineWordSearch(...)])`
- Pass `wordRepository` and `reviewRepository` from `ref.read()`
- No other changes to existing logic

### Modified: `lib/core/database/daos.dart` (WordDao)
- Add `findWordCaseInsensitive(String text)` — wraps `findWord` with LOWER() comparison
- Or modify existing `findWord` to be case-insensitive (preferred)

### Modified: `lib/data/repositories/word_repo_impl.dart`
- Update `findWord()` to search case-insensitively
- Add fallback search across all scopes

---

## Error & Edge Cases

| Case | Behavior |
|------|----------|
| Empty input | Ignore submission, keep search bar open |
| Word not in DB | Show "未在词库中找到该单词" card with dismiss button |
| Network/DB error | Show "查询失败" with retry option |
| Word already in wordbook | Button shows "已加入 ✓" (green), disabled |
| Multiple senses | Show all definitions separated by · |
| Very long word name | Ellipsize at 40 chars, full text in tooltip |
| Keyboard obscuring | resizeToAvoidBottomInset default handles this |

## Out of Scope (YAGNI)

- Web-based dictionary lookup (offline-only)
- Auto-suggest / typeahead
- Search history
- Pronunciation audio
- Batch add to wordbook
