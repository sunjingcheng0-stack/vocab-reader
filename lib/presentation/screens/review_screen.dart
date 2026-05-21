import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities.dart';
import '../providers.dart';
import '../widgets/glass_theme.dart';
import '../widgets/skeleton_widgets.dart';

class ReviewScreen extends ConsumerStatefulWidget {
  final String scopeType;
  final String scopeId;
  const ReviewScreen(
      {super.key, required this.scopeType, required this.scopeId});

  @override
  ConsumerState<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends ConsumerState<ReviewScreen> {
  List<UserWord>? _dueWords;
  Map<String, Word> _wordMap = {};
  int _currentIndex = 0;
  bool _showAnswer = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadReviews();
  }

  Future<void> _loadReviews() async {
    final sType =
        ScopeType.values.firstWhere((e) => e.name == widget.scopeType);
    final due =
        await ref.read(reviewRepositoryProvider).getDueReviews(sType, widget.scopeId);

    // Fetch Word details for all due words
    final wordRepo = ref.read(wordRepositoryProvider);
    final wordMap = <String, Word>{};
    for (final uw in due) {
      final word = await wordRepo.getWordById(uw.wordId);
      if (word != null) wordMap[uw.wordId] = word;
    }

    if (mounted) {
      setState(() {
        _dueWords = due;
        _wordMap = wordMap;
        _isLoading = false;
      });
    }
  }

  void _handleReview(bool remembered) async {
    final sType =
        ScopeType.values.firstWhere((e) => e.name == widget.scopeType);
    final wordId = _dueWords![_currentIndex].wordId;
    await ref.read(reviewRepositoryProvider).processReviewResult(
          wordId: wordId,
          scopeType: sType,
          scopeId: widget.scopeId,
          remembered: remembered,
        );
    if (_currentIndex < _dueWords!.length - 1) {
      setState(() {
        _currentIndex++;
        _showAnswer = false;
      });
    } else {
      setState(() {
        _currentIndex = 0;
        _showAnswer = false;
        _isLoading = true;
      });
      await _loadReviews();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (_isLoading) {
      return const ReviewScreenSkeleton();
    }

    if (_dueWords == null || _dueWords!.isEmpty) {
      return Scaffold(
        appBar: const GlassAppBar(title: Text('复习')),
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.check_circle, size: 64, color: Colors.green[300]),
            const SizedBox(height: 16),
            Text('暂无待复习的单词', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text('继续阅读新文章吧！',
                style: TextStyle(color: Colors.grey[500])),
            const SizedBox(height: 24),
            GlassButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('返回',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600)),
            ),
          ]),
        ),
      );
    }

    final userWord = _dueWords![_currentIndex];
    final word = _wordMap[userWord.wordId];

    return Scaffold(
      appBar: GlassAppBar(
        title: Text(
            '复习 · ${_scopeLabel(widget.scopeId)} (${_dueWords!.length} 词到期)'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text('${_currentIndex + 1} / ${_dueWords!.length}',
                style: TextStyle(color: Colors.grey[500], fontSize: 14)),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: (_currentIndex + 1) / _dueWords!.length,
                minHeight: 4,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: GlassContainer(
                  width: double.infinity,
                  blur: 16,
                  padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
                  child: Column(children: [
                    Text(word?.word ?? userWord.wordId,
                        style: theme.textTheme.headlineLarge
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    if (word != null) ...[
                      const SizedBox(height: 8),
                      Text('/${word.phonetic}/',
                          style: TextStyle(
                              color: Colors.grey[500], fontSize: 15)),
                    ],
                    if (_showAnswer) ...[
                      const SizedBox(height: 24),
                      const Divider(),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(word?.pos ?? '',
                            style: TextStyle(
                                fontSize: 13,
                                color: theme.colorScheme.onPrimaryContainer)),
                      ),
                      const SizedBox(height: 12),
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
                        Text(word!.collocation!,
                            style: const TextStyle(fontSize: 14)),
                      ],
                    ],
                  ]),
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (!_showAnswer)
              GlassButton(
                onPressed: () => setState(() => _showAnswer = true),
                child: const Text('显示答案',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600)),
              ),
            if (_showAnswer) ...[
              const SizedBox(height: 16),
              Row(children: [
                Expanded(
                  child: GlassButton(
                    onPressed: () => _handleReview(false),
                    height: 56,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.sentiment_dissatisfied,
                            size: 20, color: Colors.white70),
                        SizedBox(width: 8),
                        Text('模糊',
                            style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: GlassButton(
                    onPressed: () => _handleReview(true),
                    height: 56,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.sentiment_satisfied,
                            size: 20, color: Colors.white),
                        SizedBox(width: 8),
                        Text('记住了',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
              ]),
            ],
          ],
        ),
      ),
    );
  }

  String _scopeLabel(String id) {
    switch (id) {
      case 'CET4':
        return '四级';
      case 'CET6':
        return '六级';
      case 'KAOYAN':
        return '考研';
      default:
        return id;
    }
  }
}
