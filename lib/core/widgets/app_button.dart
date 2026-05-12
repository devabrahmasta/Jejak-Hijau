



import 'package:flutter/material.dart';


enum AppButtonVariant { filled, outlined, text }


class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.semanticLabel,
    this.variant = AppButtonVariant.filled,
    this.isLoading = false,
    this.icon,
    this.color,
    this.textColor,
    this.width,
    this.height = 52,
  });


  final String label;


  final VoidCallback? onPressed;



  final String semanticLabel;


  final AppButtonVariant variant;


  final bool isLoading;


  final Widget? icon;


  final Color? color;


  final Color? textColor;


  final double? width;


  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;


    Widget labelWidget = Semantics(
      label: semanticLabel,
      button: true,
      child: _buildButtonChild(theme),
    );


    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: _buildButton(context, cs, labelWidget),
    );
  }

  Widget _buildButtonChild(ThemeData theme) {
    if (isLoading) {
      return SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: variant == AppButtonVariant.filled
              ? theme.colorScheme.onPrimary
              : theme.colorScheme.primary,
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon!,
          const SizedBox(width: 8),
          Text(label),
        ],
      );
    }

    return Text(label);
  }

  Widget _buildButton(
    BuildContext context,
    ColorScheme cs,
    Widget child,
  ) {
    final effectiveOnPressed = isLoading ? null : onPressed;

    return switch (variant) {
      AppButtonVariant.filled => ElevatedButton(
          onPressed: effectiveOnPressed,
          style: color != null
              ? ElevatedButton.styleFrom(
                  backgroundColor: color,
                  foregroundColor: textColor,
                )
              : null,
          child: child,
        ),
      AppButtonVariant.outlined => OutlinedButton(
          onPressed: effectiveOnPressed,
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: color ?? cs.primary),
            foregroundColor: color ?? cs.primary,
          ),
          child: child,
        ),
      AppButtonVariant.text => TextButton(
          onPressed: effectiveOnPressed,
          style: TextButton.styleFrom(
            foregroundColor: color ?? cs.primary,
          ),
          child: child,
        ),
    };
  }
}


class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    this.color,
    this.size = 48,
  });

  final Widget icon;
  final VoidCallback? onPressed;
  final String semanticLabel;
  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      button: true,
      child: SizedBox(
        width: size,
        height: size,
        child: IconButton(
          icon: icon,
          onPressed: onPressed,
          color: color,
          tooltip: semanticLabel,
        ),
      ),
    );
  }
}
