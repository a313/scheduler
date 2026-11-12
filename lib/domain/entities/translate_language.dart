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
