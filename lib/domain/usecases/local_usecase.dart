import 'package:flutter/material.dart';
import 'package:aio/domain/repo_abs/local_data_repo_abs.dart';

import '../entities/feature.dart';
import '../entities/translate_language.dart';

class LocalUseCases {
  final LocalDataRepo _;

  LocalUseCases(this._);
  void setPassIntro(bool value) {
    _.setPassIntro(value);
  }

  bool didPassIntro() {
    return _.didPassIntro();
  }

  void savedLastRoute(String route) {
    return _.savedLastRoute(route);
  }

  String? getLastRoute() {
    return _.getLastRoute();
  }

  DateTime? getLastGenerateTime() {
    return _.getLastGenerateTime();
  }

  void savedLastGenerateTime(DateTime time) {
    return _.savedLastGenerateTime(time);
  }

  List<String> getPinFeatures() {
    return _.getPinFeatures() ??
        [eventPage, timeTablePage, reminderPage, reportPage];
  }

  void savedPinFeatures(List<String> keys) {
    return _.savedPinFeatures(keys);
  }

  List<String> getOtherFeatures() {
    return _.getOtherFeatures() ?? [classPage, studentPage, hexPage];
  }

  void savedOtherFeatures(List<String> keys) {
    return _.savedOtherFeatures(keys);
  }

  String? getLanguage() {
    return _.getLanguage();
  }

  void savedLanguage(String? lang) {
    return _.savedLanguage(lang);
  }

  ThemeMode getThemeMode() {
    return _.getThemeMode();
  }

  Future<void> savedThemeMode(ThemeMode mode) {
    return _.savedThemeMode(mode.name);
  }

  DateTime? getLastPeriods() {
    return _.getLastPeriods();
  }

  Future<void> savedLastPeriods(DateTime time) {
    return _.savedLastPeriods(time);
  }

  Future<void> savedPeriodsDuration(int dur) {
    return _.savedPeriodsDuration(dur);
  }

  int? getPeriodsDuration() {
    return _.getPeriodsDuration();
  }

  /// Last languages chosen for live translation (up to 3, in the order they
  /// were picked). Defaults to VI, KO.
  List<String> getTranslateLanguages() {
    final codes = _.getTranslateLanguages();
    if (codes == null || codes.isEmpty) {
      return [TranslateLanguage.defaultA, TranslateLanguage.defaultB];
    }
    return codes;
  }

  Future<void> savedTranslateLanguages(List<String> codes) {
    return _.savedTranslateLanguages(codes);
  }

  int? getFlashcardDocsVersion() {
    return _.getFlashcardDocsVersion();
  }

  List<String> getFlashcardDocsNames() {
    return _.getFlashcardDocsNames() ?? [];
  }

  Future<void> savedFlashcardDocs(int databaseVersion, List<String> names) {
    return _.savedFlashcardDocs(databaseVersion, names);
  }
}
