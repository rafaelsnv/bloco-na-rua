import "package:bloco_na_rua/ui/core/tokens/app_spacing.dart";
import "package:bloco_na_rua/ui/core/widgets/buttons/app_button.dart";
import "package:bloco_na_rua/ui/core/widgets/inputs/app_text_field.dart";
import "package:flutter/material.dart";

/// Static helper class for themed confirm and alert dialogs.
///
/// Does NOT extend StatelessWidget — this is a pure utility class.
class AppDialog {
  AppDialog._();

  /// Shows a two-button confirm dialog.
  ///
  /// Returns `true` if the user taps confirm,
  /// `false` if the user taps cancel,
  /// or `null` if the dialog is dismissed (back button or tap outside).
  ///
  /// [confirmLabel] and [cancelLabel] are required — the dialog owns no
  /// wording, the caller does (L8).
  ///
  /// [isDestructive] paints the confirm button in the error variant.
  static Future<bool?> confirm(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmLabel,
    required String cancelLabel,
    bool isDestructive = false,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return showDialog<bool>(
      context: context,
      barrierColor: colorScheme.scrim.withValues(alpha: 0.54),
      builder: (_) => _ConfirmDialogContent(
        title: title,
        message: message,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        isDestructive: isDestructive,
      ),
    );
  }

  /// Shows a text prompt dialog.
  ///
  /// Returns the submitted text, or `null` when cancelled or dismissed.
  static Future<String?> prompt(
    BuildContext context, {
    required String title,
    String? message,
    String? initialValue,
    String? hint,
    String? label,
    required String confirmLabel,
    required String cancelLabel,
    String? Function(String?)? validator,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return showDialog<String>(
      context: context,
      barrierColor: colorScheme.scrim.withValues(alpha: 0.54),
      builder: (_) => _PromptDialogContent(
        title: title,
        message: message,
        initialValue: initialValue,
        hint: hint,
        label: label,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        validator: validator,
      ),
    );
  }

  /// Shows a single-button alert dialog.
  ///
  /// Returns `void` after the user dismisses the dialog.
  ///
  /// [okLabel] defaults to "OK", which reads the same in pt-BR and en.
  ///
  /// [icon] is optional; when provided it appears above the title.
  static Future<void> alert(
    BuildContext context, {
    required String title,
    required String message,
    String okLabel = "OK",
    IconData? icon,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return showDialog<void>(
      context: context,
      barrierColor: colorScheme.scrim.withValues(alpha: 0.54),
      builder: (_) => _AlertDialogContent(
        title: title,
        message: message,
        okLabel: okLabel,
        icon: icon,
      ),
    ).then((_) {});
  }
}

class _ConfirmDialogContent extends StatelessWidget {
  const _ConfirmDialogContent({
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.cancelLabel,
    required this.isDestructive,
  });

  final String title;
  final String message;
  final String confirmLabel;
  final String cancelLabel;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return AlertDialog(
      // Shape, elevation and surface come from the theme's dialogTheme;
      // only the ink of the text is pinned here, straight from the scheme.
      backgroundColor: colorScheme.surface,
      title: Text(title, style: TextStyle(color: colorScheme.onSurface)),
      content: Text(
        message,
        style: TextStyle(color: colorScheme.onSurfaceVariant),
      ),
      actions: [
        // No colour override: the cancel button inherits the theme's
        // textButtonTheme (brand ink), like every other text button.
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(cancelLabel),
        ),
        // The destructive variant lives in the shared button, so its fill and
        // its ink stay a matched pair (the scheme's dark-mode error red is
        // too light for the button's white ink).
        AppButton(
          label: confirmLabel,
          variant: isDestructive
              ? AppButtonVariant.error
              : AppButtonVariant.accent,
          onPressed: () => Navigator.of(context).pop(true),
        ),
      ],
    );
  }
}

class _PromptDialogContent extends StatefulWidget {
  const _PromptDialogContent({
    required this.title,
    required this.message,
    required this.initialValue,
    required this.hint,
    required this.label,
    required this.confirmLabel,
    required this.cancelLabel,
    required this.validator,
  });

  final String title;
  final String? message;
  final String? initialValue;
  final String? hint;
  final String? label;
  final String confirmLabel;
  final String cancelLabel;
  final String? Function(String?)? validator;

  @override
  State<_PromptDialogContent> createState() => _PromptDialogContentState();
}

class _PromptDialogContentState extends State<_PromptDialogContent> {
  late final TextEditingController _controller;

  /// Error painted under the field, from the caller's validator.
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    // The error only appears once the value looks like an e-mail attempt,
    // so a half-typed address does not shout at the user.
    final looksLikeEmail = value.contains('@');
    final error = looksLikeEmail ? widget.validator?.call(value) : null;
    if (error != _errorText) setState(() => _errorText = error);
  }

  void _submit() {
    // The value always comes back, valid or not: the caller decides what
    // an invalid entry means.
    Navigator.of(context).pop(_controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return AlertDialog(
      backgroundColor: colorScheme.surface,
      title: Text(widget.title, style: TextStyle(color: colorScheme.onSurface)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppTextField(
            key: const Key('app_text_field_prompt'),
            label: widget.label,
            hint: widget.hint,
            controller: _controller,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            autofocus: true,
            onChanged: _onChanged,
            onSubmitted: (_) => _submit(),
            errorText: _errorText,
          ),
          if (widget.message != null) ...[
            const SizedBox(height: Spacing.space_sm),
            Text(
              widget.message!,
              style: TextStyle(color: colorScheme.onSurfaceVariant),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(widget.cancelLabel),
        ),
        AppButton(
          label: widget.confirmLabel,
          variant: AppButtonVariant.accent,
          onPressed: _submit,
        ),
      ],
    );
  }
}

class _AlertDialogContent extends StatelessWidget {
  const _AlertDialogContent({
    required this.title,
    required this.message,
    required this.okLabel,
    this.icon,
  });

  final String title;
  final String message;
  final String okLabel;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return AlertDialog(
      backgroundColor: colorScheme.surface,
      icon: icon != null
          ? Icon(
              icon,
              size: AppIconSizes.displayXLarge,
              color: colorScheme.primary,
            )
          : null,
      title: Text(title, style: TextStyle(color: colorScheme.onSurface)),
      content: Text(
        message,
        style: TextStyle(color: colorScheme.onSurfaceVariant),
      ),
      actions: [
        AppButton(
          label: okLabel,
          variant: AppButtonVariant.accent,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
