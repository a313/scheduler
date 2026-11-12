import 'package:aio/core/utils/util.dart';
import 'package:aio/theme/app_fonts.dart';
import 'package:aio/widgets/base/base_button.dart';
import 'package:aio/widgets/base/base_popup.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

/// What the user chose when a live translation session ends.
class SaveTranscriptResult {
  /// `null` means "Don't save".
  final String? name;

  const SaveTranscriptResult.save(String this.name);
  const SaveTranscriptResult.discard() : name = null;

  bool get shouldSave => name != null;
}

/// Asks for a name, then saves or discards the transcript.
/// Pops with a [SaveTranscriptResult], or `null` when dismissed (keep going).
class SaveTranscriptPopup extends StatefulWidget {
  const SaveTranscriptPopup({super.key, required this.defaultName});

  /// Used when the name field is left empty.
  final String defaultName;

  @override
  State<SaveTranscriptPopup> createState() => _SaveTranscriptPopupState();
}

class _SaveTranscriptPopupState extends State<SaveTranscriptPopup> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final name = _controller.text.trim();
    Get.back(
      result: SaveTranscriptResult.save(
        name.isEmpty ? widget.defaultName : name,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BasePopup(
      title: 'Save transcript?'.tr,
      descWidget: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 100,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _save(),
        style: AppFonts.pMedium.copyWith(color: context.neutral1100),
        decoration: InputDecoration(
          labelText: 'Name'.tr,
          hintText: widget.defaultName,
          counterText: '',
          border: const OutlineInputBorder(),
        ),
      ),
      actions: [
        BaseButton.largeSecondary(
          width: double.infinity,
          title: "Don't save".tr,
          onPressed:
              () => Get.back(result: const SaveTranscriptResult.discard()),
        ),
        BaseButton.largePrimary(
          width: double.infinity,
          title: 'Save'.tr,
          onPressed: _save,
        ),
      ],
    );
  }
}
