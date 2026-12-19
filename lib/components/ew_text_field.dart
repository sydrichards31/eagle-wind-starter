import 'package:material_ui/material_ui.dart';
import 'package:eagle_wind_starter/themes/themes.dart';

class EWTextField extends StatelessWidget {
  final Key? textFieldKey;
  final TextEditingController controller;
  final String? label;
  final int? minLines;
  final int? maxLines;
  final ValueChanged<String>? onChanged;
  final bool showCounter;
  final int? maxLength;
  final String? hintText;

  const EWTextField({
    super.key,
    this.textFieldKey,
    required this.controller,
    this.label,
    this.minLines,
    this.maxLines,
    this.onChanged,
    this.showCounter = false,
    this.maxLength,
    this.hintText,
  }) : assert(!showCounter || maxLength != null);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: EWTextStyles.extraLargeSemiBold.copyWith(
              color: ColorPalette.primary.shade900,
            ),
          ),
          const SizedBox(height: 8),
        ],
        TextField(
          key: textFieldKey,
          controller: controller,
          minLines: minLines,
          maxLines: maxLines,
          maxLength: maxLength,
          onChanged: onChanged,
          onTapOutside: (_) => FocusScope.of(context).unfocus(),
          textAlignVertical: TextAlignVertical.top,
          style: EWTextStyles.large.copyWith(color: ColorPalette.gunmetal),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: EWTextStyles.large.copyWith(
              color: ColorPalette.gunmetal.shade300,
            ),
            contentPadding: const EdgeInsets.all(20),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: ColorPalette.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: ColorPalette.border),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: ColorPalette.border),
            ),
          ),
          buildCounter:
              (
                context, {
                required currentLength,
                required isFocused,
                required maxLength,
              }) {
                if (!showCounter || maxLength == null) {
                  return null;
                }
                return Text(
                  '$currentLength/$maxLength',
                  textAlign: TextAlign.right,
                  style: EWTextStyles.large.copyWith(
                    color: ColorPalette.gunmetal.shade300,
                  ),
                );
              },
        ),
      ],
    );
  }
}
