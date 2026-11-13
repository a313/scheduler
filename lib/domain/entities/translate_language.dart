/// A language supported by Soniox real-time translation.
class TranslateLanguage {
  /// ISO 639-1 code used by the Soniox API.
  final String code;
  final String name;
  final String flag;

  const TranslateLanguage(this.code, this.name, this.flag);

  static const defaultA = 'vi';
  static const defaultB = 'ko';

  /// The 10 languages offered in the picker.
  static const all = <TranslateLanguage>[
    TranslateLanguage('vi', 'Tiếng Việt', '🇻🇳'),
    TranslateLanguage('en', 'English', '🇬🇧'),
    TranslateLanguage('zh', '中文', '🇨🇳'),
    TranslateLanguage('ja', '日本語', '🇯🇵'),
    TranslateLanguage('ko', '한국어', '🇰🇷'),
    TranslateLanguage('es', 'Español', '🇪🇸'),
    TranslateLanguage('fr', 'Français', '🇫🇷'),
    TranslateLanguage('de', 'Deutsch', '🇩🇪'),
    TranslateLanguage('pt', 'Português', '🇵🇹'),
    TranslateLanguage('ru', 'Русский', '🇷🇺'),
  ];

  static TranslateLanguage of(String code) => all.firstWhere(
        (e) => e.code == code,
        orElse: () => TranslateLanguage(code, code.toUpperCase(), '🌐'),
      );

  @override
  bool operator ==(Object other) =>
      other is TranslateLanguage && other.code == code;

  @override
  int get hashCode => code.hashCode;
}

/// How a live session handles speech.
enum TranslateMode {
  /// Transcribe only, no translation.
  transcript('transcript', 0, 3),

  /// Translate everything into one target language.
  oneWay('one_way', 1, 3),

  /// Translate between two languages, both ways.
  twoWay('two_way', 2, 2);

  const TranslateMode(this.value, this.minLanguages, this.maxLanguages);

  /// Stored in the DB.
  final String value;
  final int minLanguages;
  final int maxLanguages;

  static TranslateMode of(String? value) => values.firstWhere(
        (e) => e.value == value,
        orElse: () => twoWay,
      );

  bool isValid(int count) => count >= minLanguages && count <= maxLanguages;
}

/// Mode + languages chosen before a live session.
///
/// [languages] means, by [mode]:
/// - transcript: language hints (0..3),
/// - oneWay: the first is the target language, all are hints (1..3),
/// - twoWay: language A and language B (exactly 2).
class TranslateConfig {
  final TranslateMode mode;
  final List<String> languages;

  const TranslateConfig(this.mode, this.languages);

  /// One-way target language.
  String? get target =>
      mode == TranslateMode.oneWay && languages.isNotEmpty
          ? languages.first
          : null;

  /// Sent as `language_hints` to Soniox.
  List<String> get hints => languages;

  /// Sent as `translation` to Soniox, `null` for transcript only.
  Map<String, dynamic>? get translationJson => switch (mode) {
        TranslateMode.transcript => null,
        TranslateMode.oneWay => {
            'type': 'one_way',
            'target_language': languages.first,
          },
        TranslateMode.twoWay => {
            'type': 'two_way',
            'language_a': languages[0],
            'language_b': languages[1],
          },
      };
}
