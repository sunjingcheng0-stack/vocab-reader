import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities.dart';
import '../providers.dart';
import '../widgets/word_explanation_sheet.dart';
import '../widgets/glass_theme.dart';
import '../widgets/inline_word_search.dart';
import '../widgets/skeleton_widgets.dart';

class ReadingScreen extends ConsumerWidget {
  final String articleId;
  final String scopeType;
  final String scopeId;

  const ReadingScreen({
    super.key,
    required this.articleId,
    required this.scopeType,
    required this.scopeId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final articleFuture =
        ref.read(articleRepositoryProvider).getArticleById(articleId);
    final sType = ScopeType.values.firstWhere((e) => e.name == scopeType);

    return FutureBuilder(
      future: articleFuture,
      builder: (context, snapshot) {
        final article = snapshot.data;
        if (article == null) {
          return const ReadingScreenSkeleton();
        }

        return Scaffold(
          appBar: GlassAppBar(
            title:
                Text('${_scopeLabel(scopeId)} · Day ${article.dayNumber}'),
            actions: [
              IconButton(
                icon: const Icon(Icons.check_circle_outline),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('阅读完成！')),
                  );
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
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
        );
      },
    );
  }

  Widget _buildContent(BuildContext context, String content,
      List<Word> targetWords, ScopeType sType, WidgetRef ref) {
    final paragraphs = content.split('\n\n');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: paragraphs.map((p) {
        if (p.trim().isEmpty) return const SizedBox(height: 12);
        return Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: RichText(
            textAlign: TextAlign.justify,
            text: TextSpan(
              style: DefaultTextStyle.of(context).style.copyWith(
                    fontSize: 17,
                    height: 2.0,
                    letterSpacing: 0.5,
                    wordSpacing: 1.5,
                  ),
              children: _buildSpans(p, targetWords, sType, context, ref),
            ),
          ),
        );
      }).toList(),
    );
  }

  List<InlineSpan> _buildSpans(String content, List<Word> targetWords,
      ScopeType sType, BuildContext context, WidgetRef ref) {
    final spans = <InlineSpan>[];
    final words = content.split(RegExp(r'(\s+)'));
    for (int i = 0; i < words.length; i++) {
      final part = words[i];
      if (part.trim().isEmpty) continue;

      final clean = part.replaceAll(RegExp(r'[^a-zA-Z]'), '').toLowerCase();
      final matched = targetWords
          .where((tw) => tw.word.toLowerCase() == clean)
          .toList();

      if (matched.isNotEmpty) {
        final word = matched.first;
        spans.add(TextSpan(
          text: part,
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () {
              showModalBottomSheet(
                context: context,
                builder: (_) => WordExplanationSheet(
                  word: word,
                  sentenceContext: '',
                  scopeType: sType,
                  scopeId: scopeId,
                  articleId: articleId,
                ),
              );
            },
        ));
      } else {
        spans.add(TextSpan(text: part));
      }

      // 每个单词后面显式加空格，避免排版拥挤
      if (i < words.length - 1) {
        spans.add(const TextSpan(text: ' '));
      }
    }
    return spans;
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
