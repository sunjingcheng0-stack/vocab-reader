import '../core/database/tables.dart';

class Cet4Data {
  static final List<ArticleTableCompanion> articles = [
    ArticleTableCompanion(
      id: const Value('cet4_day1'),
      title: const Value('The First Step'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
      content: const Value(
        'Every journey begins with a single step. For many college students, '
        'the first step toward learning English is building a strong vocabulary. '
        'It takes initiative to start, and persistence to continue. '
        'The effort you put in will definitely lead to significant improvement.\n\n'
        'Many students find that reading is an effective way to learn new words. '
        'When you encounter an unfamiliar word, do not ignore it. Instead, '
        'take a moment to understand its meaning and usage. This simple habit '
        'can make a huge difference in your language ability.\n\n'
        'Remember, learning is a gradual process. Do not expect to master '
        'everything overnight. Be patient with yourself and celebrate '
        'every small achievement along the way.',
      ),
      estimatedWords: const Value(148),
      dayNumber: const Value(1),
      createdAt: Value(DateTime(2026, 1, 1)),
    ),
    ArticleTableCompanion(
      id: const Value('cet4_day2'),
      title: const Value('Healthy Lifestyle'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
      content: const Value(
        'Maintaining a healthy lifestyle is essential for college students. '
        'A balanced diet and regular exercise contribute to both physical and '
        'mental well-being. Many students ignore the importance of adequate sleep, '
        'which can affect their academic performance.\n\n'
        'It is also important to manage stress effectively. When you feel '
        'overwhelmed, take a break and do something you enjoy. Simple activities '
        'like walking in the park or listening to music can help you relax. '
        'The key is to find a balance between study and rest.\n\n'
        'Developing good habits in college will benefit you for the rest of your life. '
        'Start with small changes and gradually build a routine that works for you.',
      ),
      estimatedWords: const Value(143),
      dayNumber: const Value(2),
      createdAt: Value(DateTime(2026, 1, 2)),
    ),
    ArticleTableCompanion(
      id: const Value('cet4_day3'),
      title: const Value('Technology and Communication'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
      content: const Value(
        'Technology has dramatically changed the way we communicate. '
        'Social media platforms allow us to stay connected with friends and '
        'family across the globe. However, this convenience comes with challenges. '
        'Many people feel anxious when they are unable to check their messages.\n\n'
        'It is important to use technology wisely. While it brings many benefits, '
        'we should not let it control our lives. Set aside some time each day '
        'to disconnect from your devices and engage in face-to-face conversations. '
        'These personal interactions are valuable and cannot be replaced by screens.\n\n'
        'Technology should serve as a tool to enhance our lives, not dominate them. '
        'Use it to learn, grow, and connect, but remember to live in the real world.',
      ),
      estimatedWords: const Value(158),
      dayNumber: const Value(3),
      createdAt: Value(DateTime(2026, 1, 3)),
    ),
  ];

  static final List<WordTableCompanion> words = [
    WordTableCompanion(
      id: const Value('cet4_w1'),
      word: const Value('journey'),
      phonetic: const Value('/ˈdʒɜːrni/'),
      pos: const Value('n.'),
      definition: const Value('旅程；旅行'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w2'),
      word: const Value('initiative'),
      phonetic: const Value('/ɪˈnɪʃətɪv/'),
      pos: const Value('n.'),
      definition: const Value('主动性；积极性'),
      etymology: const Value('in-(进入) + it(走) + iative → 走进去 → 主动性'),
      collocation: const Value('take the initiative 采取主动'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w3'),
      word: const Value('persistence'),
      phonetic: const Value('/pərˈsɪstəns/'),
      pos: const Value('n.'),
      definition: const Value('坚持；持续'),
      etymology: const Value('per-(贯穿) + sist(站立) + ence → 始终站着 → 坚持'),
      collocation: const Value('persistence in doing sth 坚持做某事'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w4'),
      word: const Value('significant'),
      phonetic: const Value('/sɪɡˈnɪfɪkənt/'),
      pos: const Value('adj.'),
      definition: const Value('重要的；显著的'),
      etymology: const Value('sign(标记) + ific(做) + ant(的) → 做了标记的 → 显著的'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w5'),
      word: const Value('encounter'),
      phonetic: const Value('/ɪnˈkaʊntər/'),
      pos: const Value('v.'),
      definition: const Value('遇到；遭遇'),
      etymology: const Value('en-(使) + counter(相对) → 使相对 → 遇到'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w6'),
      word: const Value('ignore'),
      phonetic: const Value('/ɪɡˈnɔːr/'),
      pos: const Value('v.'),
      definition: const Value('忽视；不理会'),
      etymology: const Value('i-(不) + gnore(知道) → 不知道 → 忽视'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w7'),
      word: const Value('gradual'),
      phonetic: const Value('/ˈɡrædʒuəl/'),
      pos: const Value('adj.'),
      definition: const Value('逐渐的；渐进的'),
      etymology: const Value('grad(步) + ual(的) → 一步一步的 → 逐渐的'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w8'),
      word: const Value('master'),
      phonetic: const Value('/ˈmæstər/'),
      pos: const Value('v.'),
      definition: const Value('掌握；精通'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w9'),
      word: const Value('maintain'),
      phonetic: const Value('/meɪnˈteɪn/'),
      pos: const Value('v.'),
      definition: const Value('维持；保持'),
      etymology: const Value('main(手) + tain(握) → 握在手中 → 维持'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w10'),
      word: const Value('essential'),
      phonetic: const Value('/ɪˈsenʃl/'),
      pos: const Value('adj.'),
      definition: const Value('必要的；本质的'),
      collocation: const Value('essential to/for 对…必不可少'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w11'),
      word: const Value('contribute'),
      phonetic: const Value('/kənˈtrɪbjuːt/'),
      pos: const Value('v.'),
      definition: const Value('贡献；导致'),
      etymology: const Value('con-(一起) + tribute(给予) → 一起给出 → 贡献'),
      collocation: const Value('contribute to 有助于'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w12'),
      word: const Value('adequate'),
      phonetic: const Value('/ˈædɪkwət/'),
      pos: const Value('adj.'),
      definition: const Value('充足的；适当的'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w13'),
      word: const Value('affect'),
      phonetic: const Value('/əˈfekt/'),
      pos: const Value('v.'),
      definition: const Value('影响；感动'),
      etymology: const Value('af-(向) + fect(做) → 向…做 → 影响'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w14'),
      word: const Value('performance'),
      phonetic: const Value('/pərˈfɔːrməns/'),
      pos: const Value('n.'),
      definition: const Value('表现；性能；表演'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w15'),
      word: const Value('overwhelm'),
      phonetic: const Value('/ˌoʊvərˈwelm/'),
      pos: const Value('v.'),
      definition: const Value('压倒；使不知所措'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w16'),
      word: const Value('benefit'),
      phonetic: const Value('/ˈbenɪfɪt/'),
      pos: const Value('v./n.'),
      definition: const Value('受益；好处'),
      etymology: const Value('bene(好) + fit(做) → 做好事 → 受益'),
      collocation: const Value('benefit from 从…中受益'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w17'),
      word: const Value('dramatically'),
      phonetic: const Value('/drəˈmætɪkli/'),
      pos: const Value('adv.'),
      definition: const Value('显著地；戏剧性地'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w18'),
      word: const Value('convenience'),
      phonetic: const Value('/kənˈviːniəns/'),
      pos: const Value('n.'),
      definition: const Value('便利；方便'),
      collocation: const Value('at your convenience 在你方便的时候'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w19'),
      word: const Value('anxious'),
      phonetic: const Value('/ˈæŋkʃəs/'),
      pos: const Value('adj.'),
      definition: const Value('焦虑的；渴望的'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
    WordTableCompanion(
      id: const Value('cet4_w20'),
      word: const Value('enhance'),
      phonetic: const Value('/ɪnˈhæns/'),
      pos: const Value('v.'),
      definition: const Value('提高；增强'),
      scopeType: const Value('stage'),
      scopeId: const Value('CET4'),
    ),
  ];

  static final List<ArticleWordCompanion> articleWords = [
    ArticleWordCompanion(
        articleId: const Value('cet4_day1'),
        wordId: const Value('cet4_w1'),
        orderInArticle: const Value(1),
        sentenceContext: const Value('Every journey begins with a single step.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day1'),
        wordId: const Value('cet4_w2'),
        orderInArticle: const Value(2),
        sentenceContext: const Value('It takes initiative to start, and')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day1'),
        wordId: const Value('cet4_w3'),
        orderInArticle: const Value(3),
        sentenceContext: const Value('and persistence to continue.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day1'),
        wordId: const Value('cet4_w4'),
        orderInArticle: const Value(4),
        sentenceContext: const Value('lead to significant improvement.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day1'),
        wordId: const Value('cet4_w5'),
        orderInArticle: const Value(5),
        sentenceContext: const Value('When you encounter an unfamiliar word,')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day1'),
        wordId: const Value('cet4_w6'),
        orderInArticle: const Value(6),
        sentenceContext: const Value('do not ignore it.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day1'),
        wordId: const Value('cet4_w7'),
        orderInArticle: const Value(7),
        sentenceContext: const Value('learning is a gradual process.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day1'),
        wordId: const Value('cet4_w8'),
        orderInArticle: const Value(8),
        sentenceContext: const Value('Do not expect to master everything overnight.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day2'),
        wordId: const Value('cet4_w9'),
        orderInArticle: const Value(1),
        sentenceContext: const Value('Maintaining a healthy lifestyle is essential.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day2'),
        wordId: const Value('cet4_w10'),
        orderInArticle: const Value(2),
        sentenceContext: const Value('is essential for college students.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day2'),
        wordId: const Value('cet4_w11'),
        orderInArticle: const Value(3),
        sentenceContext: const Value('contribute to both physical and mental well-being.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day2'),
        wordId: const Value('cet4_w12'),
        orderInArticle: const Value(4),
        sentenceContext: const Value('ignore the importance of adequate sleep.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day2'),
        wordId: const Value('cet4_w13'),
        orderInArticle: const Value(5),
        sentenceContext: const Value('can affect their academic performance.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day2'),
        wordId: const Value('cet4_w14'),
        orderInArticle: const Value(6),
        sentenceContext: const Value('can affect their academic performance.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day2'),
        wordId: const Value('cet4_w15'),
        orderInArticle: const Value(7),
        sentenceContext: const Value('when you feel overwhelmed.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day2'),
        wordId: const Value('cet4_w16'),
        orderInArticle: const Value(8),
        sentenceContext: const Value('will benefit you for the rest of your life.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day3'),
        wordId: const Value('cet4_w17'),
        orderInArticle: const Value(1),
        sentenceContext: const Value('has dramatically changed the way we communicate.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day3'),
        wordId: const Value('cet4_w18'),
        orderInArticle: const Value(2),
        sentenceContext: const Value('this convenience comes with challenges.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day3'),
        wordId: const Value('cet4_w19'),
        orderInArticle: const Value(3),
        sentenceContext: const Value('Many people feel anxious.')),
    ArticleWordCompanion(
        articleId: const Value('cet4_day3'),
        wordId: const Value('cet4_w20'),
        orderInArticle: const Value(4),
        sentenceContext: const Value('Technology should serve as a tool to enhance our lives.')),
  ];
}
