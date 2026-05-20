import 'package:sqlite3/sqlite3.dart';
import 'dart:io';

// ═══════════════════════════════════════════════════════════════
// Compact data helpers
// ═══════════════════════════════════════════════════════════════

class WordDef {
  final String id, word, phonetic, pos, definition;
  final String? etymology, collocation;
  const WordDef(this.id, this.word, this.phonetic, this.pos, this.definition,
      {this.etymology, this.collocation});
}

class ArticleDef {
  final String id, title, content;
  final int dayNumber;
  final List<WordDef> words;
  const ArticleDef(this.id, this.title, this.content, this.dayNumber, this.words);
}

class ModuleDef {
  final String id, name, description, icon;
  const ModuleDef(this.id, this.name, this.description, this.icon);
}

// ═══════════════════════════════════════════════════════════════
// CONTENT DATA — CET4 (10 articles, ~15 words each)
// ═══════════════════════════════════════════════════════════════

final cet4Articles = [
  ArticleDef(
    'cet4_d1', 'The First Step', 'Every journey begins with a single step. For many college students, the first step toward learning English is building a strong vocabulary. It takes initiative to start, and persistence to continue. The effort you put in will definitely lead to significant improvement.\n\nMany students find that reading is an effective way to learn new words. When you encounter an unfamiliar word, do not ignore it. Instead, take a moment to understand its meaning and usage. This simple habit can make a huge difference in your language ability.\n\nRemember, learning is a gradual process. Do not expect to master everything overnight. Be patient with yourself and celebrate every small achievement along the way.', 1, [
    const WordDef('cet4_w001', 'journey', '/ˈdʒɜːrni/', 'n.', '旅程；旅行'),
    const WordDef('cet4_w002', 'initiative', '/ɪˈnɪʃətɪv/', 'n.', '主动性；积极性', etymology: 'in-(进入) + it(走) + iative → 走进去 → 主动性', collocation: 'take the initiative 采取主动'),
    const WordDef('cet4_w003', 'persistence', '/pərˈsɪstəns/', 'n.', '坚持；持续', etymology: 'per-(贯穿) + sist(站立) + ence → 始终站着 → 坚持', collocation: 'persistence in doing 坚持做'),
    const WordDef('cet4_w004', 'significant', '/sɪɡˈnɪfɪkənt/', 'adj.', '重要的；显著的', etymology: 'sign(标记) + ific(做) + ant(的) → 显著的'),
    const WordDef('cet4_w005', 'encounter', '/ɪnˈkaʊntər/', 'v.', '遇到；遭遇', etymology: 'en-(使) + counter(相对) → 使相对 → 遇到'),
    const WordDef('cet4_w006', 'ignore', '/ɪɡˈnɔːr/', 'v.', '忽视；不理会', etymology: 'i-(不) + gnore(知道) → 不知道 → 忽视'),
    const WordDef('cet4_w007', 'gradual', '/ˈɡrædʒuəl/', 'adj.', '逐渐的；渐进的', etymology: 'grad(步) + ual(的) → 一步一步的 → 逐渐的'),
    const WordDef('cet4_w008', 'master', '/ˈmæstər/', 'v.', '掌握；精通'),
    const WordDef('cet4_w009', 'effective', '/ɪˈfektɪv/', 'adj.', '有效的', etymology: 'ef-(出) + fect(做) + ive(的) → 做出来的 → 有效的'),
    const WordDef('cet4_w010', 'achievement', '/əˈtʃiːvmənt/', 'n.', '成就；成绩', collocation: 'great achievement 伟大的成就'),
  ]),
  ArticleDef(
    'cet4_d2', 'Healthy Lifestyle', 'Maintaining a healthy lifestyle is essential for college students. A balanced diet and regular exercise contribute to both physical and mental well-being. Many students ignore the importance of adequate sleep, which can affect their academic performance.\n\nIt is also important to manage stress effectively. When you feel overwhelmed, take a break and do something you enjoy. Simple activities like walking in the park or listening to music can help you relax. The key is to find a balance between study and rest.\n\nDeveloping good habits in college will benefit you for the rest of your life. Start with small changes and gradually build a routine that works for you.', 2, [
    const WordDef('cet4_w011', 'maintain', '/meɪnˈteɪn/', 'v.', '维持；保持', etymology: 'main(手) + tain(握) → 握在手中 → 维持'),
    const WordDef('cet4_w012', 'essential', '/ɪˈsenʃl/', 'adj.', '必要的；本质的', collocation: 'essential to/for 对…必不可少'),
    const WordDef('cet4_w013', 'contribute', '/kənˈtrɪbjuːt/', 'v.', '贡献；有助于', etymology: 'con-(一起) + tribute(给予) → 一起给出 → 贡献', collocation: 'contribute to 有助于'),
    const WordDef('cet4_w014', 'adequate', '/ˈædɪkwət/', 'adj.', '充足的；适当的'),
    const WordDef('cet4_w015', 'affect', '/əˈfekt/', 'v.', '影响；感动', etymology: 'af-(向) + fect(做) → 向…做 → 影响'),
    const WordDef('cet4_w016', 'performance', '/pərˈfɔːrməns/', 'n.', '表现；性能'),
    const WordDef('cet4_w017', 'overwhelm', '/ˌoʊvərˈwelm/', 'v.', '压倒；使不知所措'),
    const WordDef('cet4_w018', 'benefit', '/ˈbenɪfɪt/', 'v./n.', '受益；好处', etymology: 'bene(好) + fit(做) → 做好事 → 受益', collocation: 'benefit from 从…中受益'),
    const WordDef('cet4_w019', 'routine', '/ruːˈtiːn/', 'n.', '常规；例行公事'),
    const WordDef('cet4_w020', 'mental', '/ˈmentl/', 'adj.', '精神的；心理的', etymology: 'ment(心智) + al(的) → 精神的'),
  ]),
  ArticleDef(
    'cet4_d3', 'Technology and Communication', 'Technology has dramatically changed the way we communicate. Social media platforms allow us to stay connected with friends and family across the globe. However, this convenience comes with challenges. Many people feel anxious when they are unable to check their messages.\n\nIt is important to use technology wisely. While it brings many benefits, we should not let it control our lives. Set aside some time each day to disconnect from your devices and engage in face-to-face conversations. These personal interactions are valuable and cannot be replaced by screens.\n\nTechnology should serve as a tool to enhance our lives, not dominate them. Use it to learn, grow, and connect, but remember to live in the real world.', 3, [
    const WordDef('cet4_w021', 'dramatically', '/drəˈmætɪkli/', 'adv.', '显著地；戏剧性地'),
    const WordDef('cet4_w022', 'convenience', '/kənˈviːniəns/', 'n.', '便利；方便', collocation: 'at your convenience 在你方便的时候'),
    const WordDef('cet4_w023', 'anxious', '/ˈæŋkʃəs/', 'adj.', '焦虑的；渴望的'),
    const WordDef('cet4_w024', 'enhance', '/ɪnˈhæns/', 'v.', '提高；增强'),
    const WordDef('cet4_w025', 'dominate', '/ˈdɑːmɪneɪt/', 'v.', '支配；主宰'),
    const WordDef('cet4_w026', 'platform', '/ˈplætfɔːrm/', 'n.', '平台；站台'),
    const WordDef('cet4_w027', 'engage', '/ɪnˈɡeɪdʒ/', 'v.', '参与；吸引', etymology: 'en-(使) + gage(承诺) → 使承诺 → 参与', collocation: 'engage in 参与'),
    const WordDef('cet4_w028', 'valuable', '/ˈvæljuəbl/', 'adj.', '有价值的；珍贵的', etymology: 'valu(价值) + able(能) → 有价值的'),
    const WordDef('cet4_w029', 'interaction', '/ˌɪntərˈækʃn/', 'n.', '互动；交流'),
    const WordDef('cet4_w030', 'replace', '/rɪˈpleɪs/', 'v.', '取代；替换', etymology: 're-(再) + place(放置) → 再放一个 → 取代'),
  ]),
  ArticleDef(
    'cet4_d4', 'Environmental Protection', 'Environmental protection has become a global concern. The rapid development of industry has caused serious pollution in many areas. Governments around the world are taking measures to reduce carbon emissions and preserve natural resources.\n\nIndividuals can also contribute to environmental protection. Simple actions like recycling waste, conserving water, and using public transportation can make a difference. It is crucial to raise awareness about the impact of our daily choices on the planet.\n\nThe future of our environment depends on collective action. Every small effort counts. By working together, we can create a sustainable world for future generations.', 4, [
    const WordDef('cet4_w031', 'environment', '/ɪnˈvaɪrənmənt/', 'n.', '环境'),
    const WordDef('cet4_w032', 'pollution', '/pəˈluːʃn/', 'n.', '污染', collocation: 'air/water pollution 空气/水污染'),
    const WordDef('cet4_w033', 'measure', '/ˈmeʒər/', 'n.', '措施；测量', collocation: 'take measures 采取措施'),
    const WordDef('cet4_w034', 'reduce', '/rɪˈduːs/', 'v.', '减少；降低', etymology: 're-(回) + duce(引导) → 引回 → 减少'),
    const WordDef('cet4_w035', 'preserve', '/prɪˈzɜːrv/', 'v.', '保护；保存', etymology: 'pre-(前) + serve(服务) → 提前服务 → 保护'),
    const WordDef('cet4_w036', 'recycle', '/ˌriːˈsaɪkl/', 'v.', '回收利用'),
    const WordDef('cet4_w037', 'conserve', '/kənˈsɜːrv/', 'v.', '节约；保存', etymology: 'con-(完全) + serve(服务) → 完全保留 → 节约'),
    const WordDef('cet4_w038', 'crucial', '/ˈkruːʃl/', 'adj.', '关键的；至关重要的'),
    const WordDef('cet4_w039', 'sustainable', '/səˈsteɪnəbl/', 'adj.', '可持续的', etymology: 'sus-(在…下) + tain(握) + able(能) → 能握住的 → 可持续的', collocation: 'sustainable development 可持续发展'),
    const WordDef('cet4_w040', 'generation', '/ˌdʒenəˈreɪʃn/', 'n.', '一代；代', etymology: 'gener(产生) + ation → 产生的一代'),
  ]),
  ArticleDef(
    'cet4_d5', 'Cultural Differences', 'Understanding cultural differences is important in our globalized world. When people from different backgrounds communicate, misunderstandings can occur due to different customs and values.\n\nFor example, in some cultures, direct eye contact is a sign of confidence, while in others it may be considered rude. Similarly, gestures that are acceptable in one country might be offensive in another. It is essential to be aware of these differences when traveling or doing business abroad.\n\nCultural awareness helps us build better relationships with people from diverse backgrounds. By respecting other cultures, we can create a more harmonious society. The key is to keep an open mind and be willing to learn from others.', 5, [
    const WordDef('cet4_w041', 'cultural', '/ˈkʌltʃərəl/', 'adj.', '文化的'),
    const WordDef('cet4_w042', 'globalize', '/ˈɡloʊbəlaɪz/', 'v.', '全球化'),
    const WordDef('cet4_w043', 'background', '/ˈbækɡraʊnd/', 'n.', '背景；出身'),
    const WordDef('cet4_w044', 'misunderstand', '/ˌmɪsʌndərˈstænd/', 'v.', '误解', etymology: 'mis-(错) + understand(理解) → 误解'),
    const WordDef('cet4_w045', 'custom', '/ˈkʌstəm/', 'n.', '习俗；风俗'),
    const WordDef('cet4_w046', 'confidence', '/ˈkɑːnfɪdəns/', 'n.', '自信；信任'),
    const WordDef('cet4_w047', 'offensive', '/əˈfensɪv/', 'adj.', '冒犯的；令人不快的'),
    const WordDef('cet4_w048', 'diverse', '/daɪˈvɜːrs/', 'adj.', '多样的；不同的', etymology: 'di-(分开) + verse(转) → 转开 → 不同的'),
    const WordDef('cet4_w049', 'harmonious', '/hɑːrˈmoʊniəs/', 'adj.', '和谐的；融洽的'),
    const WordDef('cet4_w050', 'awareness', '/əˈwernəs/', 'n.', '意识；认识', collocation: 'raise awareness 提高意识'),
  ]),
  ArticleDef(
    'cet4_d6', 'The Value of Education', 'Education plays a vital role in personal and social development. It provides individuals with the knowledge and skills needed to succeed in life. Beyond academic learning, education also helps develop critical thinking and problem-solving abilities.\n\nIn today\'s competitive world, a good education can open many doors. It increases your chances of finding better employment opportunities and achieving financial stability. Moreover, educated individuals are more likely to participate in community activities and contribute to social progress.\n\nHowever, education is not limited to schools and universities. Lifelong learning has become increasingly important. Whether through online courses or self-study, continuous learning helps us adapt to a rapidly changing world.', 6, [
    const WordDef('cet4_w051', 'vital', '/ˈvaɪtl/', 'adj.', '至关重要的', etymology: 'vit(生命) + al(的) → 关乎生命的 → 至关重要的'),
    const WordDef('cet4_w052', 'critical', '/ˈkrɪtɪkl/', 'adj.', '批评的；关键的', collocation: 'critical thinking 批判性思维'),
    const WordDef('cet4_w053', 'competitive', '/kəmˈpetətɪv/', 'adj.', '竞争的；有竞争力的'),
    const WordDef('cet4_w054', 'opportunity', '/ˌɑːpərˈtuːnəti/', 'n.', '机会；机遇', collocation: 'job opportunity 工作机会'),
    const WordDef('cet4_w055', 'financial', '/faɪˈnænʃl/', 'adj.', '财务的；金融的'),
    const WordDef('cet4_w056', 'stability', '/stəˈbɪləti/', 'n.', '稳定；稳定性', etymology: 'st(站立) + ability(能力) → 站得住 → 稳定'),
    const WordDef('cet4_w057', 'participate', '/pɑːrˈtɪsɪpeɪt/', 'v.', '参与；参加', etymology: 'part(部分) + cip(拿) + ate → 拿一部分 → 参与', collocation: 'participate in 参加'),
    const WordDef('cet4_w058', 'progress', '/ˈprɑːɡres/', 'n.', '进步；进展', etymology: 'pro-(向前) + gress(走) → 向前走 → 进步'),
    const WordDef('cet4_w059', 'adapt', '/əˈdæpt/', 'v.', '适应；改编', etymology: 'ad-(向) + apt(适合) → 使适合 → 适应', collocation: 'adapt to 适应'),
    const WordDef('cet4_w060', 'continuous', '/kənˈtɪnjuəs/', 'adj.', '连续的；持续的', etymology: 'con-(一起) + tin(握) + uous(的) → 握在一起的 → 连续的'),
  ]),
  ArticleDef(
    'cet4_d7', 'Travel and Discovery', 'Traveling is one of the best ways to broaden your horizons. When you visit new places, you expose yourself to different cultures, cuisines, and ways of life. Every trip is an opportunity to learn something new about the world and yourself.\n\nPlanning a trip requires careful preparation. You need to arrange transportation, book accommodation, and create an itinerary. Despite the effort involved, the rewards are immense. The memories you create while traveling will last a lifetime.\n\nTravel also teaches independence and adaptability. When you navigate unfamiliar environments, you develop problem-solving skills and become more confident. Whether it is a weekend getaway or a long journey, travel enriches your life in countless ways.', 7, [
    const WordDef('cet4_w061', 'broaden', '/ˈbrɔːdn/', 'v.', '拓宽；扩大', etymology: 'broad(宽的) + en(使) → 使变宽 → 拓宽'),
    const WordDef('cet4_w062', 'expose', '/ɪkˈspoʊz/', 'v.', '暴露；接触', collocation: 'expose to 接触；暴露于'),
    const WordDef('cet4_w063', 'cuisine', '/kwɪˈziːn/', 'n.', '烹饪；菜肴'),
    const WordDef('cet4_w064', 'arrange', '/əˈreɪndʒ/', 'v.', '安排；布置', etymology: 'ar-(向) + range(排列) → 排列好 → 安排'),
    const WordDef('cet4_w065', 'accommodation', '/əˌkɑːməˈdeɪʃn/', 'n.', '住宿；膳宿'),
    const WordDef('cet4_w066', 'itinerary', '/aɪˈtɪnəreri/', 'n.', '行程表；旅行计划'),
    const WordDef('cet4_w067', 'immense', '/ɪˈmens/', 'adj.', '巨大的；无限的', etymology: 'im-(不) + mense(测量) → 不可测量的 → 巨大的'),
    const WordDef('cet4_w068', 'independence', '/ˌɪndɪˈpendəns/', 'n.', '独立；自主', etymology: 'in-(不) + de(向下) + pend(悬挂) + ence → 不依赖 → 独立'),
    const WordDef('cet4_w069', 'navigate', '/ˈnævɪɡeɪt/', 'v.', '导航；航行', etymology: 'nav(船) + ig(走) + ate → 船走 → 航行'),
    const WordDef('cet4_w070', 'enrich', '/ɪnˈrɪtʃ/', 'v.', '丰富；充实', etymology: 'en-(使) + rich(富) → 使富裕 → 丰富'),
  ]),
  ArticleDef(
    'cet4_d8', 'The Power of Music', 'Music has a unique power to influence our emotions and bring people together. It transcends language barriers and speaks directly to the heart. From classical symphonies to modern pop, music accompanies us through every stage of life.\n\nListening to music can reduce stress and improve our mood. Studies have shown that music therapy can help patients recover from illness more quickly. It stimulates the brain and enhances cognitive function.\n\nLearning to play a musical instrument is also beneficial. It requires discipline, patience, and practice. The sense of accomplishment you feel when mastering a piece is incomparable. Music truly is a universal language that connects all of humanity.', 8, [
    const WordDef('cet4_w071', 'influence', '/ˈɪnfluəns/', 'v./n.', '影响；感化', etymology: 'in-(入) + flu(流) + ence → 流入 → 影响'),
    const WordDef('cet4_w072', 'transcend', '/trænˈsend/', 'v.', '超越；胜过', etymology: 'trans-(跨过) + scend(攀爬) → 攀爬过去 → 超越'),
    const WordDef('cet4_w073', 'accompany', '/əˈkʌmpəni/', 'v.', '陪伴；伴随'),
    const WordDef('cet4_w074', 'therapy', '/ˈθerəpi/', 'n.', '治疗；疗法'),
    const WordDef('cet4_w075', 'recover', '/rɪˈkʌvər/', 'v.', '恢复；康复', etymology: 're-(回) + cover(盖) → 盖回去 → 恢复'),
    const WordDef('cet4_w076', 'stimulate', '/ˈstɪmjuleɪt/', 'v.', '刺激；激发'),
    const WordDef('cet4_w077', 'cognitive', '/ˈkɑːɡnətɪv/', 'adj.', '认知的', etymology: 'cogn(知道) + itive(的) → 认知的'),
    const WordDef('cet4_w078', 'discipline', '/ˈdɪsəplɪn/', 'n.', '纪律；学科'),
    const WordDef('cet4_w079', 'accomplishment', '/əˈkɑːmplɪʃmənt/', 'n.', '成就；完成'),
    const WordDef('cet4_w080', 'universal', '/ˌjuːnɪˈvɜːrsl/', 'adj.', '普遍的；全世界的', etymology: 'uni-(一个) + vers(转) + al(的) → 转成一体的 → 普遍的'),
  ]),
  ArticleDef(
    'cet4_d9', 'Sports and Teamwork', 'Sports play an important role in our physical and social development. Regular exercise keeps our bodies healthy and our minds sharp. Team sports, in particular, teach us valuable lessons about cooperation and leadership.\n\nWhen you are part of a team, you learn to communicate effectively and support your teammates. Victory is sweeter when it is shared, and defeat is easier to bear when you face it together. These experiences build character and prepare us for challenges in life.\n\nFurthermore, sports teach us to set goals and work hard to achieve them. The discipline and determination developed through sports can be applied to academic and professional pursuits.', 9, [
    const WordDef('cet4_w081', 'teamwork', '/ˈtiːmwɜːrk/', 'n.', '团队合作'),
    const WordDef('cet4_w082', 'cooperation', '/koʊˌɑːpəˈreɪʃn/', 'n.', '合作；协作', collocation: 'in cooperation with 与…合作'),
    const WordDef('cet4_w083', 'leadership', '/ˈliːdərʃɪp/', 'n.', '领导力；领导地位'),
    const WordDef('cet4_w084', 'victory', '/ˈvɪktəri/', 'n.', '胜利；成功', etymology: 'vict(征服) + ory → 征服 → 胜利'),
    const WordDef('cet4_w085', 'defeat', '/dɪˈfiːt/', 'n./v.', '击败；失败'),
    const WordDef('cet4_w086', 'character', '/ˈkærəktər/', 'n.', '性格；品格；角色'),
    const WordDef('cet4_w087', 'challenge', '/ˈtʃælɪndʒ/', 'n./v.', '挑战', collocation: 'face a challenge 面对挑战'),
    const WordDef('cet4_w088', 'determination', '/dɪˌtɜːrmɪˈneɪʃn/', 'n.', '决心；决定'),
    const WordDef('cet4_w089', 'pursuit', '/pərˈsuːt/', 'n.', '追求；追赶', collocation: 'in pursuit of 追求'),
    const WordDef('cet4_w090', 'achieve', '/əˈtʃiːv/', 'v.', '实现；取得', collocation: 'achieve a goal 实现目标'),
  ]),
  ArticleDef(
    'cet4_d10', 'Looking to the Future', 'As we look to the future, it is clear that change is the only constant. The pace of technological advancement continues to accelerate, transforming every aspect of our lives. From artificial intelligence to renewable energy, innovation is reshaping the world.\n\nTo thrive in this rapidly evolving landscape, we must embrace lifelong learning. The skills that are valuable today may become outdated tomorrow. Flexibility and adaptability will be the most important qualities for future success.\n\nDespite the uncertainty, there is reason for optimism. Human creativity and ingenuity have always found solutions to challenges. By working together and staying curious, we can build a brighter future for everyone.', 10, [
    const WordDef('cet4_w091', 'constant', '/ˈkɑːnstənt/', 'adj./n.', '不变的；常数', etymology: 'con-(一起) + st(站立) + ant → 站在一起的 → 不变的'),
    const WordDef('cet4_w092', 'accelerate', '/əkˈseləreɪt/', 'v.', '加速；促进', etymology: 'ac-(向) + celer(快) + ate → 使加快 → 加速'),
    const WordDef('cet4_w093', 'artificial', '/ˌɑːrtɪˈfɪʃl/', 'adj.', '人造的；虚假的', collocation: 'artificial intelligence 人工智能'),
    const WordDef('cet4_w094', 'renewable', '/rɪˈnuːəbl/', 'adj.', '可再生的', collocation: 'renewable energy 可再生能源'),
    const WordDef('cet4_w095', 'innovation', '/ˌɪnəˈveɪʃn/', 'n.', '创新；革新', etymology: 'in-(进入) + nov(新) + ation → 进入新的 → 创新'),
    const WordDef('cet4_w096', 'thrive', '/θraɪv/', 'v.', '繁荣；茁壮成长'),
    const WordDef('cet4_w097', 'evolve', '/ɪˈvɑːlv/', 'v.', '进化；发展', etymology: 'e-(出) + volve(转) → 转出来 → 进化'),
    const WordDef('cet4_w098', 'flexibility', '/ˌfleksəˈbɪləti/', 'n.', '灵活性；柔韧性'),
    const WordDef('cet4_w099', 'optimism', '/ˈɑːptɪmɪzəm/', 'n.', '乐观；乐观主义'),
    const WordDef('cet4_w100', 'curious', '/ˈkjʊriəs/', 'adj.', '好奇的；求知欲强的'),
  ]),
];

// ═══════════════════════════════════════════════════════════════
// CONTENT DATA — CET6 (10 articles, ~15 words each)
// ═══════════════════════════════════════════════════════════════

final cet6Articles = [
  ArticleDef(
    'cet6_d1', 'The Impact of Globalization', 'Globalization has fundamentally transformed the world economy and reshaped international relations. The integration of markets across national boundaries has created unprecedented opportunities for trade and cultural exchange. However, this phenomenon has also generated considerable controversy.\n\nCritics argue that globalization exacerbates income inequality between developed and developing nations. The distribution of wealth remains highly uneven, with multinational corporations often exploiting cheap labor in poorer countries. Furthermore, the homogenization of culture threatens local traditions and identities.\n\nProponents contend that globalization lifts millions out of poverty and facilitates the spread of technology and knowledge. The interconnectivity of modern economies means that collaboration across borders has become essential for addressing global challenges.', 1, [
    const WordDef('cet6_w001', 'globalization', '/ˌɡloʊbəlaɪˈzeɪʃn/', 'n.', '全球化'),
    const WordDef('cet6_w002', 'transform', '/trænsˈfɔːrm/', 'v.', '转变；改造', etymology: 'trans-(跨越) + form(形状) → 改变形状 → 转变'),
    const WordDef('cet6_w003', 'integration', '/ˌɪntɪˈɡreɪʃn/', 'n.', '整合；一体化', etymology: 'in-(不) + tegr(碰) + ation → 不被碰触 → 整合'),
    const WordDef('cet6_w004', 'unprecedented', '/ʌnˈpresɪdentɪd/', 'adj.', '前所未有的', etymology: 'un-(不) + pre-(前) + ced(走) + ented → 没有前例的'),
    const WordDef('cet6_w005', 'phenomenon', '/fəˈnɑːmɪnən/', 'n.', '现象'),
    const WordDef('cet6_w006', 'controversy', '/ˈkɑːntrəvɜːrsi/', 'n.', '争议；争论', etymology: 'contro-(相反) + vers(转) + y → 转向相反 → 争论'),
    const WordDef('cet6_w007', 'exacerbate', '/ɪɡˈzæsərbeɪt/', 'v.', '加剧；恶化'),
    const WordDef('cet6_w008', 'inequality', '/ˌɪnɪˈkwɑːləti/', 'n.', '不平等；不均'),
    const WordDef('cet6_w009', 'exploit', '/ɪkˈsplɔɪt/', 'v.', '剥削；利用', etymology: 'ex-(出) + ploit(折叠) → 折叠出来 → 利用'),
    const WordDef('cet6_w010', 'homogenization', '/həˌmɑːdʒənəˈzeɪʃn/', 'n.', '同质化；均质化'),
    const WordDef('cet6_w011', 'facilitate', '/fəˈsɪlɪteɪt/', 'v.', '促进；使便利', etymology: 'facil(容易的) + itate → 使容易 → 促进'),
    const WordDef('cet6_w012', 'interconnectivity', '/ˌɪntərkəˌnektɪvəti/', 'n.', '互联互通'),
    const WordDef('cet6_w013', 'collaboration', '/kəˌlæbəˈreɪʃn/', 'n.', '合作；协作', collocation: 'collaboration with 与…合作'),
    const WordDef('cet6_w014', 'distribution', '/ˌdɪstrɪˈbjuːʃn/', 'n.', '分配；分发'),
    const WordDef('cet6_w015', 'identity', '/aɪˈdentəti/', 'n.', '身份；特性'),
  ]),
  ArticleDef(
    'cet6_d2', 'Advancements in Artificial Intelligence', 'Artificial intelligence has emerged as one of the most transformative technologies of the twenty-first century. Machine learning algorithms now power everything from recommendation systems to autonomous vehicles. The potential of AI to revolutionize industries is immense.\n\nDeep learning networks have achieved remarkable results in image recognition and natural language processing. These systems can analyze vast amounts of data with incredible speed and accuracy. However, concerns about job displacement and algorithmic bias continue to provoke debate among experts.\n\nThe ethical implications of AI require careful consideration. Questions about privacy, accountability, and the control of autonomous systems demand urgent attention. Striking a balance between innovation and regulation is crucial.', 2, [
    const WordDef('cet6_w016', 'emerge', '/iˈmɜːrdʒ/', 'v.', '出现；浮现', etymology: 'e-(出) + merge(浸) → 从浸泡中出来 → 浮现'),
    const WordDef('cet6_w017', 'transformative', '/trænsˈfɔːrmətɪv/', 'adj.', '变革性的；有改造力的'),
    const WordDef('cet6_w018', 'algorithm', '/ˈælɡərɪðəm/', 'n.', '算法'),
    const WordDef('cet6_w019', 'autonomous', '/ɔːˈtɑːnəməs/', 'adj.', '自主的；自治的', collocation: 'autonomous vehicle 自动驾驶汽车'),
    const WordDef('cet6_w020', 'revolutionize', '/ˌrevəˈluːʃənaɪz/', 'v.', '彻底改变；革命化'),
    const WordDef('cet6_w021', 'remarkable', '/rɪˈmɑːrkəbl/', 'adj.', '显著的；非凡的'),
    const WordDef('cet6_w022', 'recognition', '/ˌrekəɡˈnɪʃn/', 'n.', '识别；认可', etymology: 're-(再) + cogn(知道) + ition → 再次知道 → 识别'),
    const WordDef('cet6_w023', 'accuracy', '/ˈækjərəsi/', 'n.', '准确性；精确度'),
    const WordDef('cet6_w024', 'displacement', '/dɪsˈpleɪsmənt/', 'n.', '取代； displacement'),
    const WordDef('cet6_w025', 'bias', '/ˈbaɪəs/', 'n.', '偏见；偏差'),
    const WordDef('cet6_w026', 'ethical', '/ˈeθɪkl/', 'adj.', '伦理的；道德的'),
    const WordDef('cet6_w027', 'implication', '/ˌɪmplɪˈkeɪʃn/', 'n.', '含义；影响'),
    const WordDef('cet6_w028', 'privacy', '/ˈpraɪvəsi/', 'n.', '隐私；私密'),
    const WordDef('cet6_w029', 'accountability', '/əˌkaʊntəˈbɪləti/', 'n.', '责任；问责'),
    const WordDef('cet6_w030', 'regulation', '/ˌreɡjuˈleɪʃn/', 'n.', '监管；规定'),
  ]),
  ArticleDef(
    'cet6_d3', 'Climate Change and Sustainability', 'Climate change represents one of the most formidable challenges confronting humanity. The steady increase in global temperatures has led to melting polar ice caps, rising sea levels, and more frequent extreme weather events. Scientists overwhelmingly attribute these changes to human activities.\n\nThe transition to a low-carbon economy requires substantial investment in renewable energy infrastructure. Solar and wind power have become increasingly cost-competitive with fossil fuels. Nevertheless, the pace of transition remains insufficient to meet international climate targets.\n\nCorporate sustainability initiatives and government policies play a complementary role in reducing emissions. Carbon pricing mechanisms, such as cap-and-trade systems, incentivize businesses to adopt cleaner technologies. Consumer behavior also exerts a significant influence on environmental outcomes.', 3, [
    const WordDef('cet6_w031', 'formidable', '/fɔːrˈmɪdəbl/', 'adj.', '可怕的；艰巨的'),
    const WordDef('cet6_w032', 'confront', '/kənˈfrʌnt/', 'v.', '面对；对抗', etymology: 'con-(一起) + front(前面) → 到面前来 → 面对'),
    const WordDef('cet6_w033', 'attribute', '/əˈtrɪbjuːt/', 'v.', '归因于；属性', collocation: 'attribute to 归因于'),
    const WordDef('cet6_w034', 'transition', '/trænˈzɪʃn/', 'n.', '过渡；转变'),
    const WordDef('cet6_w035', 'substantial', '/səbˈstænʃl/', 'adj.', '大量的；实质的', etymology: 'sub-(在…下) + st(站立) + antial → 站立在下面的 → 实质的'),
    const WordDef('cet6_w036', 'infrastructure', '/ˈɪnfrəstrʌktʃər/', 'n.', '基础设施', etymology: 'infra-(在…下) + structure(结构) → 下面的结构 → 基础设施'),
    const WordDef('cet6_w037', 'competitive', '/kəmˈpetətɪv/', 'adj.', '有竞争力的'),
    const WordDef('cet6_w038', 'nevertheless', '/ˌnevərðəˈles/', 'adv.', '然而；尽管如此'),
    const WordDef('cet6_w039', 'insufficient', '/ˌɪnsəˈfɪʃnt/', 'adj.', '不充分的；不足的'),
    const WordDef('cet6_w040', 'complementary', '/ˌkɑːmplɪˈmentri/', 'adj.', '互补的；补充的'),
    const WordDef('cet6_w041', 'emission', '/iˈmɪʃn/', 'n.', '排放；散发'),
    const WordDef('cet6_w042', 'incentivize', '/ɪnˈsentɪvaɪz/', 'v.', '激励；刺激'),
    const WordDef('cet6_w043', 'exert', '/ɪɡˈzɜːrt/', 'v.', '施加；发挥', collocation: 'exert influence on 对…施加影响'),
    const WordDef('cet6_w044', 'mechanism', '/ˈmekənɪzəm/', 'n.', '机制；机理'),
    const WordDef('cet6_w045', 'outcome', '/ˈaʊtkʌm/', 'n.', '结果；结局'),
  ]),
  ArticleDef(
    'cet6_d4', 'The Evolution of Social Media', 'Social media platforms have fundamentally altered the landscape of human communication. The proliferation of smartphones and high-speed internet has made these platforms ubiquitous in modern society. People now consume and share information at an unprecedented scale.\n\nThe psychological effects of social media use have attracted considerable research attention. Studies indicate that excessive usage correlates with increased anxiety and diminished self-esteem among adolescents. The phenomenon of social comparison often exacerbates these negative outcomes.\n\nAlgorithmic content curation creates echo chambers that reinforce existing beliefs. This fragmentation of public discourse poses challenges for democratic societies. Addressing these issues requires a sophisticated understanding of both technology and human behavior.', 4, [
    const WordDef('cet6_w046', 'alter', '/ˈɔːltər/', 'v.', '改变；修改'),
    const WordDef('cet6_w047', 'proliferation', '/prəˌlɪfəˈreɪʃn/', 'n.', '激增；扩散'),
    const WordDef('cet6_w048', 'ubiquitous', '/juːˈbɪkwɪtəs/', 'adj.', '无处不在的', etymology: 'ubi(哪里) + quitous → 在任何地方 → 无处不在'),
    const WordDef('cet6_w049', 'psychological', '/ˌsaɪkəˈlɑːdʒɪkl/', 'adj.', '心理的；心理学的', etymology: 'psych(心灵) + ological(学的) → 心理的'),
    const WordDef('cet6_w050', 'correlate', '/ˈkɔːrəleɪt/', 'v.', '关联；相关', collocation: 'correlate with 与…相关'),
    const WordDef('cet6_w051', 'diminish', '/dɪˈmɪnɪʃ/', 'v.', '减少；降低', etymology: 'di-(向下) + min(小) + ish → 向下变小 → 减少'),
    const WordDef('cet6_w052', 'self-esteem', '/ˌself ɪˈstiːm/', 'n.', '自尊；自尊心'),
    const WordDef('cet6_w053', 'adolescent', '/ˌædəˈlesnt/', 'n.', '青少年'),
    const WordDef('cet6_w054', 'comparison', '/kəmˈpærɪsn/', 'n.', '比较；对比'),
    const WordDef('cet6_w055', 'curation', '/kjʊˈreɪʃn/', 'n.', '策展；精选'),
    const WordDef('cet6_w056', 'echo', '/ˈekoʊ/', 'n.', '回声；回响', collocation: 'echo chamber 信息茧房'),
    const WordDef('cet6_w057', 'reinforce', '/ˌriːɪnˈfɔːrs/', 'v.', '加强；强化', etymology: 're-(再) + in(入) + force(力量) → 再次注入力量 → 加强'),
    const WordDef('cet6_w058', 'fragmentation', '/ˌfræɡmenˈteɪʃn/', 'n.', '分裂；破碎'),
    const WordDef('cet6_w059', 'discourse', '/ˈdɪskɔːrs/', 'n.', '论述；话语'),
    const WordDef('cet6_w060', 'sophisticated', '/səˈfɪstɪkeɪtɪd/', 'adj.', '复杂的；精密的；老练的'),
  ]),
  ArticleDef(
    'cet6_d5', 'Modern Economic Challenges', 'The contemporary global economy faces a complex array of challenges. Inflationary pressures have eroded purchasing power across many nations, while supply chain disruptions continue to impede economic recovery. Central banks confront the delicate task of controlling inflation without triggering recessions.\n\nThe labor market has undergone substantial transformation, with remote work becoming increasingly prevalent. This shift has profound implications for urban economies, commercial real estate, and the geographical distribution of employment opportunities.\n\nIncome inequality remains a persistent concern. The disparity between high-income and low-income households has widened considerably over recent decades. Policymakers are exploring various interventions, including progressive taxation and social welfare programs.', 5, [
    const WordDef('cet6_w061', 'contemporary', '/kənˈtempəreri/', 'adj.', '当代的；同时代的', etymology: 'con-(一起) + tempor(时间) + ary → 同时间的 → 当代的'),
    const WordDef('cet6_w062', 'inflationary', '/ɪnˈfleɪʃəneri/', 'adj.', '通货膨胀的'),
    const WordDef('cet6_w063', 'erode', '/ɪˈroʊd/', 'v.', '侵蚀；削弱', etymology: 'e-(出) + rode(咬) → 咬掉 → 侵蚀'),
    const WordDef('cet6_w064', 'disruption', '/dɪsˈrʌpʃn/', 'n.', '中断；破坏', collocation: 'supply chain disruption 供应链中断'),
    const WordDef('cet6_w065', 'impede', '/ɪmˈpiːd/', 'v.', '阻碍；妨碍'),
    const WordDef('cet6_w066', 'trigger', '/ˈtrɪɡər/', 'v.', '触发；引发'),
    const WordDef('cet6_w067', 'recession', '/rɪˈseʃn/', 'n.', '衰退；经济衰退', etymology: 're-(回) + cess(走) + ion → 走回去 → 衰退'),
    const WordDef('cet6_w068', 'prevalent', '/ˈprevələnt/', 'adj.', '普遍的；流行的'),
    const WordDef('cet6_w069', 'profound', '/prəˈfaʊnd/', 'adj.', '深远的；深刻的', etymology: 'pro-(向前) + found(底部) → 向底部 → 深刻的'),
    const WordDef('cet6_w070', 'disparity', '/dɪˈspærəti/', 'n.', '差距；不等'),
    const WordDef('cet6_w071', 'intervention', '/ˌɪntərˈvenʃn/', 'n.', '干预；介入', etymology: 'inter-(之间) + ven(来) + tion → 来到之间 → 干预'),
    const WordDef('cet6_w072', 'progressive', '/prəˈɡresɪv/', 'adj.', '进步的；渐进的'),
    const WordDef('cet6_w073', 'taxation', '/tækˈseɪʃn/', 'n.', '税收；征税'),
    const WordDef('cet6_w074', 'persistent', '/pərˈsɪstənt/', 'adj.', '持续的；执着的'),
    const WordDef('cet6_w075', 'recovery', '/rɪˈkʌvəri/', 'n.', '恢复；复苏'),
  ]),
  ArticleDef(
    'cet6_d6', 'Advances in Medical Research', 'Recent breakthroughs in medical research have revolutionized our understanding of disease and treatment. The development of mRNA vaccine technology represents a paradigm shift in immunization strategies. This innovation enabled the rapid response to the global pandemic and holds promise for combating other diseases.\n\nPrecision medicine tailors treatment to individual genetic profiles, vastly improving therapeutic outcomes. Genomic sequencing has become more accessible, allowing for early detection of hereditary conditions. These advances in diagnostics facilitate timely intervention.\n\nNevertheless, significant challenges remain. Antimicrobial resistance threatens to undermine decades of medical progress. The disparity in healthcare access between affluent and impoverished communities continues to widen. Addressing these issues demands sustained investment and international cooperation.', 6, [
    const WordDef('cet6_w076', 'breakthrough', '/ˈbreɪkθruː/', 'n.', '突破；重大发现'),
    const WordDef('cet6_w077', 'vaccine', '/vækˈsiːn/', 'n.', '疫苗'),
    const WordDef('cet6_w078', 'paradigm', '/ˈpærədaɪm/', 'n.', '范式；模式', collocation: 'paradigm shift 范式转变'),
    const WordDef('cet6_w079', 'immunization', '/ˌɪmjuːnəˈzeɪʃn/', 'n.', '免疫；免疫接种'),
    const WordDef('cet6_w080', 'pandemic', '/pænˈdemɪk/', 'n.', '大流行病', etymology: 'pan-(全部) + dem(人民) + ic → 影响所有人的 → 大流行病'),
    const WordDef('cet6_w081', 'precision', '/prɪˈsɪʒn/', 'n.', '精确；精密', collocation: 'precision medicine 精准医疗'),
    const WordDef('cet6_w082', 'genetic', '/dʒəˈnetɪk/', 'adj.', '基因的；遗传的'),
    const WordDef('cet6_w083', 'therapeutic', '/ˌθerəˈpjuːtɪk/', 'adj.', '治疗的；有疗效的'),
    const WordDef('cet6_w084', 'genomic', '/dʒəˈnoʊmɪk/', 'adj.', '基因组的'),
    const WordDef('cet6_w085', 'diagnostics', '/ˌdaɪəɡˈnɑːstɪks/', 'n.', '诊断学；诊断'),
    const WordDef('cet6_w086', 'antimicrobial', '/ˌæntimaɪˈkroʊbiəl/', 'adj.', '抗菌的'),
    const WordDef('cet6_w087', 'resistance', '/rɪˈzɪstəns/', 'n.', '抵抗；耐药性'),
    const WordDef('cet6_w088', 'affluent', '/ˈæfluənt/', 'adj.', '富裕的；富足的'),
    const WordDef('cet6_w089', 'impoverished', '/ɪmˈpɑːvərɪʃt/', 'adj.', '贫困的；赤贫的'),
    const WordDef('cet6_w090', 'sustained', '/səˈsteɪnd/', 'adj.', '持续的；持久的'),
  ]),
  ArticleDef(
    'cet6_d7', 'The Psychology of Human Behavior', 'Human behavior is influenced by a complex interplay of biological, psychological, and social factors. Behavioral psychology examines how environmental stimuli shape our actions through conditioning and reinforcement. Cognitive psychology investigates mental processes such as memory, reasoning, and decision-making.\n\nSocial psychology explores how individuals behave within groups and how social influence shapes our perceptions. Conformity, obedience, and group dynamics have been extensively studied through controlled experiments. These phenomena often reveal the gap between our intentions and actual behavior.\n\nUnderstanding the underlying mechanisms of behavior has practical applications. Behavioral interventions are employed in public health campaigns, educational strategies, and organizational management. The field continues to evolve, incorporating insights from neuroscience.', 7, [
    const WordDef('cet6_w091', 'behavioral', '/bɪˈheɪvjərəl/', 'adj.', '行为的'),
    const WordDef('cet6_w092', 'stimulus', '/ˈstɪmjələs/', 'n.', '刺激；刺激物'),
    const WordDef('cet6_w093', 'conditioning', '/kənˈdɪʃənɪŋ/', 'n.', '条件作用；训练'),
    const WordDef('cet6_w094', 'reinforcement', '/ˌriːɪnˈfɔːrsmənt/', 'n.', '强化；加强'),
    const WordDef('cet6_w095', 'cognitive', '/ˈkɑːɡnətɪv/', 'adj.', '认知的', etymology: 'cogn(知道) + itive(的) → 认知的'),
    const WordDef('cet6_w096', 'perception', '/pərˈsepʃn/', 'n.', '感知；认知', etymology: 'per-(完全) + cept(拿) + ion → 完全拿住 → 感知'),
    const WordDef('cet6_w097', 'conformity', '/kənˈfɔːrməti/', 'n.', '从众；一致性'),
    const WordDef('cet6_w098', 'obedience', '/əˈbiːdiəns/', 'n.', '服从；顺从'),
    const WordDef('cet6_w099', 'dynamics', '/daɪˈnæmɪks/', 'n.', '动力学；动态'),
    const WordDef('cet6_w100', 'intention', '/ɪnˈtenʃn/', 'n.', '意图；目的', etymology: 'in-(入) + tent(伸展) + ion → 伸入心中 → 意图'),
    const WordDef('cet6_w101', 'intervention', '/ˌɪntərˈvenʃn/', 'n.', '干预；介入'),
    const WordDef('cet6_w102', 'campaign', '/kæmˈpeɪn/', 'n.', '活动；运动；战役'),
    const WordDef('cet6_w103', 'organizational', '/ˌɔːrɡənəˈzeɪʃənl/', 'adj.', '组织的；机构的'),
    const WordDef('cet6_w104', 'neuroscience', '/ˈnʊroʊsaɪəns/', 'n.', '神经科学'),
    const WordDef('cet6_w105', 'incorporate', '/ɪnˈkɔːrpəreɪt/', 'v.', '包含；吸收', etymology: 'in-(进入) + corpor(身体) + ate → 进入身体 → 吸收'),
  ]),
  ArticleDef(
    'cet6_d8', 'Urban Development and Planning', 'Urbanization represents one of the most significant demographic trends of our era. Cities have become hubs of economic activity, innovation, and cultural exchange. However, rapid urban growth presents substantial challenges in infrastructure, housing, and environmental sustainability.\n\nUrban planning has evolved from a predominantly technical discipline to a multidisciplinary field. Contemporary planners must reconcile competing demands for economic development, social equity, and ecological preservation. Participatory planning processes engage citizens in shaping their communities.\n\nSmart city initiatives leverage technology to enhance urban efficiency and quality of life. Sensors, data analytics, and integrated systems optimize traffic flow, energy consumption, and waste management. These innovations promise to make cities more resilient.', 8, [
    const WordDef('cet6_w106', 'urbanization', '/ˌɜːrbənəˈzeɪʃn/', 'n.', '城市化'),
    const WordDef('cet6_w107', 'demographic', '/ˌdeməˈɡræfɪk/', 'adj.', '人口统计的；人口的'),
    const WordDef('cet6_w108', 'hub', '/hʌb/', 'n.', '中心；枢纽'),
    const WordDef('cet6_w109', 'predominantly', '/prɪˈdɑːmɪnəntli/', 'adv.', '主要地；占主导地位地'),
    const WordDef('cet6_w110', 'multidisciplinary', '/ˌmʌltɪˈdɪsəplɪneri/', 'adj.', '多学科的', etymology: 'multi-(多) + discipline(学科) + ary → 多学科的'),
    const WordDef('cet6_w111', 'reconcile', '/ˈrekənsaɪl/', 'v.', '调和；使一致'),
    const WordDef('cet6_w112', 'equity', '/ˈekwəti/', 'n.', '公平；公正'),
    const WordDef('cet6_w113', 'ecological', '/ˌiːkəˈlɑːdʒɪkl/', 'adj.', '生态的'),
    const WordDef('cet6_w114', 'participatory', '/pɑːrˈtɪsɪpətɔːri/', 'adj.', '参与的； participatory'),
    const WordDef('cet6_w115', 'leverage', '/ˈlevərɪdʒ/', 'v./n.', '利用；杠杆作用'),
    const WordDef('cet6_w116', 'optimize', '/ˈɑːptɪmaɪz/', 'v.', '优化；使优化'),
    const WordDef('cet6_w117', 'consumption', '/kənˈsʌmpʃn/', 'n.', '消费；消耗', etymology: 'con-(全部) + sumpt(拿) + ion → 全部拿走 → 消费'),
    const WordDef('cet6_w118', 'resilient', '/rɪˈzɪliənt/', 'adj.', '有韧性的；能恢复的'),
    const WordDef('cet6_w119', 'initiative', '/ɪˈnɪʃətɪv/', 'n.', '倡议；主动性'),
    const WordDef('cet6_w120', 'integrate', '/ˈɪntɪɡreɪt/', 'v.', '整合；融入'),
  ]),
  ArticleDef(
    'cet6_d9', 'The Role of Higher Education', 'Higher education institutions serve as cornerstone institutions for knowledge creation and dissemination. Universities are not merely centers for vocational training but also sites of critical inquiry and intellectual exploration. The ideal of academic freedom protects scholars pursuing knowledge without external interference.\n\nThe corporatization of universities has generated considerable debate. Critics contend that the increasing emphasis on marketable skills undermines the broader purposes of education. The tension between vocational preparation and liberal arts education remains unresolved.\n\nInternationalization has become a prominent trend in higher education. Study abroad programs, cross-border research collaborations, and international student mobility enrich the academic environment. These exchanges cultivate global perspectives necessary for addressing transnational challenges.', 9, [
    const WordDef('cet6_w121', 'cornerstone', '/ˈkɔːrnərstoʊn/', 'n.', '基石；基础'),
    const WordDef('cet6_w122', 'dissemination', '/dɪˌsemɪˈneɪʃn/', 'n.', '传播；散布', etymology: 'dis-(四散) + semin(种子) + ation → 撒种子 → 传播'),
    const WordDef('cet6_w123', 'vocational', '/voʊˈkeɪʃənl/', 'adj.', '职业的', collocation: 'vocational training 职业培训'),
    const WordDef('cet6_w124', 'inquiry', '/ˈɪnkwəri/', 'n.', '探究；询问'),
    const WordDef('cet6_w125', 'intellectual', '/ˌɪntəˈlektʃuəl/', 'adj.', '智力的；知识的', etymology: 'intel-(在…之间) + lect(选择) + ual → 能选择的 → 智力的'),
    const WordDef('cet6_w126', 'interference', '/ˌɪntərˈfɪrəns/', 'n.', '干涉；干扰'),
    const WordDef('cet6_w127', 'corporatization', '/ˌkɔːrpərətaɪˈzeɪʃn/', 'n.', '企业化；公司化'),
    const WordDef('cet6_w128', 'undermine', '/ˌʌndərˈmaɪn/', 'v.', '削弱；破坏', etymology: 'under-(在…下) + mine(挖) → 在下面挖 → 削弱'),
    const WordDef('cet6_w129', 'tension', '/ˈtenʃn/', 'n.', '紧张；张力'),
    const WordDef('cet6_w130', 'prominent', '/ˈprɑːmɪnənt/', 'adj.', '突出的；著名的', etymology: 'pro-(向前) + min(突出) + ent → 向前突出的 → 突出的'),
    const WordDef('cet6_w131', 'collaboration', '/kəˌlæbəˈreɪʃn/', 'n.', '合作；协作'),
    const WordDef('cet6_w132', 'cultivate', '/ˈkʌltɪveɪt/', 'v.', '培养；栽培', etymology: 'cult(耕种) + ivate → 耕种 → 培养'),
    const WordDef('cet6_w133', 'perspective', '/pərˈspektɪv/', 'n.', '视角；观点', etymology: 'per-(通过) + spect(看) + ive → 看透 → 视角'),
    const WordDef('cet6_w134', 'transnational', '/trænzˈnæʃənl/', 'adj.', '跨国的'),
    const WordDef('cet6_w135', 'unresolved', '/ˌʌnrɪˈzɑːlvd/', 'adj.', '未解决的'),
  ]),
  ArticleDef(
    'cet6_d10', 'Cultural Heritage and Preservation', 'Cultural heritage encompasses the tangible and intangible legacies inherited from past generations. Historic monuments, artifacts, and archaeological sites represent irreplaceable resources that inform our collective identity. Traditional knowledge, rituals, and languages constitute equally vital aspects of heritage.\n\nThe preservation of cultural heritage faces numerous threats. Urban development, climate change, armed conflict, and tourism pressure endanger vulnerable sites worldwide. The deliberate destruction of cultural property in conflict zones has drawn international condemnation.\n\nInternational organizations such as UNESCO coordinate global preservation efforts. The interplay between heritage conservation and community development requires careful negotiation. Sustainable tourism models seek to balance visitor access with site protection for future generations.', 10, [
    const WordDef('cet6_w136', 'heritage', '/ˈherɪtɪdʒ/', 'n.', '遗产；传统'),
    const WordDef('cet6_w137', 'encompass', '/ɪnˈkʌmpəs/', 'v.', '包含；包围', etymology: 'en-(使) + compass(范围) → 使在范围内 → 包含'),
    const WordDef('cet6_w138', 'tangible', '/ˈtændʒəbl/', 'adj.', '有形的；可触摸的', etymology: 'tang(触摸) + ible(能) → 能触摸的 → 有形的'),
    const WordDef('cet6_w139', 'intangible', '/ɪnˈtændʒəbl/', 'adj.', '无形的', collocation: 'intangible cultural heritage 非物质文化遗产'),
    const WordDef('cet6_w140', 'monument', '/ˈmɑːnjumənt/', 'n.', '纪念碑；历史遗迹'),
    const WordDef('cet6_w141', 'artifact', '/ˈɑːrtɪfækt/', 'n.', '手工艺品；文物'),
    const WordDef('cet6_w142', 'archaeological', '/ˌɑːrkiəˈlɑːdʒɪkl/', 'adj.', '考古的'),
    const WordDef('cet6_w143', 'irreplaceable', '/ˌɪrɪˈpleɪsəbl/', 'adj.', '不可替代的'),
    const WordDef('cet6_w144', 'condemnation', '/ˌkɑːndemˈneɪʃn/', 'n.', '谴责；定罪'),
    const WordDef('cet6_w145', 'coordinate', '/koʊˈɔːrdɪneɪt/', 'v.', '协调；统筹', etymology: 'co-(一起) + ordin(顺序) + ate → 按顺序放在一起 → 协调'),
    const WordDef('cet6_w146', 'conservation', '/ˌkɑːnsərˈveɪʃn/', 'n.', '保护；保存'),
    const WordDef('cet6_w147', 'negotiation', '/nɪˌɡoʊʃiˈeɪʃn/', 'n.', '谈判；协商'),
    const WordDef('cet6_w148', 'vulnerable', '/ˈvʌlnərəbl/', 'adj.', '脆弱的；易受伤的'),
    const WordDef('cet6_w149', 'deliberate', '/dɪˈlɪbərət/', 'adj.', '故意的；深思熟虑的'),
    const WordDef('cet6_w150', 'endanger', '/ɪnˈdeɪndʒər/', 'v.', '危及；使濒危'),
  ]),
];

// ═══════════════════════════════════════════════════════════════
// CONTENT DATA — 考研 (10 articles, ~15 words each)
// ═══════════════════════════════════════════════════════════════

final kyArticles = [
  ArticleDef(
    'ky_d1', 'The Nature of Scientific Inquiry', 'Scientific inquiry constitutes the systematic pursuit of knowledge through observation, experimentation, and theoretical interpretation. The scientific method, refined over centuries, provides a rigorous framework for investigating natural phenomena. Its strength lies in its self-correcting nature — hypotheses are continually tested, revised, or discarded based on empirical evidence.\n\nThomas Kuhn\'s seminal work on paradigm shifts illuminated how scientific progress occurs not through gradual accumulation but through revolutionary transformations. Normal science operates within established paradigms until anomalies accumulate to such an extent that a crisis emerges, precipitating a scientific revolution.\n\nContemporary philosophy of science acknowledges the inherent uncertainty and provisional character of scientific knowledge. The demarcation problem — distinguishing science from pseudoscience — remains philosophically contentious.', 1, [
    const WordDef('ky_w001', 'inquiry', '/ɪnˈkwaɪəri/', 'n.', '探究；调查', etymology: 'in-(向内) + quir(问) + y → 向内追问 → 探究'),
    const WordDef('ky_w002', 'constitute', '/ˈkɑːnstɪtuːt/', 'v.', '构成；制定', etymology: 'con-(一起) + stit(站立) + ute → 站在一起 → 构成'),
    const WordDef('ky_w003', 'empirical', '/ɪmˈpɪrɪkl/', 'adj.', '经验主义的；基于经验的', collocation: 'empirical evidence 经验证据'),
    const WordDef('ky_w004', 'hypothesis', '/haɪˈpɑːθəsɪs/', 'n.', '假说；假设'),
    const WordDef('ky_w005', 'seminal', '/ˈsemɪnl/', 'adj.', '开创性的； seminal'),
    const WordDef('ky_w006', 'paradigm', '/ˈpærədaɪm/', 'n.', '范式；典范', collocation: 'paradigm shift 范式转变'),
    const WordDef('ky_w007', 'illuminate', '/ɪˈluːmɪneɪt/', 'v.', '阐明；照亮', etymology: 'il-(向内) + lumin(光) + ate → 光照进来 → 阐明'),
    const WordDef('ky_w008', 'anomaly', '/əˈnɑːməli/', 'n.', '异常；反常现象'),
    const WordDef('ky_w009', 'accumulate', '/əˈkjuːmjəleɪt/', 'v.', '积累；积聚', etymology: 'ac-(向) + cumul(堆积) + ate → 不断堆积 → 积累'),
    const WordDef('ky_w010', 'precipitate', '/prɪˈsɪpɪteɪt/', 'v.', '促使；加速'),
    const WordDef('ky_w011', 'inherent', '/ɪnˈhɪrənt/', 'adj.', '固有的；内在的', etymology: 'in-(在内) + her(粘) + ent → 粘在里面的 → 固有的'),
    const WordDef('ky_w012', 'provisional', '/prəˈvɪʒənl/', 'adj.', '临时的；暂定的'),
    const WordDef('ky_w013', 'demarcation', '/ˌdiːmɑːrˈkeɪʃn/', 'n.', '划界；区分'),
    const WordDef('ky_w014', 'contentious', '/kənˈtenʃəs/', 'adj.', '有争议的；引起争论的'),
    const WordDef('ky_w015', 'discard', '/dɪsˈkɑːrd/', 'v.', '丢弃；抛弃', etymology: 'dis-(离开) + card(纸牌) → 把牌扔掉 → 丢弃'),
  ]),
  ArticleDef(
    'ky_d2', 'Economic Theory and Policy', 'Classical economic theory, as formulated by Adam Smith, posited that markets function optimally when left to self-regulate through the invisible hand of supply and demand. This laissez-faire approach dominated economic thought for much of the nineteenth century. However, the Great Depression exposed fundamental weaknesses in this framework.\n\nJohn Maynard Keynes revolutionized macroeconomic theory by advocating for government intervention during economic downturns. His assertions regarding aggregate demand management shaped fiscal policy for decades. The subsequent synthesis between Keynesian and classical approaches produced the neoclassical synthesis that remains influential.\n\nContemporary economic discourse encompasses behavioral economics, which incorporates psychological insights into economic models. This interdisciplinary approach challenges the assumption of rational actors, revealing systematic biases in decision-making. The implications for regulatory policy are substantial.', 2, [
    const WordDef('ky_w016', 'formulate', '/ˈfɔːrmjuleɪt/', 'v.', '制定；阐述', etymology: 'form(形状) + ulate → 成形 → 阐述'),
    const WordDef('ky_w017', 'optimal', '/ˈɑːptɪməl/', 'adj.', '最佳的；最适宜的'),
    const WordDef('ky_w018', 'expose', '/ɪkˈspoʊz/', 'v.', '暴露；揭露', etymology: 'ex-(出) + pose(放置) → 放出来 → 暴露'),
    const WordDef('ky_w019', 'fundamental', '/ˌfʌndəˈmentl/', 'adj.', '基本的；根本的'),
    const WordDef('ky_w020', 'advocate', '/ˈædvəkeɪt/', 'v.', '提倡；主张', etymology: 'ad-(向) + voc(叫喊) + ate → 向…喊 → 提倡'),
    const WordDef('ky_w021', 'intervention', '/ˌɪntərˈvenʃn/', 'n.', '干预；介入'),
    const WordDef('ky_w022', 'aggregate', '/ˈæɡrɪɡət/', 'adj./n.', '总计的；总量'),
    const WordDef('ky_w023', 'fiscal', '/ˈfɪskl/', 'adj.', '财政的；国库的', collocation: 'fiscal policy 财政政策'),
    const WordDef('ky_w024', 'synthesis', '/ˈsɪnθəsɪs/', 'n.', '综合；合成', etymology: 'syn-(一起) + thesis(放置) → 放在一起 → 综合'),
    const WordDef('ky_w025', 'incorporate', '/ɪnˈkɔːrpəreɪt/', 'v.', '合并；包含'),
    const WordDef('ky_w026', 'interdisciplinary', '/ˌɪntərˈdɪsəplɪneri/', 'adj.', '跨学科的'),
    const WordDef('ky_w027', 'systematic', '/ˌsɪstəˈmætɪk/', 'adj.', '系统的；有体系的'),
    const WordDef('ky_w028', 'regulatory', '/ˈreɡjələtɔːri/', 'adj.', '监管的；调整的'),
    const WordDef('ky_w029', 'assumption', '/əˈsʌmpʃn/', 'n.', '假设；假定', etymology: 'as-(向) + sumpt(拿) + ion → 拿来 → 假定'),
    const WordDef('ky_w030', 'implication', '/ˌɪmplɪˈkeɪʃn/', 'n.', '含义；影响'),
  ]),
  ArticleDef(
    'ky_d3', 'Philosophical Ethics', 'Ethical philosophy examines the foundations of moral judgment and the principles governing human conduct. Three major normative frameworks have historically dominated Western ethical thought: consequentialism, deontology, and virtue ethics. Each offers a distinct perspective on what constitutes moral action.\n\nConsequentialism, particularly utilitarianism as developed by Bentham and Mill, evaluates actions based on their outcomes. The principle of maximizing overall happiness provides a straightforward criterion for moral decision-making. Critics contend that this approach fails to adequately respect individual rights.\n\nDeontological ethics, associated with Kant\'s categorical imperative, maintains that certain actions are intrinsically right or wrong irrespective of consequences. Virtue ethics, rooted in Aristotle\'s philosophy, emphasizes moral character rather than rules or results.', 3, [
    const WordDef('ky_w031', 'ethical', '/ˈeθɪkl/', 'adj.', '伦理的；道德的'),
    const WordDef('ky_w032', 'normative', '/ˈnɔːrmətɪv/', 'adj.', '规范的；标准的'),
    const WordDef('ky_w033', 'consequentialism', '/ˌkɑːnsɪˈkwenʃəlɪzəm/', 'n.', '后果主义'),
    const WordDef('ky_w034', 'deontology', '/ˌdiːɑːnˈtɑːlədʒi/', 'n.', '义务论；道义论'),
    const WordDef('ky_w035', 'utilitarianism', '/juːˌtɪlɪˈteriənɪzəm/', 'n.', '功利主义'),
    const WordDef('ky_w036', 'criterion', '/kraɪˈtɪriən/', 'n.', '标准；准则'),
    const WordDef('ky_w037', 'categorical', '/ˌkætəˈɡɔːrɪkl/', 'adj.', '绝对的；分类的', collocation: 'categorical imperative 绝对命令'),
    const WordDef('ky_w038', 'intrinsic', '/ɪnˈtrɪnsɪk/', 'adj.', '内在的；固有的', etymology: 'intr-(内部) + insic → 内在的'),
    const WordDef('ky_w039', 'irrespective', '/ˌɪrɪˈspektɪv/', 'adj.', '不管；不顾', collocation: 'irrespective of 不管'),
    const WordDef('ky_w040', 'autonomy', '/ɔːˈtɑːnəmi/', 'n.', '自治；自主', etymology: 'auto-(自己) + nomy(法则) → 自己的法则 → 自治'),
    const WordDef('ky_w041', 'imperative', '/ɪmˈperətɪv/', 'n./adj.', '命令；必要的'),
    const WordDef('ky_w042', 'maximize', '/ˈmæksɪmaɪz/', 'v.', '最大化；最大化'),
    const WordDef('ky_w043', 'straightforward', '/ˌstreɪtˈfɔːrwərd/', 'adj.', '直接的；简单的'),
    const WordDef('ky_w044', 'character', '/ˈkærəktər/', 'n.', '品格；特征'),
    const WordDef('ky_w045', 'emphasize', '/ˈemfəsaɪz/', 'v.', '强调；着重', etymology: 'em-(使) + phas(说) + ize → 着重说 → 强调'),
  ]),
  ArticleDef(
    'ky_d4', 'Social Stratification and Mobility', 'Social stratification refers to the hierarchical arrangement of individuals within a society based on factors such as wealth, power, and prestige. Sociologists have extensively documented how structural inequalities perpetuate across generations. The concept of social mobility measures the ability of individuals to move between strata.\n\nPierre Bourdieu\'s theoretical framework distinguishes between economic, cultural, and social capital. These forms of capital interact to reproduce social advantage. Educational institutions, rather than functioning as equalizers, often serve to legitimize and transmit existing hierarchies.\n\nMeritocracy, the notion that advancement should be based on individual talent and effort, remains a contested ideal. Critics argue that ostensibly meritocratic systems conceal systematic advantages enjoyed by privileged groups.', 4, [
    const WordDef('ky_w046', 'stratification', '/ˌstrætɪfɪˈkeɪʃn/', 'n.', '分层；阶层化'),
    const WordDef('ky_w047', 'hierarchical', '/ˌhaɪəˈrɑːrkl/', 'adj.', '等级的；等级制度的'),
    const WordDef('ky_w048', 'prestige', '/preˈstiːʒ/', 'n.', '声望；威信'),
    const WordDef('ky_w049', 'perpetuate', '/pərˈpetʃueɪt/', 'v.', '使永存；使持续', etymology: 'per-(贯穿) + pet(追求) + uate → 永远追求 → 使永存'),
    const WordDef('ky_w050', 'mobility', '/moʊˈbɪləti/', 'n.', '流动性；机动性', collocation: 'social mobility 社会流动'),
    const WordDef('ky_w051', 'distinguish', '/dɪˈstɪŋɡwɪʃ/', 'v.', '区分；辨别', etymology: 'dis-(分开) + sting(刺) + uish → 把刺分开 → 区分'),
    const WordDef('ky_w052', 'capital', '/ˈkæpɪtl/', 'n.', '资本；资金'),
    const WordDef('ky_w053', 'reproduce', '/ˌriːprəˈduːs/', 'v.', '再生产；复制'),
    const WordDef('ky_w054', 'legitimize', '/lɪˈdʒɪtəmaɪz/', 'v.', '使合法化；使合理'),
    const WordDef('ky_w055', 'meritocracy', '/ˌmerɪˈtɑːkrəsi/', 'n.', '精英统治； meritocracy'),
    const WordDef('ky_w056', 'contested', '/kənˈtestɪd/', 'adj.', '有争议的'),
    const WordDef('ky_w057', 'ostensibly', '/ɑːˈstensəbli/', 'adv.', '表面上； ostensibly'),
    const WordDef('ky_w058', 'conceal', '/kənˈsiːl/', 'v.', '隐藏；隐瞒', etymology: 'con-(完全) + ceal(隐藏) → 完全隐藏 → 隐瞒'),
    const WordDef('ky_w059', 'privilege', '/ˈprɪvəlɪdʒ/', 'n.', '特权；优惠'),
    const WordDef('ky_w060', 'transmit', '/trænzˈmɪt/', 'v.', '传输；传递', etymology: 'trans-(穿过) + mit(送) → 送过去 → 传输'),
  ]),
  ArticleDef(
    'ky_d5', 'International Relations Theory', 'International relations theory seeks to explain the behavior of states and non-state actors in the global system. Realism, the dominant paradigm, posits that states operate in an anarchic international environment where security concerns are paramount. The pursuit of power and national interest drives state behavior.\n\nLiberalism offers an alternative perspective, emphasizing the potential for cooperation through international institutions and economic interdependence. Democratic peace theory suggests that democracies rarely engage in armed conflict with one another. Constructivism challenges both paradigms by highlighting the role of ideas, norms, and identity in shaping international outcomes.\n\nThe contemporary proliferation of non-state actors, including multinational corporations and transnational advocacy networks, complicates traditional state-centric analyses.', 5, [
    const WordDef('ky_w061', 'sovereignty', '/ˈsɑːvrənti/', 'n.', '主权；自主权'),
    const WordDef('ky_w062', 'anarchic', '/əˈnɑːrkɪk/', 'adj.', '无政府的；混乱的'),
    const WordDef('ky_w063', 'paramount', '/ˈpærəmaʊnt/', 'adj.', '至上的；最重要的'),
    const WordDef('ky_w064', 'interdependence', '/ˌɪntərdɪˈpendəns/', 'n.', '互相依赖', etymology: 'inter-(互相) + de-(向下) + pend(挂) + ence → 互相挂在下面 → 互相依赖'),
    const WordDef('ky_w065', 'democracy', '/dɪˈmɑːkrəsi/', 'n.', '民主；民主制'),
    const WordDef('ky_w066', 'constructivism', '/kənˈstrʌktɪvɪzəm/', 'n.', '建构主义'),
    const WordDef('ky_w067', 'norm', '/nɔːrm/', 'n.', '规范；准则'),
    const WordDef('ky_w068', 'proliferation', '/prəˌlɪfəˈreɪʃn/', 'n.', '激增；扩散'),
    const WordDef('ky_w069', 'transnational', '/trænzˈnæʃənl/', 'adj.', '跨国的'),
    const WordDef('ky_w070', 'advocacy', '/ˈædvəkəsi/', 'n.', '倡导；辩护'),
    const WordDef('ky_w071', 'entity', '/ˈentəti/', 'n.', '实体；存在'),
    const WordDef('ky_w072', 'complicate', '/ˈkɑːmplɪkeɪt/', 'v.', '使复杂化', etymology: 'com-(一起) + plic(折叠) + ate → 折叠在一起 → 使复杂'),
    const WordDef('ky_w073', 'perspective', '/pərˈspektɪv/', 'n.', '视角；观点'),
    const WordDef('ky_w074', 'alternative', '/ɔːlˈtɜːrnətɪv/', 'adj./n.', '可替代的；替代方案'),
    const WordDef('ky_w075', 'cooperation', '/koʊˌɑːpəˈreɪʃn/', 'n.', '合作；协作'),
  ]),
  ArticleDef(
    'ky_d6', 'Cognitive Psychology and Decision-Making', 'Cognitive psychology investigates the mental processes underlying human cognition, including perception, memory, reasoning, and decision-making. Daniel Kahneman and Amos Tversky\'s groundbreaking work on heuristics and biases revealed systematic deviations from rational choice theory.\n\nKahneman\'s dual-process theory distinguishes between System 1, which operates automatically and intuitively, and System 2, which involves deliberate analytical reasoning. Many cognitive biases stem from overreliance on System 1 processing. The availability heuristic, for instance, leads individuals to overestimate the probability of events that are easily recalled.\n\nProspect theory, developed to describe decisions under uncertainty, demonstrates that individuals evaluate outcomes relative to reference points rather than in absolute terms. Loss aversion — the tendency to prefer avoiding losses over acquiring equivalent gains — has profound implications.', 6, [
    const WordDef('ky_w076', 'heuristic', '/hjʊˈrɪstɪk/', 'n./adj.', '启发式；探索的'),
    const WordDef('ky_w077', 'cognitive', '/ˈkɑːɡnətɪv/', 'adj.', '认知的'),
    const WordDef('ky_w078', 'deviation', '/ˌdiːviˈeɪʃn/', 'n.', '偏离；偏差'),
    const WordDef('ky_w079', 'intuitive', '/ɪnˈtuːɪtɪv/', 'adj.', '直觉的；直观的', etymology: 'in-(向内) + tuit(观察) + ive → 向内观察 → 直觉的'),
    const WordDef('ky_w080', 'analytical', '/ˌænəˈlɪtɪkl/', 'adj.', '分析的； analytical'),
    const WordDef('ky_w081', 'bias', '/ˈbaɪəs/', 'n.', '偏见；偏差'),
    const WordDef('ky_w082', 'overestimate', '/ˌoʊvərˈestɪmeɪt/', 'v.', '高估'),
    const WordDef('ky_w083', 'probability', '/ˌprɑːbəˈbɪləti/', 'n.', '概率；可能性'),
    const WordDef('ky_w084', 'prospect', '/ˈprɑːspekt/', 'n.', '前景；展望', etymology: 'pro-(向前) + spect(看) → 向前看 → 前景'),
    const WordDef('ky_w085', 'aversion', '/əˈvɜːrʒn/', 'n.', '厌恶；反感', collocation: 'loss aversion 损失厌恶'),
    const WordDef('ky_w086', 'equivalent', '/ɪˈkwɪvələnt/', 'adj.', '等价的；等同的', etymology: 'equi-(相等) + val(价值) + ent → 价值相等的'),
    const WordDef('ky_w087', 'profound', '/prəˈfaʊnd/', 'adj.', '深刻的；深远的'),
    const WordDef('ky_w088', 'stem', '/stem/', 'v.', '源于；阻止', collocation: 'stem from 源于'),
    const WordDef('ky_w089', 'deliberate', '/dɪˈlɪbərət/', 'adj.', '故意的；深思熟虑的'),
    const WordDef('ky_w090', 'demonstrate', '/ˈdemənstreɪt/', 'v.', '证明；演示', etymology: 'de-(完全地) + monstr(展示) + ate → 完全展示 → 证明'),
  ]),
  ArticleDef(
    'ky_d7', 'Linguistics and Language Acquisition', 'The study of language acquisition addresses fundamental questions about human cognition. Noam Chomsky\'s theory of universal grammar posits that humans possess an innate biological capacity for language. This nativist perspective challenges behaviorist accounts that attribute language learning solely to environmental stimuli.\n\nThe critical period hypothesis suggests that there is an optimal window for language acquisition, after which complete proficiency becomes increasingly difficult. Empirical studies of second language learners provide partial support for this claim, though the existence and duration of such a period remain debated.\n\nContemporary research examines the interaction between linguistic input and cognitive mechanisms. Statistical learning — the ability to detect patterns in sensory input — appears to play a significant role. The interplay of nature and nurture in language development continues to generate vigorous debate.', 7, [
    const WordDef('ky_w091', 'acquisition', '/ˌækwɪˈzɪʃn/', 'n.', '习得；获得', etymology: 'ac-(向) + quisit(追求) + ion → 追求得到 → 习得'),
    const WordDef('ky_w092', 'innate', '/ɪˈneɪt/', 'adj.', '天生的；先天的', etymology: 'in-(在内) + nate(出生) → 出生就有的 → 天生的'),
    const WordDef('ky_w093', 'nativist', '/ˈneɪtɪvɪst/', 'adj./n.', '先天论的；先天论者'),
    const WordDef('ky_w094', 'stimulus', '/ˈstɪmjələs/', 'n.', '刺激；刺激物'),
    const WordDef('ky_w095', 'optimal', '/ˈɑːptɪməl/', 'adj.', '最佳的；最优的'),
    const WordDef('ky_w096', 'proficiency', '/prəˈfɪʃnsi/', 'n.', '熟练；精通'),
    const WordDef('ky_w097', 'hypothesis', '/haɪˈpɑːθəsɪs/', 'n.', '假说；假设'),
    const WordDef('ky_w098', 'empirical', '/ɪmˈpɪrɪkl/', 'adj.', '经验主义的；实证的'),
    const WordDef('ky_w099', 'linguistic', '/lɪŋˈɡwɪstɪk/', 'adj.', '语言的；语言学的'),
    const WordDef('ky_w100', 'mechanism', '/ˈmekənɪzəm/', 'n.', '机制；机理'),
    const WordDef('ky_w101', 'sensory', '/ˈsensəri/', 'adj.', '感觉的；感官的', etymology: 'sens(感觉) + ory(的) → 感觉的'),
    const WordDef('ky_w102', 'interplay', '/ˈɪntərpleɪ/', 'n.', '相互作用； interplay'),
    const WordDef('ky_w103', 'vigorous', '/ˈvɪɡərəs/', 'adj.', '有力的；充满活力的', etymology: 'vig(活力) + orous(的) → 充满活力的'),
    const WordDef('ky_w104', 'debate', '/dɪˈbeɪt/', 'n./v.', '辩论；争论'),
    const WordDef('ky_w105', 'attribute', '/əˈtrɪbjuːt/', 'v.', '归因于；属性', collocation: 'attribute to 归因于'),
  ]),
  ArticleDef(
    'ky_d8', 'Environmental Ethics and Policy', 'Environmental ethics extends moral consideration beyond human beings to encompass non-human entities and ecological systems. Anthropocentrism, which places human interests at the center of moral concern, has been challenged by biocentric and ecocentric perspectives that recognize intrinsic value in all living organisms.\n\nThe tragedy of the commons illustrates how individually rational resource use can lead to collective environmental degradation. Garrett Hardin\'s influential essay argued that commonly held resources are inevitably overexploited. Subsequent scholarship has demonstrated that communities can successfully manage shared resources through appropriate institutional arrangements.\n\nClimate justice frames environmental issues in terms of equity and human rights. Developing nations, which have contributed least to cumulative emissions, often bear the greatest burden of climate impacts. This disparity raises profound questions about intergenerational obligation.', 8, [
    const WordDef('ky_w106', 'anthropocentrism', '/ˌænθrəpəˈsentrɪzəm/', 'n.', '人类中心主义'),
    const WordDef('ky_w107', 'biocentric', '/ˌbaɪoʊˈsentrɪk/', 'adj.', '生物中心主义的'),
    const WordDef('ky_w108', 'ecocentric', '/ˌiːkoʊˈsentrɪk/', 'adj.', '生态中心主义的'),
    const WordDef('ky_w109', 'organism', '/ˈɔːrɡənɪzəm/', 'n.', '生物体；有机体'),
    const WordDef('ky_w110', 'tragedy', '/ˈtrædʒədi/', 'n.', '悲剧；灾难', collocation: 'tragedy of the commons 公地悲剧'),
    const WordDef('ky_w111', 'degradation', '/ˌdeɡrəˈdeɪʃn/', 'n.', '退化； degradation'),
    const WordDef('ky_w112', 'inevitably', '/ɪnˈevɪtəbli/', 'adv.', '不可避免地', etymology: 'in-(不) + evit(避免) + ably → 不可避免地'),
    const WordDef('ky_w113', 'overexploit', '/ˌoʊvərɪkˈsplɔɪt/', 'v.', '过度开发'),
    const WordDef('ky_w114', 'cumulative', '/ˈkjuːmjəleɪtɪv/', 'adj.', '累积的；累计的'),
    const WordDef('ky_w115', 'emission', '/iˈmɪʃn/', 'n.', '排放；散发'),
    const WordDef('ky_w116', 'disparity', '/dɪˈspærəti/', 'n.', '差距；不等'),
    const WordDef('ky_w117', 'intergenerational', '/ˌɪntərdʒenəˈreɪʃənl/', 'adj.', '代际的'),
    const WordDef('ky_w118', 'obligation', '/ˌɑːblɪˈɡeɪʃn/', 'n.', '义务；责任', etymology: 'ob-(向) + lig(绑) + ation → 绑向某人 → 义务'),
    const WordDef('ky_w119', 'appropriate', '/əˈproʊpriət/', 'adj.', '适当的；合适的'),
    const WordDef('ky_w120', 'degradation', '/ˌdeɡrəˈdeɪʃn/', 'n.', '退化； degradation'),
  ]),
  ArticleDef(
    'ky_d9', 'Technological Innovation and Society', 'Technological determinism — the notion that technology drives social change — has been vigorously debated within science and technology studies. While technological innovations undoubtedly reshape social structures, the reciprocal influence of social forces on technological development is equally significant.\n\nSocial construction of technology (SCOT) emphasizes that technological artifacts are shaped by the values, interests, and negotiations of various social groups. The trajectory of innovation is not linear but contingent upon complex socio-technical interactions. Path dependency often constrains technological alternatives.\n\nThe digital divide persists as a critical concern, reflecting unequal access to information and communication technologies. This disparity correlates with existing socioeconomic inequalities, potentially exacerbating marginalization. Addressing these issues requires nuanced policy interventions.', 9, [
    const WordDef('ky_w121', 'determinism', '/dɪˈtɜːrmɪnɪzəm/', 'n.', '决定论；决定主义'),
    const WordDef('ky_w122', 'reciprocal', '/rɪˈsɪprəkl/', 'adj.', '相互的；互惠的'),
    const WordDef('ky_w123', 'artifact', '/ˈɑːrtɪfækt/', 'n.', '人工制品； artifact'),
    const WordDef('ky_w124', 'trajectory', '/trəˈdʒektəri/', 'n.', '轨迹；轨道'),
    const WordDef('ky_w125', 'contingent', '/kənˈtɪndʒənt/', 'adj.', '取决于； contingent', collocation: 'contingent upon 取决于'),
    const WordDef('ky_w126', 'socio-technical', '/ˌsoʊsioʊˈteknɪkl/', 'adj.', '社会技术的'),
    const WordDef('ky_w127', 'constrain', '/kənˈstreɪn/', 'v.', '限制；约束', etymology: 'con-(一起) + strain(拉紧) → 拉紧在一起 → 约束'),
    const WordDef('ky_w128', 'exacerbate', '/ɪɡˈzæsərbeɪt/', 'v.', '加剧；恶化'),
    const WordDef('ky_w129', 'marginalization', '/ˌmɑːrdʒɪnəlaɪˈzeɪʃn/', 'n.', '边缘化'),
    const WordDef('ky_w130', 'nuanced', '/ˈnuːɑːnst/', 'adj.', '细致入微的；有细微差别的'),
    const WordDef('ky_w131', 'intervention', '/ˌɪntərˈvenʃn/', 'n.', '干预；介入'),
    const WordDef('ky_w132', 'diffusion', '/dɪˈfjuːʒn/', 'n.', '扩散；传播', etymology: 'dis-(四散) + fus(流) + ion → 流散开 → 扩散'),
    const WordDef('ky_w133', 'innovation', '/ˌɪnəˈveɪʃn/', 'n.', '创新；革新'),
    const WordDef('ky_w134', 'inequality', '/ˌɪnɪˈkwɑːləti/', 'n.', '不平等；不均'),
    const WordDef('ky_w135', 'persist', '/pərˈsɪst/', 'v.', '坚持；持续', etymology: 'per-(贯穿) + sist(站立) → 始终站着 → 坚持'),
  ]),
  ArticleDef(
    'ky_d10', 'Historical Methodology', 'Historiography, the study of historical writing and methodology, has undergone substantial transformation over the past century. The Rankean tradition, which emphasized objective reconstruction of the past through rigorous source criticism, has been challenged by postmodernist approaches questioning the very possibility of objective historical knowledge.\n\nThe Annales School revolutionized historical practice by expanding its scope beyond political events to encompass social, economic, and cultural dimensions. Fernand Braudel\'s conception of multiple temporalities — the longue durée of geographical time, conjunctural cycles, and event-based history — provided a sophisticated analytical framework.\n\nMicrohistory, in contrast, focuses on intensive examination of particular individuals or events to illuminate broader historical processes. Carlo Ginzburg\'s pioneering work exemplifies how marginal figures can reveal hidden dimensions of the past.', 10, [
    const WordDef('ky_w136', 'historiography', '/hɪˌstɔːriˈɑːɡrəfi/', 'n.', '史学；编史'),
    const WordDef('ky_w137', 'objective', '/əbˈdʒektɪv/', 'adj.', '客观的；目标的', etymology: 'ob-(向) + ject(投) + ive → 投向前方的 → 目标'),
    const WordDef('ky_w138', 'postmodernist', '/ˌpoʊstˈmɑːdərnɪst/', 'adj./n.', '后现代主义的；后现代主义者'),
    const WordDef('ky_w139', 'temporality', '/ˌtempəˈræləti/', 'n.', '时间性； temporal'),
    const WordDef('ky_w140', 'geographical', '/ˌdʒiːəˈɡræfɪkl/', 'adj.', '地理的；地理学的'),
    const WordDef('ky_w141', 'conjunctural', '/kənˈdʒʌŋktʃərəl/', 'adj.', '周期的； conjunctural'),
    const WordDef('ky_w142', 'sophisticated', '/səˈfɪstɪkeɪtɪd/', 'adj.', '复杂的；精密的'),
    const WordDef('ky_w143', 'microhistory', '/ˈmaɪkroʊhɪstəri/', 'n.', '微观史学'),
    const WordDef('ky_w144', 'intensive', '/ɪnˈtensɪv/', 'adj.', '密集的；深入的', etymology: 'in-(向内) + tens(伸展) + ive → 向内伸展 → 密集的'),
    const WordDef('ky_w145', 'illuminate', '/ɪˈluːmɪneɪt/', 'v.', '阐明；照亮'),
    const WordDef('ky_w146', 'exemplify', '/ɪɡˈzemplɪfaɪ/', 'v.', '例证；举例说明'),
    const WordDef('ky_w147', 'reveal', '/rɪˈviːl/', 'v.', '揭示；揭露', etymology: 're-(反) + veal(面纱) → 揭开面纱 → 揭示'),
    const WordDef('ky_w148', 'dimension', '/daɪˈmenʃn/', 'n.', '维度；方面'),
    const WordDef('ky_w149', 'rigorous', '/ˈrɪɡərəs/', 'adj.', '严格的；严谨的'),
    const WordDef('ky_w150', 'reconstruction', '/ˌriːkənˈstrʌkʃn/', 'n.', '重建； reconstruction'),
  ]),
];

// ═══════════════════════════════════════════════════════════════
// CONTENT DATA — CS Module (5 articles, ~10 words each)
// ═══════════════════════════════════════════════════════════════

final csArticles = [
  ArticleDef(
    'cs_a1', 'Introduction to Programming', 'Programming is the process of designing and building executable computer programs. It involves writing code in programming languages that instruct computers to perform specific tasks. The fundamental concepts include variables, control structures, functions, and data types.\n\nObject-oriented programming organizes code around objects that contain both data and methods. This paradigm emphasizes encapsulation, inheritance, and polymorphism. These principles enable developers to create modular and reusable code.\n\nDebugging is an essential skill for programmers. Identifying and resolving errors in code requires systematic testing and logical reasoning. Version control systems help manage changes to code over time.', 1, [
    const WordDef('cs_w001', 'executable', '/ˈeksɪkjuːtəbl/', 'adj.', '可执行的'),
    const WordDef('cs_w002', 'variable', '/ˈveriəbl/', 'n.', '变量'),
    const WordDef('cs_w003', 'encapsulation', '/ɪnˌkæpsjuˈleɪʃn/', 'n.', '封装'),
    const WordDef('cs_w004', 'inheritance', '/ɪnˈherɪtəns/', 'n.', '继承'),
    const WordDef('cs_w005', 'polymorphism', '/ˌpɑːliˈmɔːrfɪzəm/', 'n.', '多态性'),
    const WordDef('cs_w006', 'modular', '/ˈmɑːdʒələr/', 'adj.', '模块化的'),
    const WordDef('cs_w007', 'debug', '/diːˈbʌɡ/', 'v.', '调试'),
    const WordDef('cs_w008', 'systematic', '/ˌsɪstəˈmætɪk/', 'adj.', '系统的；有条理的'),
    const WordDef('cs_w009', 'paradigm', '/ˈpærədaɪm/', 'n.', '范式；范例'),
    const WordDef('cs_w010', 'reusable', '/riːˈjuːzəbl/', 'adj.', '可重用的'),
  ]),
  ArticleDef(
    'cs_a2', 'Data Structures and Algorithms', 'Data structures organize and store data efficiently. Common structures include arrays, linked lists, stacks, queues, trees, and hash tables. Each structure offers different trade-offs between access speed, insertion cost, and memory usage.\n\nAlgorithms are step-by-step procedures for solving computational problems. Sorting algorithms like quicksort and mergesort demonstrate different performance characteristics. Algorithm analysis uses big-O notation to classify time and space complexity.\n\nSelecting the appropriate data structure and algorithm for a given problem is crucial for efficient software. Understanding these fundamentals enables developers to write optimized code that scales well with growing data volumes.', 2, [
    const WordDef('cs_w011', 'efficient', '/ɪˈfɪʃnt/', 'adj.', '高效的'),
    const WordDef('cs_w012', 'queue', '/kjuː/', 'n.', '队列'),
    const WordDef('cs_w013', 'algorithm', '/ˈælɡərɪðəm/', 'n.', '算法'),
    const WordDef('cs_w014', 'complexity', '/kəmˈpleksəti/', 'n.', '复杂度'),
    const WordDef('cs_w015', 'optimize', '/ˈɑːptɪmaɪz/', 'v.', '优化'),
    const WordDef('cs_w016', 'scales', '/skeɪlz/', 'v.', '扩展；伸缩'),
    const WordDef('cs_w017', 'trade-off', '/ˈtreɪd ɔːf/', 'n.', '权衡；折中'),
    const WordDef('cs_w018', 'classify', '/ˈklæsɪfaɪ/', 'v.', '分类'),
    const WordDef('cs_w019', 'insertion', '/ɪnˈsɜːrʃn/', 'n.', '插入'),
    const WordDef('cs_w020', 'procedure', '/prəˈsiːdʒər/', 'n.', '程序；过程'),
  ]),
  ArticleDef(
    'cs_a3', 'Computer Networks', 'Computer networks enable communication between devices across the globe. The OSI model provides a conceptual framework with seven layers that standardize network protocols. Each layer handles specific aspects of data transmission.\n\nTCP/IP is the fundamental protocol suite of the internet. TCP ensures reliable data delivery, while IP handles addressing and routing. Protocols like HTTP, FTP, and DNS operate at the application layer.\n\nNetwork security is a growing concern. Encryption protocols protect data confidentiality and integrity. Firewalls and intrusion detection systems defend against unauthorized access and malicious attacks.', 3, [
    const WordDef('cs_w021', 'protocol', '/ˈproʊtəkɔːl/', 'n.', '协议'),
    const WordDef('cs_w022', 'transmission', '/trænzˈmɪʃn/', 'n.', '传输；传送', etymology: 'trans-(穿过) + miss(送) + ion → 送过去 → 传输'),
    const WordDef('cs_w023', 'encryption', '/ɪnˈkrɪpʃn/', 'n.', '加密'),
    const WordDef('cs_w024', 'confidentiality', '/ˌkɑːnfɪˌdenʃiˈæləti/', 'n.', '机密性；保密性'),
    const WordDef('cs_w025', 'integrity', '/ɪnˈteɡrəti/', 'n.', '完整性；正直', etymology: 'in-(不) + tegr(碰触) + ity → 不被碰触 → 完整'),
    const WordDef('cs_w026', 'firewall', '/ˈfaɪərwɔːl/', 'n.', '防火墙'),
    const WordDef('cs_w027', 'authorize', '/ˈɔːθəraɪz/', 'v.', '授权；批准'),
    const WordDef('cs_w028', 'malicious', '/məˈlɪʃəs/', 'adj.', '恶意的； malicious'),
    const WordDef('cs_w029', 'reliable', '/rɪˈlaɪəbl/', 'adj.', '可靠的；可信赖的'),
    const WordDef('cs_w030', 'routing', '/ˈruːtɪŋ/', 'n.', '路由'),
  ]),
  ArticleDef(
    'cs_a4', 'Database Systems', 'Database systems provide structured storage and efficient retrieval of data. Relational databases organize data into tables with rows and columns. SQL is the standard language for querying and manipulating relational databases.\n\nNormalization reduces data redundancy by decomposing tables into smaller, related tables. This process minimizes anomalies during data modification. Indexes accelerate query performance at the cost of additional storage.\n\nNoSQL databases emerged to handle unstructured and semi-structured data at scale. Document stores, key-value stores, and graph databases offer alternatives to the relational model. The choice of database depends on the specific requirements of the application.', 4, [
    const WordDef('cs_w031', 'retrieval', '/rɪˈtriːvl/', 'n.', '检索；取回'),
    const WordDef('cs_w032', 'relational', '/rɪˈleɪʃənl/', 'adj.', '关系的； relational'),
    const WordDef('cs_w033', 'query', '/ˈkwɪri/', 'v./n.', '查询；质问'),
    const WordDef('cs_w034', 'normalization', '/ˌnɔːrməlaɪˈzeɪʃn/', 'n.', '规范化'),
    const WordDef('cs_w035', 'redundancy', '/rɪˈdʌndənsi/', 'n.', '冗余'),
    const WordDef('cs_w036', 'decompose', '/ˌdiːkəmˈpoʊz/', 'v.', '分解', etymology: 'de-(向下) + compose(组成) → 向下组成 → 分解'),
    const WordDef('cs_w037', 'anomaly', '/əˈnɑːməli/', 'n.', '异常；反常'),
    const WordDef('cs_w038', 'index', '/ˈɪndeks/', 'n./v.', '索引；指标'),
    const WordDef('cs_w039', 'unstructured', '/ʌnˈstrʌktʃərd/', 'adj.', '非结构化的'),
    const WordDef('cs_w040', 'requirement', '/rɪˈkwaɪərmənt/', 'n.', '需求；要求'),
  ]),
  ArticleDef(
    'cs_a5', 'Software Engineering', 'Software engineering applies systematic principles to the design, development, and maintenance of software systems. The software development lifecycle encompasses requirements analysis, design, implementation, testing, and deployment.\n\nAgile methodologies emphasize iterative development and customer collaboration. Scrum frameworks organize work into sprints with regular retrospectives. Continuous integration and deployment automate the build and release process.\n\nTesting is integral to quality assurance. Unit tests verify individual components, while integration tests validate interactions between modules. Code reviews and static analysis tools identify potential defects early in development.', 5, [
    const WordDef('cs_w041', 'lifecycle', '/ˈlaɪfsaɪkl/', 'n.', '生命周期'),
    const WordDef('cs_w042', 'deployment', '/dɪˈplɔɪmənt/', 'n.', '部署'),
    const WordDef('cs_w043', 'agile', '/ˈædʒl/', 'adj.', '敏捷的；灵活的'),
    const WordDef('cs_w044', 'methodology', '/ˌmeθəˈdɑːlədʒi/', 'n.', '方法论；方法学'),
    const WordDef('cs_w045', 'iterative', '/ˈɪtərətɪv/', 'adj.', '迭代的；反复的'),
    const WordDef('cs_w046', 'sprint', '/sprɪnt/', 'n.', '冲刺；短期迭代'),
    const WordDef('cs_w047', 'retrospective', '/ˌretrəˈspektɪv/', 'n./adj.', '回顾；回顾的'),
    const WordDef('cs_w048', 'integral', '/ˈɪntɪɡrəl/', 'adj.', '必要的；完整的', etymology: 'in-(不) + tegr(碰触) + al → 未被碰触 → 完整的'),
    const WordDef('cs_w049', 'validate', '/ˈvælɪdeɪt/', 'v.', '验证；确认'),
    const WordDef('cs_w050', 'defect', '/ˈdiːfekt/', 'n.', '缺陷；瑕疵', etymology: 'de-(向下) + fect(做) → 做坏了 → 缺陷'),
  ]),
];

// ═══════════════════════════════════════════════════════════════
// CONTENT DATA — Law Module (5 articles, ~10 words each)
// ═══════════════════════════════════════════════════════════════

final lawArticles = [
  ArticleDef(
    'law_a1', 'Introduction to Legal Systems', 'Legal systems establish the framework for maintaining social order and resolving disputes. Common law systems, derived from English tradition, rely on judicial precedents. Civil law systems, based on Roman law, emphasize codified statutes.\n\nThe judiciary interprets and applies the law through courts. The principle of judicial independence ensures that judges make decisions free from external pressure. The rule of law requires that all individuals and institutions are subject to and accountable under the law.\n\nLegal reasoning involves applying general principles to specific cases through deductive and analogical reasoning. Precedent creates binding authority for future similar cases.', 1, [
    const WordDef('law_w001', 'judicial', '/dʒuˈdɪʃl/', 'adj.', '司法的；审判的'),
    const WordDef('law_w002', 'precedent', '/ˈpresɪdənt/', 'n.', '先例；判例', etymology: 'pre-(前) + ced(走) + ent → 走在前面 → 先例'),
    const WordDef('law_w003', 'codify', '/ˈkɑːdɪfaɪ/', 'v.', '编纂；法典化'),
    const WordDef('law_w004', 'statute', '/ˈstætʃuːt/', 'n.', '法令；成文法'),
    const WordDef('law_w005', 'judiciary', '/dʒuˈdɪʃieri/', 'n.', '司法系统；法官'),
    const WordDef('law_w006', 'sovereign', '/ˈsɑːvrɪn/', 'adj./n.', '主权的；君主'),
    const WordDef('law_w007', 'accountable', '/əˈkaʊntəbl/', 'adj.', '有责任的； accountable'),
    const WordDef('law_w008', 'deductive', '/dɪˈdʌktɪv/', 'adj.', '演绎的；推论的'),
    const WordDef('law_w009', 'binding', '/ˈbaɪndɪŋ/', 'adj.', '有约束力的'),
    const WordDef('law_w010', 'authority', '/əˈθɔːrəti/', 'n.', '权威；权力', etymology: 'author(作者) + ity → 创作者 → 权威'),
  ]),
  ArticleDef(
    'law_a2', 'Contract Law', 'Contract law governs legally binding agreements between parties. A valid contract requires offer, acceptance, consideration, and mutual assent. Consideration refers to something of value exchanged between the parties.\n\nBreach of contract occurs when a party fails to fulfill their obligations. Remedies for breach include damages, specific performance, and rescission. Damages aim to place the injured party in the position they would have been in had the contract been performed.\n\nCertain contracts must be in writing under the statute of frauds. Unconscionable contracts or those involving illegality may be void or voidable. The interpretation of ambiguous terms follows established canons of construction.', 2, [
    const WordDef('law_w011', 'contract', '/ˈkɑːntrækt/', 'n.', '合同；契约'),
    const WordDef('law_w012', 'consideration', '/kənˌsɪdəˈreɪʃn/', 'n.', '对价；考虑'),
    const WordDef('law_w013', 'breach', '/briːtʃ/', 'n./v.', '违约； breach'),
    const WordDef('law_w014', 'remedy', '/ˈremədi/', 'n.', '救济；补救措施', etymology: 're-(再) + med(治愈) + y → 再次治愈 → 补救'),
    const WordDef('law_w015', 'rescission', '/rɪˈsɪʒn/', 'n.', '解除；撤销'),
    const WordDef('law_w016', 'damages', '/ˈdæmɪdʒɪz/', 'n.', '损害赔偿金'),
    const WordDef('law_w017', 'fraud', '/frɔːd/', 'n.', '欺诈；欺骗'),
    const WordDef('law_w018', 'unconscionable', '/ʌnˈkɑːnʃənəbl/', 'adj.', '显失公平的'),
    const WordDef('law_w019', 'void', '/vɔɪd/', 'adj.', '无效的；空的'),
    const WordDef('law_w020', 'ambiguous', '/æmˈbɪɡjuəs/', 'adj.', '模糊的；含糊的'),
  ]),
  ArticleDef(
    'law_a3', 'Criminal Law', 'Criminal law defines offenses against the state and prescribes punishment. Crimes require both actus reus and mens rea. Actus reus is the physical act, while mens rea is the mental state or intent.\n\nFelonies are serious crimes carrying severe penalties, while misdemeanors are less severe. Defenses to criminal liability include self-defense, necessity, and insanity. The prosecution must prove guilt beyond a reasonable doubt.\n\nSentencing serves multiple purposes: retribution, deterrence, incapacitation, and rehabilitation. Contemporary criminal justice reform efforts focus on reducing mass incarceration and addressing systemic bias in the criminal justice system.', 3, [
    const WordDef('law_w021', 'offense', '/əˈfens/', 'n.', '犯罪；冒犯'),
    const WordDef('law_w022', 'prescribe', '/prɪˈskraɪb/', 'v.', '规定；开处方', etymology: 'pre-(前) + scribe(写) → 提前写好 → 规定'),
    const WordDef('law_w023', 'felony', '/ˈfeləni/', 'n.', '重罪'),
    const WordDef('law_w024', 'misdemeanor', '/ˌmɪsdɪˈmiːnər/', 'n.', '轻罪'),
    const WordDef('law_w025', 'liability', '/ˌlaɪəˈbɪləti/', 'n.', '责任； liability'),
    const WordDef('law_w026', 'prosecution', '/ˌprɑːsɪˈkjuːʃn/', 'n.', '起诉；检方'),
    const WordDef('law_w027', 'retribution', '/ˌretrɪˈbjuːʃn/', 'n.', '报应；惩罚'),
    const WordDef('law_w028', 'deterrence', '/dɪˈtɜːrəns/', 'n.', '威慑； deterrence'),
    const WordDef('law_w029', 'incapacitation', '/ˌɪnkəpæsɪˈteɪʃn/', 'n.', ' incapacitation'),
    const WordDef('law_w030', 'rehabilitation', '/ˌriːəˌbɪlɪˈteɪʃn/', 'n.', '改造； rehabilitation'),
  ]),
  ArticleDef(
    'law_a4', 'Constitutional Law', 'Constitutional law establishes the fundamental principles governing a state. Constitutions allocate power among branches of government and define the relationship between the state and individuals. Judicial review enables courts to invalidate unconstitutional legislation.\n\nFundamental rights protected by constitutions typically include freedom of speech, religion, assembly, and due process. Equal protection guarantees that laws apply equally to all persons. Constitutional interpretation evolves through changing societal values and judicial philosophies.\n\nFederal systems divide power between national and regional governments. The supremacy clause establishes federal law as the supreme law of the land. Separation of powers prevents any single branch from dominating governance.', 4, [
    const WordDef('law_w031', 'constitutional', '/ˌkɑːnstɪˈtuːʃənl/', 'adj.', '宪法的；宪政的'),
    const WordDef('law_w032', 'allocate', '/ˈæləkeɪt/', 'v.', '分配；划拨'),
    const WordDef('law_w033', 'invalidate', '/ɪnˈvælɪdeɪt/', 'v.', '使无效； invalidate'),
    const WordDef('law_w034', 'legislative', '/ˈledʒɪsleɪtɪv/', 'adj.', '立法的'),
    const WordDef('law_w035', 'supremacy', '/suːˈpreməsi/', 'n.', '至上； supremacy'),
    const WordDef('law_w036', 'federal', '/ˈfedərəl/', 'adj.', '联邦的'),
    const WordDef('law_w037', 'due process', '/duː ˈprɑːses/', 'n.', '正当程序'),
    const WordDef('law_w038', 'assembly', '/əˈsembli/', 'n.', '集会；组装'),
    const WordDef('law_w039', 'philosophy', '/fəˈlɑːsəfi/', 'n.', '哲学；理念'),
    const WordDef('law_w040', 'governance', '/ˈɡʌvərnəns/', 'n.', '治理； governance'),
  ]),
  ArticleDef(
    'law_a5', 'International Law', 'International law governs relations between sovereign states and international organizations. Treaties and customary international law constitute primary sources. Unlike domestic law, international law lacks a centralized enforcement mechanism.\n\nThe International Court of Justice adjudicates disputes between states. International humanitarian law, including the Geneva Conventions, regulates conduct during armed conflict. Human rights law establishes obligations of states toward individuals.\n\nState sovereignty remains a foundational principle, but its absolute character has been qualified by developments in human rights and international criminal law. The Rome Statute established the International Criminal Court to prosecute genocide, war crimes, and crimes against humanity.', 5, [
    const WordDef('law_w041', 'treaty', '/ˈtriːti/', 'n.', '条约；协议'),
    const WordDef('law_w042', 'customary', '/ˈkʌstəmeri/', 'adj.', '习惯的； customary'),
    const WordDef('law_w043', 'adjudicate', '/əˈdʒuːdɪkeɪt/', 'v.', '裁决； adjudicate'),
    const WordDef('law_w044', 'humanitarian', '/hjuːˌmænɪˈteriən/', 'adj.', '人道主义的'),
    const WordDef('law_w045', 'sovereignty', '/ˈsɑːvrənti/', 'n.', '主权'),
    const WordDef('law_w046', 'genocide', '/ˈdʒenəsaɪd/', 'n.', '种族灭绝'),
    const WordDef('law_w047', 'prosecute', '/ˈprɑːsɪkjuːt/', 'v.', '起诉； prosecution'),
    const WordDef('law_w048', 'foundational', '/faʊnˈdeɪʃənl/', 'adj.', '基础的； foundational'),
    const WordDef('law_w049', 'obligation', '/ˌɑːblɪˈɡeɪʃn/', 'n.', '义务；责任'),
    const WordDef('law_w050', 'armed conflict', '/ɑːrmd ˈkɑːnflɪkt/', 'n.', '武装冲突'),
  ]),
];

// ═══════════════════════════════════════════════════════════════
// CONTENT DATA — Biology Module (5 articles, ~10 words each)
// ═══════════════════════════════════════════════════════════════

final bioArticles = [
  ArticleDef(
    'bio_a1', 'Cell Biology', 'Cells are the fundamental units of life. All living organisms are composed of cells, which carry out essential functions such as metabolism, growth, and reproduction. Prokaryotic cells lack a nucleus, while eukaryotic cells contain membrane-bound organelles.\n\nThe cell membrane regulates the passage of substances into and out of the cell. Mitochondria generate energy through cellular respiration. The nucleus contains genetic material that directs cellular activities.\n\nCell division enables growth and repair. Mitosis produces identical daughter cells, while meiosis generates gametes with half the genetic material. Understanding these processes is fundamental to biology and medicine.', 1, [
    const WordDef('bio_w001', 'organism', '/ˈɔːrɡənɪzəm/', 'n.', '生物体；有机体'),
    const WordDef('bio_w002', 'metabolism', '/məˈtæbəlɪzəm/', 'n.', '新陈代谢'),
    const WordDef('bio_w003', 'prokaryotic', '/proʊˌkæriˈɑːtɪk/', 'adj.', '原核的'),
    const WordDef('bio_w004', 'eukaryotic', '/juːˌkæriˈɑːtɪk/', 'adj.', '真核的'),
    const WordDef('bio_w005', 'organelle', '/ˌɔːrɡəˈnel/', 'n.', '细胞器'),
    const WordDef('bio_w006', 'mitochondria', '/ˌmaɪtəˈkɑːndriə/', 'n.', '线粒体'),
    const WordDef('bio_w007', 'respiration', '/ˌrespəˈreɪʃn/', 'n.', '呼吸； respiration'),
    const WordDef('bio_w008', 'mitosis', '/maɪˈtoʊsɪs/', 'n.', '有丝分裂'),
    const WordDef('bio_w009', 'meiosis', '/maɪˈoʊsɪs/', 'n.', '减数分裂'),
    const WordDef('bio_w010', 'gamete', '/ˈɡæmiːt/', 'n.', '配子'),
  ]),
  ArticleDef(
    'bio_a2', 'Genetics and Heredity', 'Genetics is the study of genes, genetic variation, and heredity in living organisms. DNA carries the genetic instructions for development, functioning, and reproduction. The double helix structure enables DNA replication and information storage.\n\nGenes are segments of DNA that code for proteins. The central dogma of molecular biology describes the flow of genetic information from DNA to RNA to protein. Mutations introduce genetic variation that drives evolution.\n\nMendelian inheritance describes how traits are transmitted through generations. Dominant and recessive alleles determine phenotypic expression. Advances in genetic engineering have enabled gene editing and therapeutic applications.', 2, [
    const WordDef('bio_w011', 'heredity', '/həˈredəti/', 'n.', '遗传； heredity'),
    const WordDef('bio_w012', 'helix', '/ˈhiːlɪks/', 'n.', '螺旋；螺旋结构'),
    const WordDef('bio_w013', 'replication', '/ˌreplɪˈkeɪʃn/', 'n.', '复制； replication'),
    const WordDef('bio_w014', 'dogma', '/ˈdɔːɡmə/', 'n.', '教条； dogma'),
    const WordDef('bio_w015', 'mutation', '/mjuːˈteɪʃn/', 'n.', '突变'),
    const WordDef('bio_w016', 'allele', '/əˈliːl/', 'n.', '等位基因'),
    const WordDef('bio_w017', 'phenotype', '/ˈfiːnətaɪp/', 'n.', '表型'),
    const WordDef('bio_w018', 'dominant', '/ˈdɑːmɪnənt/', 'adj.', '显性的； dominant'),
    const WordDef('bio_w019', 'recessive', '/rɪˈsesɪv/', 'adj.', '隐性的'),
    const WordDef('bio_w020', 'genetic', '/dʒəˈnetɪk/', 'adj.', '基因的；遗传的'),
  ]),
  ArticleDef(
    'bio_a3', 'Ecology and Environment', 'Ecology studies the interactions between organisms and their environment. Ecosystems comprise communities of living organisms interacting with non-living components. Energy flows through ecosystems via food chains and food webs.\n\nBiodiversity refers to the variety of life forms within an ecosystem. High biodiversity enhances ecosystem resilience and productivity. Habitat destruction, pollution, and climate change threaten global biodiversity.\n\nEcological succession describes how ecosystem structure changes over time. Keystone species have disproportionate effects on their environment. Conservation biology applies ecological principles to protect species and ecosystems.', 3, [
    const WordDef('bio_w021', 'ecology', '/iˈkɑːlədʒi/', 'n.', '生态学', etymology: 'eco-(家) + logy(学) → 研究家园的学科 → 生态学'),
    const WordDef('bio_w022', 'ecosystem', '/ˈiːkoʊsɪstəm/', 'n.', '生态系统'),
    const WordDef('bio_w023', 'biodiversity', '/ˌbaɪoʊdaɪˈvɜːrsəti/', 'n.', '生物多样性'),
    const WordDef('bio_w024', 'resilience', '/rɪˈzɪliəns/', 'n.', '弹性；恢复力'),
    const WordDef('bio_w025', 'habitat', '/ˈhæbɪtæt/', 'n.', '栖息地'),
    const WordDef('bio_w026', 'succession', '/səkˈseʃn/', 'n.', '演替； succession'),
    const WordDef('bio_w027', 'keystone', '/ˈkiːstoʊn/', 'n.', '基石；关键'),
    const WordDef('bio_w028', 'disproportionate', '/ˌdɪsprəˈpɔːrʃənət/', 'adj.', '不成比例的'),
    const WordDef('bio_w029', 'conservation', '/ˌkɑːnsərˈveɪʃn/', 'n.', '保护； conservation'),
    const WordDef('bio_w030', 'productivity', '/ˌproʊdʌkˈtɪvəti/', 'n.', '生产力；生产率'),
  ]),
  ArticleDef(
    'bio_a4', 'Human Physiology', 'Human physiology examines how the body\'s systems function. The circulatory system transports oxygen and nutrients throughout the body. The respiratory system facilitates gas exchange, supplying oxygen and removing carbon dioxide.\n\nThe nervous system coordinates voluntary and involuntary actions through electrical signals. The brain processes sensory information and controls behavior. The endocrine system regulates bodily functions through hormone secretion.\n\nThe immune system defends against pathogens through complex cellular and molecular mechanisms. Understanding normal physiological processes is essential for diagnosing and treating disease.', 4, [
    const WordDef('bio_w031', 'physiology', '/ˌfɪziˈɑːlədʒi/', 'n.', '生理学'),
    const WordDef('bio_w032', 'circulatory', '/ˈsɜːrkjələtɔːri/', 'adj.', '循环的'),
    const WordDef('bio_w033', 'respiratory', '/ˈrespərətɔːri/', 'adj.', '呼吸的'),
    const WordDef('bio_w034', 'coordinate', '/koʊˈɔːrdɪneɪt/', 'v.', '协调；统筹'),
    const WordDef('bio_w035', 'endocrine', '/ˈendəkrɪn/', 'adj.', '内分泌的'),
    const WordDef('bio_w036', 'hormone', '/ˈhɔːrmoʊn/', 'n.', '激素'),
    const WordDef('bio_w037', 'secretion', '/sɪˈkriːʃn/', 'n.', '分泌'),
    const WordDef('bio_w038', 'pathogen', '/ˈpæθədʒən/', 'n.', '病原体', etymology: 'path(病) + gen(产生) → 产生疾病的 → 病原体'),
    const WordDef('bio_w039', 'immune', '/ɪˈmjuːn/', 'adj.', '免疫的'),
    const WordDef('bio_w040', 'molecular', '/məˈlekjələr/', 'adj.', '分子的'),
  ]),
  ArticleDef(
    'bio_a5', 'Evolution and Natural Selection', 'Evolution is the process of change in all forms of life over generations. Darwin\'s theory of natural selection proposes that organisms with advantageous traits are more likely to survive and reproduce. This mechanism drives adaptation to changing environments.\n\nFossil records provide evidence of evolutionary change over millions of years. Comparative anatomy reveals homologous structures shared among different species. Molecular phylogenetics uses DNA sequences to reconstruct evolutionary relationships.\n\nSpeciation occurs when populations diverge to form distinct species. Reproductive isolation prevents gene flow between diverging populations. Understanding evolution is fundamental to modern biology and has practical applications in medicine and agriculture.', 5, [
    const WordDef('bio_w041', 'evolution', '/ˌiːvəˈluːʃn/', 'n.', '进化； evolution', etymology: 'e-(出) + volut(转) + ion → 转出来 → 进化'),
    const WordDef('bio_w042', 'selection', '/sɪˈlekʃn/', 'n.', '选择； selection'),
    const WordDef('bio_w043', 'adaptation', '/ˌædæpˈteɪʃn/', 'n.', '适应； adaptation'),
    const WordDef('bio_w044', 'fossil', '/ˈfɑːsl/', 'n.', '化石'),
    const WordDef('bio_w045', 'anatomy', '/əˈnætəmi/', 'n.', '解剖学'),
    const WordDef('bio_w046', 'homologous', '/həˈmɑːləɡəs/', 'adj.', '同源的'),
    const WordDef('bio_w047', 'phylogenetics', '/ˌfaɪloʊdʒəˈnetɪks/', 'n.', '系统发生学'),
    const WordDef('bio_w048', 'speciation', '/ˌspiːʃiˈeɪʃn/', 'n.', '物种形成'),
    const WordDef('bio_w049', 'diverge', '/daɪˈvɜːrdʒ/', 'v.', '分化； diverge', etymology: 'di-(分开) + verge(转) → 转开 → 分化'),
    const WordDef('bio_w050', 'isolation', '/ˌaɪsəˈleɪʃn/', 'n.', '隔离；孤立'),
  ]),
];

// ═══════════════════════════════════════════════════════════════
// MODULES DATA
// ═══════════════════════════════════════════════════════════════

final extensionModules = [
  const ModuleDef('cs', '计算机专业英语', '编程、算法、网络、数据库等计算机核心术语', '💻'),
  const ModuleDef('law', '法学专业英语', '法律术语、合同、案例阅读', '⚖️'),
  const ModuleDef('bio', '生物专业英语', '细胞生物、遗传学、生态学专业词汇', '🧬'),
];

// ═══════════════════════════════════════════════════════════════
// DB GENERATION
// ═══════════════════════════════════════════════════════════════

String dbPath(String name) {
  final dir = '${Directory.current.path}${Platform.pathSeparator}assets${Platform.pathSeparator}database';
  return '$dir${Platform.pathSeparator}$name';
}

void createTables(Database db) {
  db.execute('''
    CREATE TABLE IF NOT EXISTS user_profile_table (
      id TEXT NOT NULL PRIMARY KEY,
      current_stage TEXT NOT NULL,
      unlocked_stages TEXT NOT NULL,
      completed_stages TEXT NOT NULL,
      created_at INTEGER NOT NULL,
      updated_at INTEGER NOT NULL
    )
  ''');
  db.execute('''
    CREATE TABLE IF NOT EXISTS extension_module_table (
      id TEXT NOT NULL PRIMARY KEY,
      name TEXT NOT NULL,
      description TEXT NOT NULL,
      icon TEXT NOT NULL,
      word_count INTEGER NOT NULL,
      article_count INTEGER NOT NULL
    )
  ''');
  db.execute('''
    CREATE TABLE IF NOT EXISTS user_extension_module_table (
      module_id TEXT NOT NULL PRIMARY KEY,
      enabled INTEGER NOT NULL,
      unlocked_at INTEGER NOT NULL
    )
  ''');
  db.execute('''
    CREATE TABLE IF NOT EXISTS article_table (
      id TEXT NOT NULL PRIMARY KEY,
      title TEXT NOT NULL,
      scope_type TEXT NOT NULL,
      scope_id TEXT NOT NULL,
      content TEXT NOT NULL,
      estimated_words INTEGER NOT NULL,
      day_number INTEGER NOT NULL,
      created_at INTEGER NOT NULL
    )
  ''');
  db.execute('''
    CREATE TABLE IF NOT EXISTS word_table (
      id TEXT NOT NULL PRIMARY KEY,
      word TEXT NOT NULL,
      phonetic TEXT NOT NULL,
      pos TEXT NOT NULL,
      definition TEXT NOT NULL,
      etymology TEXT,
      collocation TEXT,
      scope_type TEXT NOT NULL,
      scope_id TEXT NOT NULL
    )
  ''');
  db.execute('''
    CREATE TABLE IF NOT EXISTS article_word_table (
      article_id TEXT NOT NULL,
      word_id TEXT NOT NULL,
      order_in_article INTEGER NOT NULL,
      sentence_context TEXT NOT NULL,
      PRIMARY KEY (article_id, word_id)
    )
  ''');
  db.execute('''
    CREATE TABLE IF NOT EXISTS user_word_table (
      word_id TEXT NOT NULL,
      scope_type TEXT NOT NULL,
      scope_id TEXT NOT NULL,
      status TEXT NOT NULL,
      next_review_at INTEGER NOT NULL,
      review_count INTEGER NOT NULL,
      ease_factor REAL NOT NULL,
      interval INTEGER NOT NULL,
      last_reviewed_at INTEGER,
      source_article_id TEXT,
      created_at INTEGER NOT NULL,
      PRIMARY KEY (word_id, scope_type, scope_id)
    )
  ''');
  db.execute('PRAGMA user_version = 1');
}

// Find the sentence containing a word in the article content
String findSentence(String content, String word) {
  final sentences = content.split(RegExp(r'(?<=[.!?])\s+'));
  for (final s in sentences) {
    if (s.toLowerCase().contains(word.toLowerCase())) {
      final trimmed = s.trim();
      if (trimmed.length > 80) {
        // Truncate long sentences
        final idx = trimmed.toLowerCase().indexOf(word.toLowerCase());
        final start = idx > 30 ? idx - 30 : 0;
        final end = idx + word.length + 30 < trimmed.length ? idx + word.length + 30 : trimmed.length;
        var excerpt = trimmed.substring(start, end);
        if (start > 0) excerpt = '...$excerpt';
        if (end < trimmed.length) excerpt = '$excerpt...';
        return excerpt;
      }
      return trimmed;
    }
  }
  return '';
}

int toEpoch(DateTime dt) => dt.millisecondsSinceEpoch;

void insertArticle(Database db, ArticleDef article, String scopeType, String scopeId) {
  db.execute(
    'INSERT INTO article_table (id, title, scope_type, scope_id, content, estimated_words, day_number, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
    [article.id, article.title, scopeType, scopeId, article.content, article.content.split(RegExp(r'\s+')).length, article.dayNumber, toEpoch(DateTime(2026, 1, article.dayNumber))],
  );

  for (int i = 0; i < article.words.length; i++) {
    final w = article.words[i];
    db.execute(
      'INSERT OR IGNORE INTO word_table (id, word, phonetic, pos, definition, etymology, collocation, scope_type, scope_id) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)',
      [w.id, w.word, w.phonetic, w.pos, w.definition, w.etymology, w.collocation, scopeType, scopeId],
    );

    final context = findSentence(article.content, w.word);
    db.execute(
      'INSERT INTO article_word_table (article_id, word_id, order_in_article, sentence_context) VALUES (?, ?, ?, ?)',
      [article.id, w.id, i + 1, context],
    );
  }
}

void generateDb() {
  final path = dbPath('vocab_reader.db');
  if (File(path).existsSync()) {
    print('Deleting existing database...');
    File(path).deleteSync();
  }

  final db = sqlite3.open(path);
  createTables(db);

  // Insert default user profile (all stages visible and unlocked)
  final now = toEpoch(DateTime(2026, 1, 1));
  db.execute(
    'INSERT OR IGNORE INTO user_profile_table (id, current_stage, unlocked_stages, completed_stages, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?)',
    ['default', 'CET4', 'CET4,CET6,KAOYAN', '', now, now],
  );

  // Insert extension modules & default disabled rows
  for (final m in extensionModules) {
    db.execute(
      'INSERT INTO extension_module_table (id, name, description, icon, word_count, article_count) VALUES (?, ?, ?, ?, ?, ?)',
      [m.id, m.name, m.description, m.icon, 0, 0],
    );
    db.execute(
      'INSERT OR IGNORE INTO user_extension_module_table (module_id, enabled, unlocked_at) VALUES (?, ?, ?)',
      [m.id, 0, now],
    );
  }

  // Insert CET4 articles
  for (final a in cet4Articles) {
    insertArticle(db, a, 'stage', 'CET4');
  }

  // Insert CET6 articles
  for (final a in cet6Articles) {
    insertArticle(db, a, 'stage', 'CET6');
  }

  // Insert 考研 articles
  for (final a in kyArticles) {
    insertArticle(db, a, 'stage', 'KAOYAN');
  }

  // Insert CS module articles
  for (final a in csArticles) {
    insertArticle(db, a, 'module', 'cs');
  }

  // Insert Law module articles
  for (final a in lawArticles) {
    insertArticle(db, a, 'module', 'law');
  }

  // Insert Biology module articles
  for (final a in bioArticles) {
    insertArticle(db, a, 'module', 'bio');
  }

  // Update module word/article counts
  void updateModuleCounts(String moduleId, List<ArticleDef> articles) {
    int wordCount = 0;
    for (final a in articles) {
      wordCount += a.words.length;
    }
    db.execute('UPDATE extension_module_table SET word_count = ?, article_count = ? WHERE id = ?',
        [wordCount, articles.length, moduleId]);
  }
  updateModuleCounts('cs', csArticles);
  updateModuleCounts('law', lawArticles);
  updateModuleCounts('bio', bioArticles);

  db.dispose();
  print('Database generated successfully at: $path');
  final file = File(path);
  print('File size: ${file.lengthSync()} bytes');
}

void main() {
  generateDb();
}
