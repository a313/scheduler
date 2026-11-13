import 'package:aio/core/utils/transcript_assembler.dart';
import 'package:aio/domain/entities/soniox_token.dart';
import 'package:flutter_test/flutter_test.dart';

SonioxToken o(String text,
        {String speaker = '1', String lang = 'vi', bool fin = true}) =>
    SonioxToken(
      text: text,
      isFinal: fin,
      speaker: speaker,
      language: lang,
      translationStatus: 'original',
    );

SonioxToken tr(String text,
        {String speaker = '1',
        String lang = 'ko',
        String source = 'vi',
        bool fin = true}) =>
    SonioxToken(
      text: text,
      isFinal: fin,
      speaker: speaker,
      language: lang,
      sourceLanguage: source,
      translationStatus: 'translation',
    );

const end = SonioxToken(text: '<end>', isFinal: true);

void main() {
  late TranscriptAssembler a;
  setUp(() => a = TranscriptAssembler());

  test('5.1 splits on <end>', () {
    a.process([o('Xin'), o(' chào'), end, o('Tạm'), o(' biệt')]);
    expect(a.bubbles.map((b) => b.originalText), ['Xin chào', 'Tạm biệt']);
    expect(a.bubbles.first.closed, isTrue);
  });

  test('5.2 splits at end of sentence, not inside numbers', () {
    a.process([o('Giá'), o(' 3'), o('.'), o('5'), o(' đô'), o('.')]);
    expect(a.bubbles, hasLength(1));
    a.process([o(' Đắt'), o(' quá'), o('?'), o(' Không')]);
    expect(a.bubbles.map((b) => b.originalText),
        ['Giá 3.5 đô.', 'Đắt quá?', 'Không']);
  });

  test('5.2 full-width punctuation closes immediately', () {
    a.process([o('你好', lang: 'zh'), o('。', lang: 'zh'), o('再见', lang: 'zh')]);
    expect(a.bubbles.map((b) => b.originalText), ['你好。', '再见']);
  });

  test('5.3 splits on speaker change', () {
    a.process([o('Xin chào'), o(' anh', speaker: '2')]);
    expect(a.bubbles.map((b) => b.speaker), ['1', '2']);
  });

  test('5.4 splits on language change', () {
    a.process([o('Xin chào'), o('안녕하세요', lang: 'ko')]);
    expect(a.bubbles.map((b) => b.language), ['vi', 'ko']);
  });

  test('translations attach to the bubble they translate', () {
    a.process([o('Xin chào.'), o(' Bạn'), o(' khỏe'), o(' không?')]);
    a.process([tr('안녕하세요.')]);
    a.process([o(' Tôi'), tr(' 잘 지내세요?')]);
    a.process([tr('저는')]);
    final b = a.bubbles;
    expect(b.map((e) => e.originalText),
        ['Xin chào.', 'Bạn khỏe không?', 'Tôi']);
    expect(b.map((e) => e.translationText), ['안녕하세요.', '잘 지내세요?', '저는']);
  });

  test('translation follows other speaker / language', () {
    a.process([o('Xin chào'), end]);
    a.process([o('안녕하세요', speaker: '2', lang: 'ko'), end]);
    a.process([tr('Hello', lang: 'ko')]);
    a.process([tr('Xin chào', speaker: '2', lang: 'vi', source: 'ko')]);
    expect(a.bubbles.map((e) => e.translationText), ['Hello', 'Xin chào']);
  });

  test('non-final tokens are shown but replaced on next response', () {
    a.process([o('Xin'), o(' chà', fin: false)]);
    expect(a.bubbles.single.originalPending, ' chà');
    a.process([o(' chào', fin: false), tr('안녕', fin: false)]);
    expect(a.bubbles.single.originalText, 'Xin chào');
    expect(a.bubbles.single.translationText, '안녕');
    a.process([o(' chào'), end]);
    expect(a.bubbles.single.originalPending, isEmpty);
    expect(a.bubbles.single.translationText, isEmpty);
    expect(a.bubbles.single.originalText, 'Xin chào');
  });

  group('finishedCount', () {
    test('two way: done once the translation moves past', () {
      a.process([o('Xin chào'), end, o('Bạn')]);
      expect(a.finishedCount, 0, reason: 'not translated yet');
      a.process([tr('안녕하세요.')]);
      expect(a.finishedCount, 0, reason: 'translation may go on');
      a.process([tr(' 너')]);
      expect(a.finishedCount, 1);
      expect(a.bubbles.first.translationText, '안녕하세요.');
    });

    test('transcript: closed bubbles are done without translation', () {
      SonioxToken s(String text, {bool fin = true}) =>
          SonioxToken(text: text, isFinal: fin, speaker: '1', language: 'vi');
      a.process([s('Xin chào'), end, s('Tạm'), s(' biệt', fin: false)]);
      expect(a.finishedCount, 1);
      final first = a.bubbles.first;
      a.process([s(' biệt'), s(' nhé', fin: false)]);
      expect(identical(a.bubbles.first, first), isTrue,
          reason: 'finished bubbles keep the same object');
      a.closeSession();
      expect(a.finishedCount, 2);
    });

    test('one way: speech in the target language is done when closed', () {
      // Already in the target language: translation_status none.
      const target = SonioxToken(
          text: 'Hello', isFinal: true, speaker: '1', language: 'en');
      a.process([o('Xin chào'), end, target, end, o('Bạn')]);
      expect(a.finishedCount, 0, reason: 'first still waits for translation');
      a.process([tr('Hi.', lang: 'en'), tr(' You', lang: 'en')]);
      expect(a.bubbles.map((b) => b.translationText), ['Hi.', '', 'You']);
      expect(a.finishedCount, 2);
    });
  });

  test('new session never attaches translations to old bubbles', () {
    a.process([o('Xin chào')]);
    a.closeSession();
    a.process([tr('Late')]);
    expect(a.bubbles.single.translationText, isEmpty);
    a.process([o('Mới')]);
    expect(a.bubbles, hasLength(2));
  });
}
