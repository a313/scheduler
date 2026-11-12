/// Compile-time environment values, injected with `--dart-define`.
///
/// Example:
/// `fvm flutter run --dart-define=SONIOX_API_KEY=xxx`
///
/// Fastlane build lanes read the key from `soniox.md` (git-ignored) or from
/// the `SONIOX_API_KEY` environment variable and pass it automatically.
class Env {
  Env._();

  static const sonioxApiKey = String.fromEnvironment('SONIOX_API_KEY');

  static bool get hasSonioxKey => sonioxApiKey.isNotEmpty;
}
