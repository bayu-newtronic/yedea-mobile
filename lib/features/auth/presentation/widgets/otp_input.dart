import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:yadea_mobile/core/theme/app_colors.dart';

/// Six single-digit boxes. Typing moves to the next box, deleting moves back.
/// Filled boxes get an orange border, the focused box a dark one.
class OtpInput extends StatefulWidget {
  final int length;
  final List<String> initialDigits;
  final ValueChanged<String>? onChanged;

  const OtpInput({
    super.key,
    this.length = 6,
    this.initialDigits = const [],
    this.onChanged,
  });

  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  late final List<TextEditingController> _controllers = List.generate(
    widget.length,
    (i) => TextEditingController(
      text: i < widget.initialDigits.length ? widget.initialDigits[i] : '',
    ),
  );
  late final List<FocusNode> _focusNodes = List.generate(
    widget.length,
    (_) => FocusNode()..addListener(_refresh),
  );

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _refresh() => setState(() {});

  void _onChanged(int index, String value) {
    if (value.isNotEmpty && index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    setState(() {});
    widget.onChanged?.call(_controllers.map((c) => c.text).join());
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        for (var i = 0; i < widget.length; i++) Expanded(child: _box(i)),
      ],
    );
  }

  Widget _box(int i) {
    final focused = _focusNodes[i].hasFocus;
    final filled = _controllers[i].text.isNotEmpty;
    final BorderSide side;
    if (focused) {
      side = const BorderSide(color: AppColors.ink, width: 2);
    } else if (filled) {
      side = const BorderSide(color: AppColors.primary, width: 1.5);
    } else {
      side = const BorderSide(color: AppColors.border);
    }

    return Container(
      height: 56,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.fromBorderSide(side),
      ),
      child: Semantics(
        label: 'Digit ${i + 1}',
        child: TextField(
          controller: _controllers[i],
          focusNode: _focusNodes[i],
          onChanged: (v) => _onChanged(i, v),
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          cursorColor: AppColors.primary,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          ),
          decoration: const InputDecoration.collapsed(hintText: null)
              .copyWith(counterText: ''),
        ),
      ),
    );
  }
}
