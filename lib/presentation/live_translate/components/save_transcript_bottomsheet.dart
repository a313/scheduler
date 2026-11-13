import 'package:aio/core/utils/util.dart';
import 'package:aio/theme/app_fonts.dart';
import 'package:aio/widgets/base/base_bottom_sheet.dart';
import 'package:aio/widgets/base/base_button.dart';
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
class SaveTranscriptBottomSheet extends StatefulWidget {
  const SaveTranscriptBottomSheet({super.key, required this.defaultName});

  /// Used when the name field is left empty.
  final String defaultName;

  @override
  State<SaveTranscriptBottomSheet> createState() =>
      _SaveTranscriptBottomSheetState();
}

class _SaveTranscriptBottomSheetState extends State<SaveTranscriptBottomSheet> {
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
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    // Lift the sheet above the keyboard.
    return Padding(
      padding: EdgeInsets.only(bottom: keyboard),
      child: BaseBottomSheet(
        title: 'Save transcript?'.tr,
        bottom: keyboard == 0,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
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
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: BaseButton.largeSecondary(
                      width: double.infinity,
                      title: "Don't save".tr,
                      onPressed:
                          () => Get.back(
                            result: const SaveTranscriptResult.discard(),
                          ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: BaseButton.largePrimary(
                      title: 'Save'.tr,
                      onPressed: _save,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
