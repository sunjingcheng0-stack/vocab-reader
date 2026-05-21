import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities.dart';
import '../providers.dart';
import '../widgets/glass_theme.dart';

class WordExplanationSheet extends ConsumerWidget {
  final Word word;
  final String sentenceContext;
  final ScopeType scopeType;
  final String scopeId;
  final String? articleId;

  const WordExplanationSheet({
    super.key,
    required this.word,
    required this.sentenceContext,
    required this.scopeType,
    required this.scopeId,
    this.articleId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(
              child: Text(word.word,
                  style: theme.textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold)),
            ),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(word.pos,
                  style: TextStyle(
                      fontSize: 12,
                      color: theme.colorScheme.onPrimaryContainer)),
            ),
          ]),
          const SizedBox(height: 4),
          Text(word.phonetic,
              style: TextStyle(color: Colors.grey[600], fontSize: 15)),
          const SizedBox(height: 12),
          Text(word.definition,
              style: theme.textTheme.titleMedium
                  ?.copyWith(color: theme.colorScheme.primary)),
          const SizedBox(height: 16),
          if (word.etymology != null) ...[
            Text('词根拆解',
                style: theme.textTheme.labelLarge
                    ?.copyWith(color: Colors.grey[500])),
            const SizedBox(height: 4),
            Text(word.etymology!, style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 12),
          ],
          if (word.collocation != null) ...[
            Text('常用搭配',
                style: theme.textTheme.labelLarge
                    ?.copyWith(color: Colors.grey[500])),
            const SizedBox(height: 4),
            Text(word.collocation!,
                style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 16),
          ],
          SizedBox(
            width: double.infinity,
            child: GlassButton(
              onPressed: () async {
                final repo = ref.read(reviewRepositoryProvider);
                await repo.markWordLearned(
                  wordId: word.id,
                  scopeType: scopeType,
                  scopeId: scopeId,
                  sourceArticleId: articleId,
                );
                if (context.mounted) Navigator.of(context).pop(true);
              },
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.star, size: 20, color: Colors.white),
                  SizedBox(width: 8),
                  Text('标记学习 → 加入 SRS 复习',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}
}
