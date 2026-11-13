import 'package:aio/core/utils/util.dart';
import 'package:aio/domain/entities/translate_language.dart';
import 'package:aio/theme/app_fonts.dart';
import 'package:aio/widgets/base/base_bottom_sheet.dart';
import 'package:aio/widgets/base/base_button.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

/// Picks the [TranslateMode] (One way by default), then the languages it
/// needs:
/// - Transcript: 0..3 language hints,
/// - One way: 1..3 languages, the first checked is the target,
/// - Two way: exactly 2 languages.
///
/// Pops with a [TranslateConfig] whose languages are in the order they were
/// checked.
class TranslateSetupBottomSheet extends StatefulWidget {
  const TranslateSetupBottomSheet({super.key, this.initial = const []});

  /// Pre-checked languages (the last ones used).
  final List<TranslateLanguage> initial;

  @override
  State<TranslateSetupBottomSheet> createState() =>
      _TranslateSetupBottomSheetState();
}

class _TranslateSetupBottomSheetState extends State<TranslateSetupBottomSheet> {
  TranslateMode _mode = TranslateMode.oneWay;

  late final List<TranslateLanguage> _selected =
      widget.initial
          .where(TranslateLanguage.all.contains)
          .take(_mode.maxLanguages)
          .toList();

  bool get _isFull => _selected.length >= _mode.maxLanguages;

  bool get _isValid => _mode.isValid(_selected.length);

  void _setMode(TranslateMode mode) {
    setState(() {
      _mode = mode;
      // Keep the first picks when the new mode allows fewer languages.
      if (_selected.length > mode.maxLanguages) {
        _selected.removeRange(mode.maxLanguages, _selected.length);
      }
    });
  }

  void _toggle(TranslateLanguage lang) {
    setState(() {
      if (!_selected.remove(lang) && !_isFull) _selected.add(lang);
    });
  }

  void _start() {
    Get.back(
      result: TranslateConfig(_mode, [for (final l in _selected) l.code]),
    );
  }

  String get _hint => switch (_mode) {
    TranslateMode.transcript =>
      'Language hints (optional, up to 3) to improve accuracy'.tr,
    TranslateMode.oneWay =>
      'Up to 3 languages. The first one is the target language'.tr,
    TranslateMode.twoWay => 'Select 2 languages to translate between'.tr,
  };

  @override
  Widget build(BuildContext context) {
    return BaseBottomSheet(
      title: 'Choose languages'.tr,
      subTitle: Padding(
        padding: const EdgeInsets.only(right: 16),
        child: Text(
          '${_selected.length}/${_mode.maxLanguages}',
          style: AppFonts.h300.copyWith(
            color: _isValid ? context.primaryDark : context.neutral700,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: _ModeSelector(value: _mode, onChanged: _setMode),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
            child: SizedBox(
              width: double.infinity,
              child: Text(
                _hint,
                style: AppFonts.pSmall.copyWith(color: context.neutral700),
              ),
            ),
          ),
          Flexible(
            // The sheet's colored Container would hide the tiles' ink splashes.
            child: Material(
              type: MaterialType.transparency,
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(vertical: 4),
                children:
                    TranslateLanguage.all.map((lang) {
                      final checked = _selected.contains(lang);
                      final enabled = checked || !_isFull;
                      final isTarget =
                          _mode == TranslateMode.oneWay &&
                          _selected.isNotEmpty &&
                          _selected.first == lang;
                      return CheckboxListTile(
                        value: checked,
                        enabled: enabled,
                        onChanged: (_) => _toggle(lang),
                        activeColor: context.primaryDark,
                        controlAffinity: ListTileControlAffinity.trailing,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        secondary: Text(
                          lang.flag,
                          style: const TextStyle(fontSize: 24),
                        ),
                        title: Row(
                          children: [
                            Flexible(
                              child: Text(
                                lang.name,
                                overflow: TextOverflow.ellipsis,
                                style: AppFonts.pMedium.copyWith(
                                  color:
                                      enabled
                                          ? context.neutral1100
                                          : context.neutral600,
                                ),
                              ),
                            ),
                            if (isTarget) ...[
                              const SizedBox(width: 8),
                              _Badge(text: 'Target'.tr),
                            ],
                          ],
                        ),
                      );
                    }).toList(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: BaseButton.largePrimary(
              title: 'Start'.tr,
              onPressed: _isValid ? _start : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeSelector extends StatelessWidget {
  const _ModeSelector({required this.value, required this.onChanged});

  final TranslateMode value;
  final ValueChanged<TranslateMode> onChanged;

  static String _label(TranslateMode mode) => switch (mode) {
    TranslateMode.transcript => 'Transcript'.tr,
    TranslateMode.oneWay => 'One way'.tr,
    TranslateMode.twoWay => 'Two way'.tr,
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: context.neutral200,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          for (final mode in TranslateMode.values)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onChanged(mode),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color:
                        mode == value
                            ? context.primaryDark
                            : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    _label(mode),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.h300.copyWith(
                      color:
                          mode == value
                              ? context.neutral100
                              : context.neutral900,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: context.primaryDark.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: AppFonts.pSuperSmall.copyWith(color: context.primaryDark),
      ),
    );
  }
}
