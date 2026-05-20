"""Generate the complete vocab_reader.db with CET4/CET6/KAOYAN word data."""
import json
import sqlite3
import os
import random
from datetime import datetime, timedelta

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DB_PATH = os.path.join(BASE_DIR, 'assets', 'database', 'vocab_reader.db')

# Scope definitions
SCOPES = {
    'CET4': {'name': 'CET4', 'file': 'cet4_raw.json', 'prefix': 'cet4', 'label': '四级'},
    'CET6': {'name': 'CET6', 'file': 'CET6_2.json', 'prefix': 'cet6', 'label': '六级'},
    'KAOYAN': {'name': 'KAOYAN', 'file': 'KaoYan_2.json', 'prefix': 'kaoyan', 'label': '考研'},
}

# Article theme templates: {scope: [(day, title, topic_keywords)]}
ARTICLE_THEMES = {
    'CET4': [
        (1, 'University Life', 'education, student, college'),
        (2, 'Learning English', 'language, study, practice'),
        (3, 'Daily Routines', 'daily, habit, schedule'),
        (4, 'Food and Health', 'food, health, diet, exercise'),
        (5, 'Travel Experiences', 'travel, journey, trip, experience'),
        (6, 'Friends and Relationships', 'friend, relationship, social'),
        (7, 'Technology in Life', 'technology, computer, internet'),
        (8, 'Environmental Protection', 'environment, protect, nature'),
        (9, 'Career and Work', 'career, job, work, profession'),
        (10, 'Culture and Customs', 'culture, custom, tradition'),
        (11, 'Sports and Recreation', 'sport, game, recreation, leisure'),
        (12, 'Science and Discovery', 'science, discover, research'),
        (13, 'Society and Community', 'society, community, public'),
        (14, 'Art and Literature', 'art, literature, music, creative'),
        (15, 'Future and Dreams', 'future, dream, goal, ambition'),
    ],
    'CET6': [
        (1, 'Academic Research', 'academic, research, theory'),
        (2, 'Economic Development', 'economy, development, market'),
        (3, 'Philosophy and Thinking', 'philosophy, thought, logic'),
        (4, 'Psychology and Behavior', 'psychology, behavior, mind'),
        (5, 'Global Affairs', 'global, international, affairs'),
        (6, 'Engineering and Innovation', 'engineering, innovate, design'),
        (7, 'Business and Management', 'business, manage, strategy'),
        (8, 'Medicine and Biology', 'medical, biology, treatment'),
        (9, 'Law and Justice', 'law, justice, legal, right'),
        (10, 'Media and Communication', 'media, communication, broadcast'),
        (11, 'Urban Development', 'urban, city, infrastructure'),
        (12, 'Climate and Ecology', 'climate, ecology, sustainable'),
        (13, 'Finance and Investment', 'finance, investment, banking'),
        (14, 'Education Reform', 'education, reform, policy'),
        (15, 'Human Rights and Ethics', 'rights, ethics, morality'),
    ],
    'KAOYAN': [
        (1, 'The Nature of Science', 'science, nature, theory'),
        (2, 'Social Progress', 'society, progress, development'),
        (3, 'Economic Transformation', 'economy, transform, growth'),
        (4, 'Cultural Heritage', 'culture, heritage, tradition'),
        (5, 'Technological Revolution', 'technology, revolution, innovation'),
        (6, 'Environmental Challenges', 'environment, challenge, crisis'),
        (7, 'Educational Philosophy', 'education, philosophy, value'),
        (8, 'Political Systems', 'political, system, governance'),
        (9, 'Historical Perspectives', 'history, perspective, analysis'),
        (10, 'Literary Criticism', 'literary, criticism, appreciation'),
        (11, 'Medical Ethics', 'medical, ethics, healthcare'),
        (12, 'Psychological Studies', 'psychology, study, cognition'),
        (13, 'Global Economy', 'global, economy, trade'),
        (14, 'Legal Framework', 'legal, framework, regulation'),
        (15, 'Future Directions', 'future, direction, prospect'),
    ],
}


def load_words(scope_key, filepath):
    """Load words from the JSON data file (one JSON object per line)."""
    words = []
    idx = 0
    scope = SCOPES[scope_key]

    with open(filepath, 'r', encoding='utf-8') as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            obj = json.loads(line)
            head_word = obj.get('headWord', '')
            if not head_word:
                continue

            content = obj.get('content', {})
            word = content.get('word', {})
            wc = word.get('content', {})

            # Phonetic (prefer US phonetic)
            phonetic = wc.get('usphone') or wc.get('ukphone') or ''

            # POS and definitions from trans
            pos_parts = []
            def_parts = []
            trans_list = wc.get('trans', [])
            for t in trans_list:
                p = t.get('pos', '')
                cn = t.get('tranCn', '')
                en = t.get('tranOther', '')
                if p:
                    pos_parts.append(p)
                if cn:
                    def_parts.append(cn)
                if en and en not in def_parts:
                    def_parts.append(en)

            pos = ', '.join(sorted(set(pos_parts))) if pos_parts else ''
            definition = '；'.join(def_parts) if def_parts else ''

            # Collocations from phrases
            collocations = []
            phrase_data = wc.get('phrase', {})
            for p in phrase_data.get('phrases', []):
                pc = p.get('pContent', '')
                pc_cn = p.get('pCn', '')
                if pc:
                    collocations.append(f"{pc}  {pc_cn}" if pc_cn else pc)
            collocation = '；'.join(collocations[:5]) if collocations else None

            # Etymology - use related words info
            etymology_parts = []
            rel_word = wc.get('relWord', {})
            for rel in rel_word.get('rels', []):
                for rw in rel.get('words', []):
                    hwd = rw.get('hwd', '')
                    tran = rw.get('tran', '')
                    if hwd:
                        etymology_parts.append(f"{hwd} ({tran})" if tran else hwd)

            # Also include synonyms as etymology hints
            syno_data = wc.get('syno', {})
            syno_parts = []
            for s in syno_data.get('synos', [])[:2]:
                hwds = [h['w'] for h in s.get('hwds', [])[:3]]
                if hwds:
                    syno_parts.append(f"{s.get('pos', '')}: {', '.join(hwds)}")

            etymology = None
            if etymology_parts:
                etymology = '同根词: ' + ', '.join(etymology_parts[:3])
                if syno_parts:
                    etymology += '；近义词: ' + '；'.join(syno_parts[:2])
            elif syno_parts:
                etymology = '近义词: ' + '；'.join(syno_parts[:2])

            # Example sentences
            sentences = []
            sent_data = wc.get('sentence', {})
            for s in sent_data.get('sentences', [])[:3]:
                sentences.append(s.get('sContent', ''))

            word_id = f"{scope['prefix']}_{idx + 1:04d}"
            words.append({
                'id': word_id,
                'word': head_word,
                'phonetic': phonetic,
                'pos': pos,
                'definition': definition,
                'etymology': etymology,
                'collocation': collocation,
                'sentences': sentences,
                'scope_type': 'stage',
                'scope_id': scope_key,
            })
            idx += 1

    return words


def group_words_by_topic(words, theme_keywords):
    """Select words whose POS/definition match the given theme keywords."""
    matched = []
    keywords = theme_keywords.lower().split(', ')
    for w in words:
        text = (w['definition'] + ' ' + w['pos'] + ' ' + w['word']).lower()
        if any(kw in text for kw in keywords):
            matched.append(w)
    return matched


def generate_article(day, title, scope_key, all_words, theme_words):
    """Generate an article using sentences from themed words."""
    # Pick 15-25 words for this article
    random.seed(hash(f"{scope_key}_{day}") % (2**31))
    if len(theme_words) > 25:
        selected = random.sample(theme_words, 25)
    else:
        selected = theme_words[:]

    # Also add some random words from the scope
    remaining = [w for w in all_words if w not in selected]
    if remaining and len(selected) < 30:
        extras = random.sample(remaining, min(10, len(remaining)))
        selected.extend(extras)

    # Build article content from sentences
    paragraphs = []
    used_sentences = set()

    for w in selected:
        for s in w['sentences']:
            if s and s not in used_sentences:
                paragraphs.append(s)
                used_sentences.add(s)
                if len(used_sentences) >= 30:
                    break
        if len(used_sentences) >= 30:
            break

    # If not enough sentences, generate basic ones
    if len(paragraphs) < 5:
        for w in selected[:20]:
            s = f"The word \"{w['word']}\" means {w['definition']}."
            if s not in used_sentences:
                paragraphs.append(s)
                used_sentences.add(s)

    # Group into paragraphs (3-5 sentences each)
    article_paragraphs = []
    para_size = max(3, len(paragraphs) // 4)
    for i in range(0, len(paragraphs), para_size):
        chunk = paragraphs[i:i + para_size]
        article_paragraphs.append(' '.join(chunk))

    content = '\n\n'.join(article_paragraphs[:6])  # max 6 paragraphs
    word_count = len(paragraphs)

    return content, selected[:word_count], word_count


def create_database():
    """Create the complete database."""
    # Load all words
    all_words = {}
    for scope_key, scope_info in SCOPES.items():
        filepath = os.path.join(BASE_DIR, 'assets', 'database', scope_info['file'])
        print(f"Loading {scope_key} from {filepath}...")
        words = load_words(scope_key, filepath)
        all_words[scope_key] = words
        print(f"  Loaded {len(words)} words")

    # Remove old database
    if os.path.exists(DB_PATH):
        os.remove(DB_PATH)

    conn = sqlite3.connect(DB_PATH)
    cursor = conn.cursor()

    # Create tables
    cursor.executescript('''
        CREATE TABLE IF NOT EXISTS user_profile_table (
            id TEXT NOT NULL PRIMARY KEY,
            current_stage TEXT NOT NULL,
            unlocked_stages TEXT NOT NULL,
            completed_stages TEXT NOT NULL,
            created_at TEXT NOT NULL,
            updated_at TEXT NOT NULL
        );

        CREATE TABLE IF NOT EXISTS extension_module_table (
            id TEXT NOT NULL PRIMARY KEY,
            name TEXT NOT NULL,
            description TEXT NOT NULL,
            icon TEXT NOT NULL,
            word_count INTEGER NOT NULL,
            article_count INTEGER NOT NULL
        );

        CREATE TABLE IF NOT EXISTS user_extension_module_table (
            module_id TEXT NOT NULL PRIMARY KEY,
            enabled INTEGER NOT NULL,
            unlocked_at TEXT NOT NULL
        );

        CREATE TABLE IF NOT EXISTS article_table (
            id TEXT NOT NULL PRIMARY KEY,
            title TEXT NOT NULL,
            scope_type TEXT NOT NULL,
            scope_id TEXT NOT NULL,
            content TEXT NOT NULL,
            estimated_words INTEGER NOT NULL,
            day_number INTEGER NOT NULL,
            created_at TEXT NOT NULL
        );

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
        );

        CREATE TABLE IF NOT EXISTS article_word_table (
            article_id TEXT NOT NULL,
            word_id TEXT NOT NULL,
            order_in_article INTEGER NOT NULL,
            sentence_context TEXT NOT NULL,
            PRIMARY KEY (article_id, word_id)
        );

        CREATE TABLE IF NOT EXISTS user_word_table (
            word_id TEXT NOT NULL,
            scope_type TEXT NOT NULL,
            scope_id TEXT NOT NULL,
            status TEXT NOT NULL,
            next_review_at TEXT NOT NULL,
            review_count INTEGER NOT NULL,
            ease_factor REAL NOT NULL,
            interval INTEGER NOT NULL,
            last_reviewed_at TEXT,
            source_article_id TEXT,
            created_at TEXT NOT NULL,
            PRIMARY KEY (word_id, scope_type, scope_id)
        );

        CREATE INDEX IF NOT EXISTS idx_word_scope ON word_table(scope_type, scope_id);
        CREATE INDEX IF NOT EXISTS idx_word_text ON word_table(word);
        CREATE INDEX IF NOT EXISTS idx_article_word_article ON article_word_table(article_id);
        CREATE INDEX IF NOT EXISTS idx_article_scope ON article_table(scope_type, scope_id);
    ''')

    total_words = 0
    total_articles = 0

    # Insert words and articles for each scope
    for scope_key in ['CET4', 'CET6', 'KAOYAN']:
        words = all_words[scope_key]
        themes = ARTICLE_THEMES[scope_key]

        print(f"\nProcessing {scope_key} ({len(words)} words, {len(themes)} articles)...")

        # Insert words
        word_data = []
        for w in words:
            word_data.append((
                w['id'], w['word'], w['phonetic'], w['pos'],
                w['definition'], w['etymology'], w['collocation'],
                w['scope_type'], w['scope_id']
            ))

        cursor.executemany('''
            INSERT INTO word_table (id, word, phonetic, pos, definition, etymology, collocation, scope_type, scope_id)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
        ''', word_data)
        total_words += len(words)

        # Generate and insert articles
        now = datetime.now()

        for day, title, theme_kw in themes:
            theme_words = group_words_by_topic(words, theme_kw)
            if len(theme_words) < 5:
                # Fallback: use random words
                theme_words = random.sample(words, min(20, len(words)))

            content, article_words, word_count = generate_article(day, title, scope_key, words, theme_words)

            article_id = f"{SCOPES[scope_key]['prefix']}_article_{day:02d}"
            created_at = (now - timedelta(days=len(themes) - day)).isoformat()

            cursor.execute('''
                INSERT INTO article_table (id, title, scope_type, scope_id, content, estimated_words, day_number, created_at)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
            ''', (article_id, title, 'stage', scope_key, content, word_count, day, created_at))

            # Insert article-word associations
            for order, aw in enumerate(article_words):
                sent = aw['sentences'][0] if aw['sentences'] else ''
                cursor.execute('''
                    INSERT OR IGNORE INTO article_word_table (article_id, word_id, order_in_article, sentence_context)
                    VALUES (?, ?, ?, ?)
                ''', (article_id, aw['id'], order, sent))

            total_articles += 1

        # Commit per scope to keep memory manageable
        conn.commit()

        scope_label = SCOPES[scope_key]['label']
        print(f"  Inserted {len(words)} words and {len(themes)} articles for {scope_label}")

    # Insert default user profile
    cursor.execute('''
        INSERT OR IGNORE INTO user_profile_table (id, current_stage, unlocked_stages, completed_stages, created_at, updated_at)
        VALUES (?, ?, ?, ?, ?, ?)
    ''', ('default', 'CET4', '["CET4"]', '[]', datetime.now().isoformat(), datetime.now().isoformat()))

    # Insert extension modules
    modules = [
        ('cs', '计算机科学', '计算机专业英语词汇', '💻', 1500, 15),
        ('law', '法律英语', '法律专业英语词汇', '⚖️', 1200, 12),
        ('bio', '生命科学', '生物医学专业英语词汇', '🧬', 1800, 15),
    ]
    cursor.executemany('''
        INSERT OR IGNORE INTO extension_module_table (id, name, description, icon, word_count, article_count)
        VALUES (?, ?, ?, ?, ?, ?)
    ''', modules)

    now_iso = datetime.now().isoformat()
    for mid, _, _, _, _, _ in modules:
        cursor.execute('''
            INSERT OR IGNORE INTO user_extension_module_table (module_id, enabled, unlocked_at)
            VALUES (?, ?, ?)
        ''', (mid, 1, now_iso))

    conn.commit()
    conn.close()

    print(f"\n{'='*60}")
    print(f"Database created successfully!")
    print(f"  Total words: {total_words}")
    print(f"  Total articles: {total_articles}")
    print(f"  DB file: {DB_PATH}")
    print(f"  Size: {os.path.getsize(DB_PATH) / 1024:.1f} KB")
    print(f"{'='*60}")


if __name__ == '__main__':
    create_database()
