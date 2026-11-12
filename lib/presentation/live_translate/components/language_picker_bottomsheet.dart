import 'package:aio/core/utils/util.dart';
import 'package:aio/domain/entities/translate_language.dart';
import 'package:aio/theme/app_fonts.dart';
import 'package:aio/widgets/base/base_bottom_sheet.dart';
import 'package:aio/widgets/base/base_button.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

/// Checklist of [TranslateLanguage.all]. Exactly 2 languages must be checked
/// before Start is enabled. Pops with `[TranslateLanguage a, TranslateLanguage b]`
/// in the order they were checked.
class LanguagePickerBottomSheet extends StatefulWidget {
  const LanguagePickerBottomSheet({super.key, this.initial = const []});

  /// Pre-checked languages (the last pair used).
  final List<TranslateLanguage> initial;

  @override
  State<LanguagePickerBottomSheet> createState() =>
      _LanguagePickerBottomSheetState();
}

class _LanguagePickerBottomSheetState extends State<LanguagePickerBottomSheet> {
  static const _required = 2;

  late final List<TranslateLanguage> _selected =
      widget.initial
          .where(TranslateLanguage.all.contains)
          .take(_required)
          .toList();

  bool get _isFull => _selected.length >= _required;

  void _toggle(TranslateLanguage lang) {
    setState(() {
      if (!_selected.remove(lang) && !_isFull) _selected.add(lang);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseBottomSheet(
      title: 'Choose languages'.tr,
      subTitle: Padding(
        padding: const EdgeInsets.only(right: 16),
        child: Text(
          '${_selected.length}/$_required',
          style: AppFonts.h300.copyWith(
            color: _isFull ? context.primaryDark : context.neutral700,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Text(
              'Select 2 languages to translate between'.tr,
              style: AppFonts.pSmall.copyWith(color: context.neutral700),
            ),
          ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(vertical: 4),
              children:
                  TranslateLanguage.all.map((lang) {
                    final checked = _selected.contains(lang);
                    final enabled = checked || !_isFull;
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
                      title: Text(
                        lang.name,
                        style: AppFonts.pMedium.copyWith(
                          color:
                              enabled
                                  ? context.neutral1100
                                  : context.neutral600,
                        ),
                      ),
                    );
                  }).toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: BaseButton.largePrimary(
              title: 'Start'.tr,
              onPressed:
                  _isFull ? () => Get.back(result: List.of(_selected)) : null,
            ),
          ),
        ],
      ),
    );
  }
}
