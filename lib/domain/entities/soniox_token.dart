/// A single token returned by the Soniox real-time WebSocket API.
class SonioxToken {
  final String text;
  final bool isFinal;
  final String? speaker;

  /// Language of [text].
  final String? language;

  /// `none` | `original` | `translation`.
  final String translationStatus;

  /// For translation tokens: language of the spoken text being translated.
  final String? sourceLanguage;

  const SonioxToken({
    required this.text,
    this.isFinal = false,
    this.speaker,
    this.language,
    this.translationStatus = 'none',
    this.sourceLanguage,
  });

  /// Endpoint detection marker: the speaker finished an utterance.
  bool get isEnd => text == '<end>';

  /// Marker emitted after a manual `finalize` request.
  bool get isFin => text == '<fin>';

  bool get isTranslation => translationStatus == 'translation';

  bool get isOriginal => translationStatus == 'original';

  factory SonioxToken.fromJson(Map<String, dynamic> json) {
    final speaker = json['speaker'];
    return SonioxToken(
      text: json['text'] as String? ?? '',
      isFinal: json['is_final'] as bool? ?? false,
      speaker: speaker?.toString(),
      language: json['language'] as String?,
      translationStatus: json['translation_status'] as String? ?? 'none',
      sourceLanguage: json['source_language'] as String?,
    );
  }
}
