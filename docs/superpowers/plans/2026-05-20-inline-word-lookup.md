# Inline Word Lookup Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Allow users to look up any word during reading via a floating search button, and optionally add it to their wordbook.

**Architecture:** A stateful `InlineWordSearch` widget overlays the reading screen body via a `Stack`. It exposes three states: collapsed floating button → expanded search bar → inline result card. Search is case-insensitive with fallback across all scopes.

**Tech Stack:** Flutter, Drift (database), Riverpod

---

### Task 1: Add case-insensitive word search to DAO

**Files:**
- Modify: `lib/core/database/daos.dart`

**Changes to `WordDao`:**
- Modify `findWord` to use case-insensitive matching via Drift's `caseSensitive: false`
- Add `findWordAnyScope` method for fallback search across all scopes

- [ ] **Step 1: Modify `findWord` for case-insensitive matching**

Change line 62 from `t.word.equals(text)` to `t.word.equals(text, caseSensitive: false)`:

```dart
Future<WordTableData?> findWord(
    String text, String scopeType, String scopeId) {
  return (select(wordTable)
        ..where((t) =>
            t.word.equals(text, caseSensitive: false) &
            t.scopeType.equals(scopeType) &
            t.scopeId.equals(scopeId)))
      .getSingleOrNull();
}
```

- [ ] **Step 2: Add `findWordAnyScope` method**

Add after `findWord` (~line 66):

```dart
Future<WordTableData?> findWordAnyScope(String text) {
  return (select(wordTable)
        ..where((t) => t.word.equals(text, caseSensitive: false)))
      .getSingleOrNull();
}
```

- [ ] **Step 3: Verify with analyzer**

Run: `dart analyze lib/core/database/daos.dart`

Expected: No issues.

- [ ] **Step 4: Commit**

```bash
git add lib/core/database/daos.dart
git commit -m "feat: add case-insensitive word search to WordDao"
```

---

### Task 2: Update WordRepositoryImpl.findWord with fallback

**Files:**
- Modify: `lib/data/repositories/word_repo_impl.dart`

**Changes:**
- Update `findWord` to first search current scope case-insensitively, then fallback to all scopes

- [ ] **Step 1: Update `findWord` method**

Replace the existing `findWord` (lines 23-27):

```dart
@override
Future<Word?> findWord(String text, ScopeType scopeType, String scopeId) async {
  // Search within the current scope first
  var row = await _db.wordDao.findWord(text, scopeType.name, scopeId);
  // Fallback: search across all scopes
  if (row == null) {
    row = await _db.wordDao.findWordAnyScope(text);
  }
  if (row == null) return null;
  return _toWord(row);
}
```

- [ ] **Step 2: Verify with analyzer**

Run: `dart analyze lib/data/repositories/word_repo_impl.dart`

Expected: No issues.

- [ ] **Step 3: Commit**

```bash
git add lib/data/repositories/word_repo_impl.dart
git commit -m "feat: case-insensitive word search with cross-scope fallback"
```

---

### Task 3: Create InlineWordSearch widget

**Files:**
- Create: `lib/presentation/widgets/inline_word_search.dart`

This is the core widget. It encapsulates all search state and renders as an overlay at the bottom of the reading screen.

- [ ] **Step 1: Create the widget file**

Write `lib/presentation/widgets/inline_word_search.dart` with the complete implementation:

```dart
import 'package:flutter/material.dart';
import '../../domain/entities.dart';
import '../../domain/repositories.dart';

class InlineWordSearch extends StatefulWidget {
  final ScopeType scopeType;
  final String scopeId;
  final String? articleId;
  final WordRepository wordRepository;
  final ReviewRepository reviewRepository;

  const InlineWordSearch({
    super.key,
    required this.scopeType,
    required this.scopeId,
    this.articleId,
    required this.wordRepository,
    required this.reviewRepository,
  });

  @override
  State<InlineWordSearch> createState() => _InlineWordSearchState();
}

class _InlineWordSearchState extends State<InlineWordSearch>
    with SingleTickerProviderStateMixin {
  bool _isOpen = false;
  Word? _result;
  bool _isAdded = false;
  bool _isSearching = false;
  bool _notFound = false;
  bool _hasError = false;
  final _textController = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _dismiss() {
    setState(() {
      _isOpen = false;
      _result = null;
      _isAdded = false;
      _isSearching = false;
      _notFound = false;
      _hasError = false;
      _textController.clear();
    });
    _focusNode.unfocus();
  }

  void _openSearch() {
    setState(() => _isOpen = true);
    // Focus on next frame so the TextField is built first
    WidgetsBinding.instance.addPostFrameCallback((_) => _focusNode.requestFocus());
  }

  Future<void> _search() async {
    final text = _textController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _isSearching = true;
      _result = null;
      _notFound = false;
      _hasError = false;
      _isAdded = false;
    });

    try {
      final result = await widget.wordRepository.findWord(
        text, widget.scopeType, widget.scopeId);

      if (!mounted) return;

      if (result != null) {
        // Check if already in wordbook
        final added = await _isWordInWordbook(result.id);
        if (!mounted) return;
        setState(() {
          _result = result;
          _isSearching = false;
          _isAdded = added;
        });
      } else {
        setState(() {
          _notFound = true;
          _isSearching = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _hasError = true;
          _isSearching = false;
        });
      }
    }
  }

  Future<bool> _isWordInWordbook(String wordId) async {
    try {
      final words = await widget.reviewRepository.getUserWordsForScope(
        widget.scopeType, widget.scopeId);
      return words.any((w) => w.wordId == wordId);
    } catch (_) {
      return false;
    }
  }

  Future<void> _addToWordbook() async {
    if (_result == null || _isAdded) return;
    try {
      await widget.reviewRepository.markWordLearned(
        wordId: _result!.id,
        scopeType: widget.scopeType,
        scopeId: widget.scopeId,
        sourceArticleId: widget.articleId,
      );
      if (mounted) setState(() => _isAdded = true);
    } catch (e) {
      if (mounted && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('添加失败: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);

    return Stack(
      children: [
        // Transparent backdrop when search is open — tap to dismiss
        if (_isOpen)
          GestureDetector(
            onTap: _dismiss,
            behavior: HitTestBehavior.opaque,
            child: const SizedBox.expand(),
          ),
        // Search UI at bottom
        Positioned(
          bottom: 16,
          left: 16,
          right: 16,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Result card
              if (_result != null && !_isSearching)
                _buildResultCard(isDark, theme),
              if (_notFound)
                _buildNotFoundCard(isDark, theme),
              if (_hasError)
                _buildErrorCard(isDark, theme),
              const SizedBox(height: 8),
              // Search bar or floating button
              if (_isOpen)
                _buildSearchBar(isDark, theme)
              else
                _buildFloatingButton(isDark),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFloatingButton(bool isDark) {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTap: _openSearch,
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isDark
                ? Colors.grey[800]!.withAlpha(200)
                : Colors.grey[200]!.withAlpha(200),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(30),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(Icons.search, size: 20, color: isDark ? Colors.white70 : Colors.black54),
        ),
      ),
    );
  }

  Widget _buildSearchBar(bool isDark, ThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[850] : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isDark ? Colors.grey[700]! : Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(20),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: Row(
        children: [
          Icon(Icons.search, size: 18, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _textController,
              focusNode: _focusNode,
              enabled: !_isSearching,
              textInputAction: TextInputAction.search,
              maxLength: 50,
              style: TextStyle(fontSize: 15, color: isDark ? Colors.white : Colors.black87),
              decoration: InputDecoration(
                hintText: '输入英语单词',
                hintStyle: TextStyle(color: Colors.grey[500], fontSize: 15),
                border: InputBorder.none,
                counterText: '',
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
              onSubmitted: (_) => _search(),
            ),
          ),
          if (_isSearching)
            SizedBox(
              width: 18, height: 18,
              child: CircularProgressIndicator(strokeWidth: 2, color: theme.colorScheme.primary),
            )
          else
            GestureDetector(
              onTap: _search,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.arrow_upward, size: 16, color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildResultCard(bool isDark, ThemeData theme) {
    final word = _result!;
    return GestureDetector(
      onTap: () {}, // absorb tap — prevent dismiss
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? Colors.grey[850] : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: isDark ? Colors.grey[700]! : Colors.grey[200]!),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(25),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Word + phonetic + POS badge
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(word.word,
                      style: theme.textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis),
                ),
                if (word.phonetic.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  Text('/${word.phonetic}/',
                      style: TextStyle(color: Colors.grey[500], fontSize: 13)),
                ],
                const Spacer(),
                if (word.pos.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(word.pos,
                        style: TextStyle(
                            fontSize: 11, color: theme.colorScheme.onPrimaryContainer)),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            // Definition
            Text(word.definition,
                style: TextStyle(fontSize: 14, color: isDark ? Colors.grey[300] : Colors.grey[700],
                    height: 1.4)),
            // Etymology
            if (word.etymology != null && word.etymology!.isNotEmpty) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[800] : Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('词根拆解',
                        style: TextStyle(fontSize: 11, color: Colors.grey[500])),
                    const SizedBox(height: 2),
                    Text(word.etymology!, style: const TextStyle(fontSize: 13)),
                  ],
                ),
              ),
            ],
            // Collocation
            if (word.collocation != null && word.collocation!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[800] : Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('常用搭配',
                        style: TextStyle(fontSize: 11, color: Colors.grey[500])),
                    const SizedBox(height: 2),
                    Text(word.collocation!, style: const TextStyle(fontSize: 13)),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 14),
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: _isAdded ? null : _addToWordbook,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: _isAdded
                            ? Colors.green.withAlpha(30)
                            : theme.colorScheme.primary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _isAdded ? Icons.check : Icons.bookmark_add_outlined,
                            size: 16,
                            color: _isAdded ? Colors.green : Colors.white,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _isAdded ? '已加入 ✓' : '加入单词本',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: _isAdded ? Colors.green : Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: _dismiss,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: isDark ? Colors.grey[600]! : Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text('关闭',
                        style: TextStyle(fontSize: 14, color: isDark ? Colors.white70 : Colors.grey[600])),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotFoundCard(bool isDark, ThemeData theme) {
    return GestureDetector(
      onTap: () {}, // absorb tap
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark ? Colors.grey[850] : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: isDark ? Colors.grey[700]! : Colors.grey[200]!),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(25),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(Icons.search_off, size: 32, color: Colors.grey[400]),
            const SizedBox(height: 8),
            Text('未在词库中找到该单词',
                style: TextStyle(fontSize: 14, color: Colors.grey[500])),
            const SizedBox(height: 4),
            Text('“${_textController.text.trim()}”',
                style: TextStyle(fontSize: 13, color: Colors.grey[400])),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: _dismiss,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  border: Border.all(color: isDark ? Colors.grey[600]! : Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('关闭',
                    style: TextStyle(fontSize: 13, color: isDark ? Colors.white70 : Colors.grey[600])),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorCard(bool isDark, ThemeData theme) {
    return GestureDetector(
      onTap: () {}, // absorb tap
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark ? Colors.grey[850] : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.red.withAlpha(50)),
        ),
        child: Column(
          children: [
            Icon(Icons.error_outline, size: 32, color: Colors.red[300]),
            const SizedBox(height: 8),
            Text('查询失败', style: TextStyle(fontSize: 14, color: Colors.red[300])),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() => _hasError = false);
                    _search();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('重试',
                        style: TextStyle(fontSize: 13, color: Colors.white, fontWeight: FontWeight.w600)),
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: _dismiss,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: isDark ? Colors.grey[600]! : Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text('关闭',
                        style: TextStyle(fontSize: 13, color: isDark ? Colors.white70 : Colors.grey[600])),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
```

- [ ] **Step 2: Verify with analyzer**

Run: `dart analyze lib/presentation/widgets/inline_word_search.dart`

Expected: No issues.

- [ ] **Step 3: Commit**

```bash
git add lib/presentation/widgets/inline_word_search.dart
git commit -m "feat: add InlineWordSearch widget"
```

---

### Task 4: Integrate into ReadingScreen

**Files:**
- Modify: `lib/presentation/screens/reading_screen.dart`

**Changes:**
- Wrap the body FutureBuilder in a Stack
- Add `InlineWordSearch` as the overlay layer
- Pass repositories and article info from existing ref reads

- [ ] **Step 1: Wrap body in Stack and add InlineWordSearch**

At the top of the file, add the import:

```dart
import '../widgets/inline_word_search.dart';
```

Then modify lines 52-97 (the body `FutureBuilder`) — wrap it in a Stack and add the search overlay.

Replace the entire `body:` section:

```dart
          body: Stack(
            children: [
              FutureBuilder<List<Word>>(
                future: ref
                    .read(wordRepositoryProvider)
                    .getWordsForArticle(articleId),
                builder: (context, wordSnapshot) {
                  final targetWords = wordSnapshot.data ?? [];
                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(article.title,
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 20),
                        _buildContent(
                            context, article.content, targetWords, sType, ref),
                        const SizedBox(height: 40),
                        SizedBox(
                          width: double.infinity,
                          child: GlassButton(
                            onPressed: () => Navigator.of(context).pop(),
                            width: double.infinity,
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.check_circle_outline,
                                    size: 20, color: Colors.white),
                                SizedBox(width: 8),
                                Text('阅读完成',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  );
                },
              ),
              // Inline word search overlay
              InlineWordSearch(
                scopeType: sType,
                scopeId: scopeId,
                articleId: articleId,
                wordRepository: ref.read(wordRepositoryProvider),
                reviewRepository: ref.read(reviewRepositoryProvider),
              ),
            ],
          ),
```

- [ ] **Step 2: Verify with analyzer**

Run: `dart analyze lib/presentation/screens/reading_screen.dart`

Expected: No issues.

- [ ] **Step 3: Full build verification**

Run: `flutter build apk --debug`

Expected: Build successful.

- [ ] **Step 4: Commit**

```bash
git add lib/presentation/screens/reading_screen.dart
git commit -m "feat: integrate InlineWordSearch into ReadingScreen"
```

---

## Verification

1. Open any article → confirm floating button appears at bottom-right, doesn't obscure text
2. Tap floating button → confirm search bar expands with animation
3. Type a known word (e.g., "resilient") → press Enter → confirm result card shows with word details
4. Verify result card shows: word, phonetic, POS badge, definition, etymology, collocation
5. Tap "加入单词本" → confirm button changes to "已加入 ✓" (green)
6. Go to wordbook → confirm the word appears
7. Tap "关闭" or outside the card → confirm everything collapses to floating button
8. Type a non-existent word → confirm "未在词库中找到该单词" card appears
9. Type with different case (e.g., "RESILIENT") → confirm still matches
10. Open same word again → confirm "已加入 ✓" state (no duplicate)
11. Verify article content still scrolls normally when search is closed
12. Verify highlighted words (article focus words) still work via tap
