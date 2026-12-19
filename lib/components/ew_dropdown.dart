import 'package:material_ui/material_ui.dart';
import 'package:eagle_wind_starter/themes/themes.dart';

class EWDropdown<T> extends StatelessWidget {
  final String label;
  final T value;
  final List<T> items;
  final String Function(T) itemLabelBuilder;
  final ValueChanged<T> onChanged;

  const EWDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.itemLabelBuilder,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final menuWidth = screenWidth * 0.85 > 320 ? 320.0 : screenWidth * 0.85;
    final borderRadius = BorderRadius.circular(30);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: EWTextStyles.extraLargeSemiBold.copyWith(
            color: ColorPalette.primary.shade900,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: ColorPalette.white,
            border: Border.all(color: ColorPalette.border, width: 1.5),
            borderRadius: borderRadius,
          ),
          child: MenuAnchor(
            alignmentOffset: const Offset(0, 8),
            style: MenuStyle(
              backgroundColor: const WidgetStatePropertyAll(ColorPalette.white),
              elevation: const WidgetStatePropertyAll(4),
              padding: const WidgetStatePropertyAll(EdgeInsets.zero),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            menuChildren: [
              SizedBox(
                width: menuWidth,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final item in items)
                        MenuItemButton(
                          onPressed: () => onChanged(item),
                          style: ButtonStyle(
                            padding: const WidgetStatePropertyAll(
                              EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 12,
                              ),
                            ),
                            shape: WidgetStatePropertyAll(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          child: SizedBox(
                            width: double.infinity,
                            child: Text(
                              itemLabelBuilder(item),
                              style: EWTextStyles.largeSemiBold.copyWith(
                                color: ColorPalette.gunmetal.shade700,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
            builder: (context, controller, child) {
              return InkWell(
                borderRadius: borderRadius,
                onTap: () {
                  if (controller.isOpen) {
                    controller.close();
                  } else {
                    controller.open();
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          itemLabelBuilder(value),
                          style: EWTextStyles.extraLargeSemiBold.copyWith(
                            color: ColorPalette.gunmetal.shade700,
                          ),
                        ),
                      ),
                      Icon(
                        controller.isOpen
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                        color: ColorPalette.primary.shade900,
                        size: 28,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
