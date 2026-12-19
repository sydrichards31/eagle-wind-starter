import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart';
import 'package:eagle_wind_starter/themes/themes.dart';

class EWSnackBar extends SnackBar {
  final String text;
  final Key? actionOnPressedKey;
  final String? actionLabel;
  final VoidCallback? actionOnPressed;
  final SnackBarType type;

  EWSnackBar({
    super.key,
    required this.text,
    this.actionOnPressedKey,
    this.actionLabel,
    this.actionOnPressed,
    this.type = SnackBarType.normal,
  }) : super(
         backgroundColor: type == SnackBarType.error
             ? ColorPalette.error
             : ColorPalette.snackbar,
         content: ExcludeSemantics(
           child: Builder(
             builder: (context) {
               return Row(
                 mainAxisAlignment: MainAxisAlignment.spaceAround,
                 children: [
                   Expanded(
                     child: Text(
                       text,
                       style: EWTextStyles.regular.copyWith(
                         color: ColorPalette.white,
                       ),
                     ),
                   ),
                   if (actionLabel != null)
                     Padding(
                       padding: const EdgeInsets.only(left: 8.0),
                       child: GestureDetector(
                         key: actionOnPressedKey,
                         onTap: () {
                           actionOnPressed?.call();
                           ScaffoldMessenger.of(context).hideCurrentSnackBar();
                         },
                         child: Text(
                           actionLabel,
                           style: EWTextStyles.regularBold.copyWith(
                             color: ColorPalette.white,
                           ),
                         ),
                       ),
                     ),
                 ],
               );
             },
           ),
         ),
         behavior: SnackBarBehavior.floating,
       );

  void show(BuildContext context, {bool hideCurrentSnackBar = true}) {
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    if (hideCurrentSnackBar) {
      scaffoldMessenger.hideCurrentSnackBar();
    }
    scaffoldMessenger.showSnackBar(this);
    SemanticsService.sendAnnouncement(
      View.of(context),
      text,
      TextDirection.ltr,
    );
  }
}

enum SnackBarType { normal, error }
