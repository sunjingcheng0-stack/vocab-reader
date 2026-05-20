import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities.dart';
import '../providers.dart';
import '../widgets/glass_theme.dart';
import '../widgets/skeleton_widgets.dart';

class WordbookScreen extends ConsumerStatefulWidget {
  const WordbookScreen({super.key});

  @override
  ConsumerState<WordbookScreen> createState() => _WordbookScreenState();
}

class _WordbookScreenState extends ConsumerState<WordbookScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GlassAppBar(title: const Text('词库')),
      body: FutureBuilder(
        future: Future.wait([
          ref.read(wordRepositoryProvider).getAllWords(),
          ref.read(reviewRepositoryProvider).getAllUserWords(),
        ]),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const WordbookScreenSkeleton();
          }
          final allWords = snapshot.data![0] as List<Word>;
          final userWords = snapshot.data![1] as List<UserWord>;
          final learnedIds = userWords.map((u) => u.wordId).toSet();
          final userWordMap = {for (final u in userWords) u.wordId: u};

          final filtered = _searchQuery.isEmpty
              ? allWords
              : allWords
                  .where((w) =>
                      w.word.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                      w.definition.contains(_searchQuery))
                  .toList();

          final learning = userWords
              .where((w) =>
                  w.status == WordStatus.learning ||
                  w.status == WordStatus.new_)
              .toList();
          final mastered =
              userWords.where((w) => w.status == WordStatus.mastered).toList();

          return Column(
            children: [
              // Search bar
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.grey[850]
                        : Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: '搜索单词...',
                      hintStyle: TextStyle(color: Colors.grey[500], fontSize: 14),
                      border: InputBorder.none,
                      icon: Icon(Icons.search, size: 18, color: Colors.grey[500]),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? GestureDetector(
                              onTap: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                              child: Icon(Icons.clear, size: 18, color: Colors.grey[500]),
                            )
                          : null,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    onChanged: (v) => setState(() => _searchQuery = v.trim()),
                  ),
                ),
              ),
              // Tabs
              Expanded(
                child: DefaultTabController(
                  length: 3,
                  child: Column(children: [
                    TabBar(tabs: [
                      Tab(text: '全部 (${filtered.length})'),
                      Tab(text: '学习中 (${learning.length})'),
                      Tab(text: '已掌握 (${mastered.length})'),
                    ]),
                    Expanded(
                      child: TabBarView(children: [
                        _buildAllList(context, filtered, learnedIds, userWordMap),
                        _buildLearningList(context, learning, allWords),
                        _buildMasteredList(context, mastered, allWords),
                      ]),
                    ),
                  ]),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAllList(BuildContext context, List<Word> words,
      Set<String> learnedIds, Map<String, UserWord> userWordMap) {
    if (words.isEmpty) {
      return Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.search_off, size: 48, color: Colors.grey[300]),
          const SizedBox(height: 12),
          Text('没有匹配的单词',
              style: TextStyle(color: Colors.grey[500])),
        ]),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: words.length,
      itemBuilder: (context, index) {
        final word = words[index];
        final isLearned = learnedIds.contains(word.id);
        final uw = userWordMap[word.id];
        return GlassContainer(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          onTap: () => _showWordDetail(context, ref, word, word.id),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          word.word,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                        if (word.phonetic.isNotEmpty) ...[
                          const SizedBox(width: 6),
                          Text('/${word.phonetic}/',
                              style: TextStyle(
                                  color: Colors.grey[500], fontSize: 12)),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${word.pos} ${word.definition}',
                      style:
                          TextStyle(color: Colors.grey[600], fontSize: 13),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (isLearned) ...[
                if (uw != null && uw.status == WordStatus.mastered)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.green.withAlpha(25),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle, size: 14, color: Colors.green),
                        SizedBox(width: 4),
                        Text('已掌握',
                            style: TextStyle(fontSize: 11, color: Colors.green)),
                      ],
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.orange.withAlpha(25),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.schedule, size: 14, color: Colors.orange),
                        SizedBox(width: 4),
                        Text('学习中',
                            style: TextStyle(fontSize: 11, color: Colors.orange)),
                      ],
                    ),
                  ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildLearningList(BuildContext context,
      List<UserWord> userWords, List<Word> allWords) {
    if (userWords.isEmpty) {
      return const Center(
        child: Text('暂无学习中单词',
            style: TextStyle(color: Colors.grey)),
      );
    }
    final wordMap = {for (final w in allWords) w.id: w};
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: userWords.length,
      itemBuilder: (context, index) {
        final uw = userWords[index];
        final word = wordMap[uw.wordId];
        final due = uw.nextReviewAt.isBefore(DateTime.now());
        return GlassContainer(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          onTap: () => _showWordDetail(context, ref, word, uw.wordId),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      word?.word ?? uw.wordId,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${word?.pos ?? ''} ${word?.definition ?? ''}',
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Row(mainAxisSize: MainAxisSize.min, children: [
                if (due)
                  const Icon(Icons.replay, size: 16, color: Colors.orange),
                const SizedBox(width: 4),
                Text(_daysUntil(uw.nextReviewAt),
                    style: TextStyle(color: Colors.grey[500], fontSize: 12)),
              ]),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMasteredList(BuildContext context,
      List<UserWord> userWords, List<Word> allWords) {
    if (userWords.isEmpty) {
      return const Center(
        child: Text('暂无已掌握单词',
            style: TextStyle(color: Colors.grey)),
      );
    }
    final wordMap = {for (final w in allWords) w.id: w};
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: userWords.length,
      itemBuilder: (context, index) {
        final uw = userWords[index];
        final word = wordMap[uw.wordId];
        return GlassContainer(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          onTap: () => _showWordDetail(context, ref, word, uw.wordId),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      word?.word ?? uw.wordId,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${word?.pos ?? ''} ${word?.definition ?? ''}',
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.check_circle, size: 16, color: Colors.green),
            ],
          ),
        );
      },
    );
  }

  void _showWordDetail(BuildContext context, WidgetRef ref,
      Word? word, String wordId) async {
    final sentences = word != null
        ? await ref.read(wordRepositoryProvider).getSentenceContexts(word.id)
        : <String>[];

    if (!context.mounted) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => _WordDetailSheet(
        word: word,
        wordId: wordId,
        sentences: sentences,
      ),
    );
  }

  String _daysUntil(DateTime d) {
    final diff = d.difference(DateTime.now()).inDays;
    if (diff <= 0) return '今天复习';
    if (diff == 1) return '明天';
    return '$diff天后';
  }
}

class _WordDetailSheet extends StatelessWidget {
  final Word? word;
  final String wordId;
  final List<String> sentences;

  const _WordDetailSheet({
    required this.word,
    required this.wordId,
    required this.sentences,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(
              child: Text(word?.word ?? wordId,
                  style: theme.textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold)),
            ),
            if (word != null)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(word!.pos,
                    style: TextStyle(
                        fontSize: 12,
                        color: theme.colorScheme.onPrimaryContainer)),
              ),
          ]),
          if (word != null) ...[
            const SizedBox(height: 4),
            Text('/${word!.phonetic}/',
                style: TextStyle(color: Colors.grey[500], fontSize: 15)),
          ],
          const SizedBox(height: 16),
          Text('释义',
              style: theme.textTheme.labelLarge
                  ?.copyWith(color: Colors.grey[500])),
          const SizedBox(height: 4),
          Text(word?.definition ?? '暂无释义',
              style: theme.textTheme.titleMedium
                  ?.copyWith(color: theme.colorScheme.primary)),
          const SizedBox(height: 16),
          if (word?.etymology != null) ...[
            Text('词根拆解',
                style: theme.textTheme.labelLarge
                    ?.copyWith(color: Colors.grey[500])),
            const SizedBox(height: 4),
            Text(word!.etymology!,
                style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 12),
          ],
          if (word?.collocation != null) ...[
            Text('常用搭配',
                style: theme.textTheme.labelLarge
                    ?.copyWith(color: Colors.grey[500])),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(word!.collocation!,
                  style: const TextStyle(fontSize: 14)),
            ),
            const SizedBox(height: 16),
          ],
          if (sentences.isNotEmpty) ...[
            Text('原文例句',
                style: theme.textTheme.labelLarge
                    ?.copyWith(color: Colors.grey[500])),
            const SizedBox(height: 8),
            ...sentences.take(3).map((s) => Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(s,
                      style: TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: Colors.grey[700])),
                )),
          ],
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
