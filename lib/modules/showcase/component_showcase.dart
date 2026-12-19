import 'package:eagle_wind_starter/components/components.dart';
import 'package:eagle_wind_starter/components/ew_blocking_loader.dart';
import 'package:eagle_wind_starter/components/ew_checkbox.dart';
import 'package:eagle_wind_starter/modules/showcase/showcase_section.dart';
import 'package:eagle_wind_starter/themes/themes.dart';
import 'package:material_ui/material_ui.dart';

class ComponentShowcase extends StatefulWidget {
  const ComponentShowcase({super.key});

  @override
  State<ComponentShowcase> createState() => _ComponentShowcaseState();
}

class _ComponentShowcaseState extends State<ComponentShowcase> {
  final _nameController = TextEditingController();
  final _notesController = TextEditingController();
  bool _boxChecked = false;
  bool _lineChecked = true;
  bool _switchEnabled = true;
  bool _listSwitchEnabled = false;
  bool _badgeVisible = true;
  bool _filterVisible = true;
  String _selectedOption = 'Forest';
  int _retryCount = 0;

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalette.white,
      appBar: const EWAppBar(title: 'Component Showcase'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ShowcaseSection(
              title: 'Buttons',
              child: Column(
                children: [
                  EWButton(
                    text: 'Primary action',
                    onPressed: () => _showMessage('Primary button pressed'),
                    leadingIcon: Icons.check,
                  ),
                  const SizedBox(height: 12),
                  EWButton(
                    text: 'Secondary action',
                    onPressed: () => _showMessage('Secondary button pressed'),
                    backgroundColor: ColorPalette.secondary,
                  ),
                  const SizedBox(height: 12),
                  const EWButton(text: 'Disabled action', onPressed: null),
                ],
              ),
            ),
            ShowcaseSection(
              title: 'Inputs',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  EWTextField(
                    controller: _nameController,
                    label: 'Name',
                    hintText: 'Type your name',
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 16),
                  EWTextField(
                    controller: _notesController,
                    label: 'Notes',
                    hintText: 'Add a few notes',
                    minLines: 2,
                    maxLines: 4,
                    maxLength: 120,
                    showCounter: true,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Hello, ${_nameController.text.isEmpty ? 'there' : _nameController.text}!',
                    style: EWTextStyles.regular,
                  ),
                  const SizedBox(height: 16),
                  MobCheckbox.box(
                    key: const ValueKey('showcase-box-checkbox'),
                    value: _boxChecked,
                    onChanged: (value) =>
                        setState(() => _boxChecked = value ?? false),
                  ),
                  MobCheckbox.line(
                    key: const ValueKey('showcase-line-checkbox'),
                    value: _lineChecked,
                    text: 'Receive product updates',
                    onChanged: (value) =>
                        setState(() => _lineChecked = value ?? false),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Enable notifications',
                          style: EWTextStyles.regular,
                        ),
                      ),
                      EWSwitch(
                        value: _switchEnabled,
                        onChanged: (value) =>
                            setState(() => _switchEnabled = value),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  EWDropdown<String>(
                    label: 'Choose a theme',
                    value: _selectedOption,
                    items: const ['Forest', 'Meadow', 'Stone'],
                    itemLabelBuilder: (item) => item,
                    onChanged: (value) =>
                        setState(() => _selectedOption = value),
                  ),
                ],
              ),
            ),
            ShowcaseSection(
              title: 'Chips & badges',
              child: Wrap(
                spacing: 10,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (_filterVisible)
                    EWChip.filter(
                      text: 'Featured',
                      backgroundColor: ColorPalette.primary,
                      leadingIcon: const Icon(
                        Icons.star,
                        color: ColorPalette.white,
                        size: 16,
                      ),
                      trailingIcon: const Icon(
                        Icons.close,
                        color: ColorPalette.white,
                        size: 16,
                      ),
                      onSelected: () =>
                          _showMessage('Featured filter selected'),
                      onDeleted: () => setState(() => _filterVisible = false),
                    ),
                  EWChip.status(
                    text: 'Available',
                    backgroundColor: ColorPalette.success,
                  ),
                  EWChip.status(
                    text: 'Pending',
                    backgroundColor: ColorPalette.warning,
                    borderRadius: 4,
                    borderColor: ColorPalette.accent,
                  ),
                  SizedBox(
                    width: 140,
                    child: EWChip.statusSlab(
                      text: 'In progress',
                      backgroundColor: ColorPalette.info,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _badgeVisible = !_badgeVisible),
                    child: EWBadge(
                      icon: const Icon(
                        Icons.notifications_outlined,
                        size: 30,
                        color: ColorPalette.primary,
                      ),
                      showBadge: _badgeVisible,
                    ),
                  ),
                  const EWBadge(
                    icon: Icon(
                      Icons.mail_outline,
                      size: 30,
                      color: ColorPalette.primary,
                    ),
                    showBadge: true,
                    showBorder: false,
                    badgePadding: 2,
                  ),
                ],
              ),
            ),
            ShowcaseSection(
              title: 'Lists & profile',
              child: Column(
                children: [
                  EWProfileImageCircle(initials: 'EW'),
                  const SizedBox(height: 12),
                  EWProfileImageCircle(
                    initials: 'A',
                    size: 40,
                    backgroundColor: ColorPalette.primary.shade100,
                  ),
                  const SizedBox(height: 12),
                  EWSingleLineItem(
                    icon: Icons.settings_outlined,
                    label: 'Settings',
                    onTap: () => _showMessage('Settings selected'),
                  ),
                  EWDoubleLineItem(
                    icon: Icons.person_outline,
                    description: 'Account',
                    subtext: 'Manage your profile',
                    onTap: () => _showMessage('Account selected'),
                  ),
                  EWDoubleLineItem(
                    icon: Icons.notifications_outlined,
                    description: 'Alerts',
                    subtext: 'Receive important updates',
                    trailingSwitch: EWSwitch(
                      value: _listSwitchEnabled,
                      onChanged: (value) =>
                          setState(() => _listSwitchEnabled = value),
                    ),
                  ),
                ],
              ),
            ),
            ShowcaseSection(
              title: 'Loading & states',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      EWLoader.circular(),
                      const SizedBox(width: 20),
                      Expanded(child: EWLoader.linear(value: 0.65)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  EWLoader.dots(),
                  const SizedBox(height: 16),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border.all(color: ColorPalette.border),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: SizedBox(
                      height: 210,
                      width: double.infinity,
                      child: EWEmptyStateView(
                        title: 'Nothing here yet',
                        message:
                            'New items will appear here when they are added.',
                        buttonText: 'Explore',
                        onButtonPress: () => _showMessage('Explore selected'),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  EWErrorView(
                    title: 'Unable to load items',
                    message: _retryCount == 0
                        ? 'Check your connection and try again.'
                        : 'Retry tapped ($_retryCount). Please try again later.',
                    onRetry: () => setState(() => _retryCount++),
                  ),
                ],
              ),
            ),
            ShowcaseSection(
              title: 'Dialogs, sheets & snackbars',
              child: Column(
                children: [
                  EWButton(
                    text: 'Show alert dialog',
                    onPressed: () => _showAlertDialog(context),
                  ),
                  const SizedBox(height: 12),
                  EWButton(
                    text: 'Show dialog',
                    onPressed: () => _showDialog(context),
                    backgroundColor: ColorPalette.secondary,
                  ),
                  const SizedBox(height: 12),
                  EWButton(
                    text: 'Show bottom sheet',
                    onPressed: () => _showBottomSheet(context),
                  ),
                  const SizedBox(height: 12),
                  EWButton(
                    text: 'Show snackbar',
                    onPressed: () => EWSnackBar(
                      text: 'Your changes have been saved.',
                      actionLabel: 'UNDO',
                      actionOnPressed: () => _showMessage('Undo selected'),
                    ).show(context),
                    backgroundColor: ColorPalette.gunmetal,
                  ),
                  const SizedBox(height: 12),
                  EWButton(
                    text: 'Show error snackbar',
                    onPressed: () => EWSnackBar(
                      text: 'Something went wrong.',
                      type: SnackBarType.error,
                    ).show(context),
                    backgroundColor: ColorPalette.error,
                  ),
                  const SizedBox(height: 12),
                  EWButton(
                    text: 'Show blocking loader',
                    onPressed: () => _showBlockingLoader(context, dialog: true),
                    backgroundColor: ColorPalette.secondary,
                  ),
                  const SizedBox(height: 12),
                  EWButton(
                    text: 'Show classic loader',
                    onPressed: () =>
                        _showBlockingLoader(context, dialog: false),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _showAlertDialog(BuildContext context) {
    return EWAlertDialog(
      title: 'Changes saved',
      message: 'Your preferences have been updated successfully.',
      icon: Icons.check_circle_outline,
      iconColor: ColorPalette.success,
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Done'),
        ),
      ],
    ).show(context: context);
  }

  Future<void> _showDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => MobDialog(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('A simple dialog', style: EWTextStyles.headline3),
              const SizedBox(height: 8),
              Text(
                'This dialog is built with the reusable MobDialog component.',
                style: EWTextStyles.regular,
              ),
              const SizedBox(height: 20),
              EWButton(
                text: 'Close',
                onPressed: () => Navigator.of(dialogContext).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showBottomSheet(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: ColorPalette.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Bottom sheet', style: EWTextStyles.headline3),
            const SizedBox(height: 8),
            Text(
              'A lightweight surface for secondary actions.',
              style: EWTextStyles.regular,
            ),
            const SizedBox(height: 20),
            EWButton(
              text: 'Close',
              onPressed: () => Navigator.of(sheetContext).pop(),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showBlockingLoader(
    BuildContext context, {
    required bool dialog,
  }) async {
    final navigator = Navigator.of(context, rootNavigator: true);
    final loader = showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => dialog
          ? MobBlockingLoader.dialog(canPop: true)
          : MobBlockingLoader.classic(),
    );
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (navigator.mounted) navigator.pop();
    await loader;
  }
}
