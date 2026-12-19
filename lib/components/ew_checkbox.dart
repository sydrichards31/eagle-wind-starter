import 'package:eagle_wind_starter/themes/themes.dart';
import 'package:material_ui/material_ui.dart';

class MobCheckbox extends StatelessWidget {
  final MobCheckboxStyle mobCheckboxStyle;
  final bool value;
  final String? text;
  final Function(bool?)? onChanged;
  final MaterialTapTargetSize? materialTapTargetSize;
  final VisualDensity? visualDensity;

  const MobCheckbox._({
    super.key,
    required this.mobCheckboxStyle,
    required this.value,
    this.text,
    this.onChanged,
    this.materialTapTargetSize,
    this.visualDensity,
  });
  factory MobCheckbox.box({
    required Key? key,
    required bool value,
    required Function(bool?) onChanged,
    MaterialTapTargetSize? materialTapTargetSize,
    VisualDensity? visualDensity,
  }) => MobCheckbox._(
    key: key,
    mobCheckboxStyle: MobCheckboxStyle.box,
    value: value,
    onChanged: onChanged,
    materialTapTargetSize: materialTapTargetSize,
    visualDensity: visualDensity,
  );

  factory MobCheckbox.line({
    required Key? key,
    required bool value,
    required String text,
    required Function(bool?) onChanged,
  }) => MobCheckbox._(
    key: key,
    mobCheckboxStyle: MobCheckboxStyle.line,
    value: value,
    text: text,
    onChanged: onChanged,
  );

  @override
  Widget build(BuildContext context) {
    switch (mobCheckboxStyle) {
      case MobCheckboxStyle.line:
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Checkbox(
                activeColor: ColorPalette.primary,
                shape: const RoundedRectangleBorder(),
                checkColor: Colors.white,
                fillColor: WidgetStateProperty.resolveWith<Color>(
                  (states) => states.contains(WidgetState.selected)
                      ? ColorPalette.primary
                      : ColorPalette.white,
                ),
                side: BorderSide(color: ColorPalette.gunmetal.shade200),
                value: value,
                onChanged: onChanged,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: VisualDensity.compact,
              ),
              Expanded(
                child: Text(
                  text ?? "",
                  style: EWTextStyles.regular,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.fade,
                ),
              ),
            ],
          ),
        );
      case MobCheckboxStyle.box:
        return Checkbox(
          value: value,
          onChanged: onChanged,
          fillColor: WidgetStateProperty.resolveWith<Color>(
            (states) => states.contains(WidgetState.selected)
                ? ColorPalette.primary
                : ColorPalette.white,
          ),
          side: BorderSide(color: ColorPalette.gunmetal.shade200),
          shape: const RoundedRectangleBorder(),
          checkColor: Colors.white,
          materialTapTargetSize: materialTapTargetSize,
          visualDensity: visualDensity,
        );
    }
  }
}

enum MobCheckboxStyle { line, box }
