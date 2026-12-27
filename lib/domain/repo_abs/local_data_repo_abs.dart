import 'package:flutter/material.dart';

import '../../data/models/weatherbit.dart';

const PASS_INTRO = "_pass_intro";
const LAST_ROUTE = "_last_route";
const LAST_GEN_TIME = "_last_gen_time";
const PINNED_FEATURES = "_pinned";
const OTHER_FEATURES = "_other";
const LANGUAGE = "_lang";
const LAST_UPDATE_FORECAST = "_time_forecast";
const FORECAST = "forecast";
const LAST_UPDATE_WEATHER = "_time_current_weather";
const CURRENT_WEATHER = "_current_weather";
const LAST_PERIODS = "_last_periods";
const PERIODS_DURATION = "_periods_duration";
const THEME = "_theme";
const TRANSLATE_LANGUAGES = "_translate_languages";
const FLASHCARD_DOCS_VERSION = "_flashcard_docs_version";
const FLASHCARD_DOCS_NAMES = "_flashcard_docs_names";

abstract class LocalDataRepo {
  void setPassIntro(bool value);
  bool didPassIntro();

  void savedLastRoute(String route);

  String? getLastRoute();

  DateTime? getLastGenerateTime();
  void savedLastGenerateTime(DateTime time);

  List<String>? getPinFeatures();

  void savedPinFeatures(List<String> keys);

  List<String>? getOtherFeatures();

  void savedOtherFeatures(List<String> keys);

  String? getLanguage();

  void savedLanguage(String? lang);

  ThemeMode getThemeMode();

  Future<void> savedThemeMode(String name);

  DateTime? getLastUpdateForecastSummary();
  void savedLastUpdateForecastSummary(DateTime time);

  Forecast? getLastForecast();
  void savedLastForecast(Forecast data);

  DateTime? getLastUpdateCurrentWeather();
  void savedLastUpdateCurrentWeather(DateTime time);

  CurrentWeather? getLastCurrentWeather();
  void savedLastCurrentWeather(CurrentWeather data);

  DateTime? getLastPeriods();

  Future<void> savedLastPeriods(DateTime time);

  Future<void> savedPeriodsDuration(int dur);

  int? getPeriodsDuration();

  List<String>? getTranslateLanguages();

  Future<void> savedTranslateLanguages(List<String> codes);

  /// Database version at which `assets/docs` was last imported.
  int? getFlashcardDocsVersion();

  /// Categories created from the files in `assets/docs`.
  List<String>? getFlashcardDocsNames();

  Future<void> savedFlashcardDocs(int databaseVersion, List<String> names);
}
