import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';

/// Labelled input in the mockup's style: white rounded box, orange border
/// while focused, optional leading icon / "+62"-style prefix, trailing
/// widget, password visibility toggle and helper line.
class AuthTextField extends StatefulWidget {
  final String label;
  final Widget? labelTrailing;
  final String? initialValue;
  final String? hint;
  final IconData? prefixIcon;
  final String? prefixText;
  final Widget? suffix;
  final bool obscurable;
  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final double height;
  final double radius;
  final double letterSpacing;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final String? helperText;
  final Color helperColor;
  final ValueChanged<String>? onChanged;

  const AuthTextField({
    super.key,
    required this.label,
    this.labelTrailing,
    this.initialValue,
    this.hint,
    this.prefixIcon,
    this.prefixText,
    this.suffix,
    this.obscurable = false,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.height = 52,
    this.radius = 14,
    this.letterSpacing = 0,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.helperText,
    this.helperColor = AppColors.textMuted,
    this.onChanged,
  });

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.initialValue);
  final FocusNode _focusNode = FocusNode();
  late bool _obscured = widget.obscurable || widget.obscureText;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_onFocusChanged)
      ..dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onFocusChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final focused = _focusNode.hasFocus && widget.enabled;
    final hasTrailing = widget.suffix != null || widget.obscurable;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                widget.label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
            ),
            if (widget.labelTrailing != null) widget.labelTrailing!,
          ],
        ),
        Container(
          height: widget.height,
          clipBehavior: Clip.antiAlias,
          padding: EdgeInsets.only(
            left: widget.prefixText != null ? 0 : 14,
            right: hasTrailing ? 6 : 14,
          ),
          decoration: BoxDecoration(
            color: widget.enabled ? AppColors.surface : AppColors.disabledFill,
            borderRadius: BorderRadius.circular(widget.radius),
            border: Border.all(
              color: focused ? AppColors.primary : AppColors.border,
              width: focused ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              if (widget.prefixText != null) ...[
                Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: const BoxDecoration(
                    color: AppColors.prefixFill,
                    border: Border(right: BorderSide(color: AppColors.border)),
                  ),
                  child: Text(
                    widget.prefixText!,
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
              ],
              if (widget.prefixIcon != null) ...[
                Icon(widget.prefixIcon, size: 18, color: AppColors.textMuted),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  enabled: widget.enabled,
                  readOnly: widget.readOnly,
                  obscureText: _obscured,
                  keyboardType: widget.keyboardType,
                  textInputAction: widget.textInputAction,
                  inputFormatters: widget.inputFormatters,
                  onChanged: widget.onChanged,
                  cursorColor: AppColors.primary,
                  style: TextStyle(
                    fontSize: 15,
                    letterSpacing: widget.letterSpacing,
                    color: AppColors.ink,
                  ),
                  decoration: InputDecoration.collapsed(
                    hintText: widget.hint,
                    hintStyle: const TextStyle(color: AppColors.textSubtle),
                  ),
                ),
              ),
              if (widget.suffix != null) ...[
                const SizedBox(width: 8),
                widget.suffix!,
              ],
              if (widget.obscurable)
                IconButton(
                  onPressed: widget.enabled
                      ? () => setState(() => _obscured = !_obscured)
                      : null,
                  tooltip:
                      _obscured ? 'Tampilkan password' : 'Sembunyikan password',
                  iconSize: 18,
                  color: AppColors.textMuted,
                  icon: Icon(
                    _obscured
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
            ],
          ),
        ),
        if (widget.helperText != null)
          Text(
            widget.helperText!,
            style: TextStyle(fontSize: 12, color: widget.helperColor),
          ),
      ],
    );
  }
}

/// Non-editable box in the same style as [AuthTextField] (date, dealer,
/// dropdown triggers).
class AuthValueBox extends StatelessWidget {
  final String label;
  final Widget child;
  final VoidCallback? onTap;
  final double height;

  const AuthValueBox({
    super.key,
    required this.label,
    required this.child,
    this.onTap,
    this.height = 48,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          ),
        ),
        Material(
          color: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: AppColors.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Container(
              height: height,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment.centerLeft,
              child: DefaultTextStyle.merge(
                style: const TextStyle(fontSize: 15, color: AppColors.ink),
                child: child,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
