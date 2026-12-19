import 'package:material_ui/material_ui.dart';
import 'package:eagle_wind_starter/themes/themes.dart';

class EWChip extends StatelessWidget {
  final EWChipStyle chipStyle;
  final String text;
  final Color? backgroundColor;
  final VoidCallback? onSelected;
  final VoidCallback? onDeleted;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final double borderRadius;
  final Color? borderColor;
  final Color? textColor;

  const EWChip._({
    required this.chipStyle,
    required this.text,
    this.backgroundColor,
    this.onSelected,
    this.onDeleted,
    this.leadingIcon,
    this.trailingIcon,
    this.borderRadius = 12,
    this.borderColor,
    this.textColor,
  });

  factory EWChip.filter({
    required String text,
    required Color backgroundColor,
    VoidCallback? onDeleted,
    VoidCallback? onSelected,
    Widget? leadingIcon,
    Widget? trailingIcon,
  }) => EWChip._(
    chipStyle: EWChipStyle.filter,
    text: text,
    backgroundColor: backgroundColor,
    onDeleted: onDeleted,
    onSelected: onSelected,
    leadingIcon: leadingIcon,
    trailingIcon: trailingIcon,
  );

  factory EWChip.status({
    required String text,
    required Color backgroundColor,
    double borderRadius = 12,
    Color? borderColor,
    Color? textColor,
  }) => EWChip._(
    chipStyle: EWChipStyle.status,
    text: text.toUpperCase(),
    backgroundColor: backgroundColor,
    borderRadius: borderRadius,
    borderColor: borderColor,
    textColor: textColor,
  );

  factory EWChip.statusSlab({
    required String text,
    required Color backgroundColor,
  }) => EWChip._(
    chipStyle: EWChipStyle.statusSlab,
    text: text.toUpperCase(),
    backgroundColor: backgroundColor,
  );

  @override
  Widget build(BuildContext context) {
    switch (chipStyle) {
      case EWChipStyle.filter:
        return RawChip(
          label: Semantics(
            header: true,
            child: Text(
              text,
              style: EWTextStyles.smallSemiBold.copyWith(
                color: ColorPalette.white,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.0),
            side: const BorderSide(style: BorderStyle.none),
          ),
          labelPadding: EdgeInsets.only(
            left: leadingIcon == null ? 12.0 : 0,
            right: trailingIcon == null ? 12.0 : 0,
          ),
          padding: EdgeInsets.zero,
          backgroundColor: backgroundColor,
          avatar: leadingIcon,
          deleteIcon: trailingIcon,
          onDeleted: onDeleted,
          onPressed: onSelected,
        );
      case EWChipStyle.status:
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 12.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            border: borderColor != null
                ? Border.all(color: borderColor!)
                : null,
            color: backgroundColor,
          ),
          child: Text(
            text,
            style: EWTextStyles.small9Bold.copyWith(
              color: textColor ?? ColorPalette.white,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        );
      case EWChipStyle.statusSlab:
        return SizedBox(
          height: 20,
          child: DecoratedBox(
            decoration: BoxDecoration(color: backgroundColor),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      text,
                      style: EWTextStyles.small9Bold.copyWith(
                        color: ColorPalette.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
    }
  }
}

enum EWChipStyle { filter, status, statusSlab }
