import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../tokens/colors.dart';
import '../tokens/layout.dart';
import '../tokens/typography.dart';

class WmCodeInput extends StatefulWidget {
  const WmCodeInput({
    super.key,
    this.length = 6,
    this.hasError = false,
    this.errorText,
    this.onChanged,
    this.onCompleted,
    this.semanticLabel = 'One-time code',
  });

  final int length;
  final bool hasError;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final String semanticLabel;

  @override
  State<WmCodeInput> createState() => _WmCodeInputState();
}

class _WmCodeInputState extends State<WmCodeInput> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    widget.onChanged?.call(value);
    if (value.length == widget.length) widget.onCompleted?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.wm;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          textField: true,
          label: widget.semanticLabel,
          value: '${_controller.text.length} of ${widget.length} digits entered',
          onTap: _focus.requestFocus,
          excludeSemantics: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _focus.requestFocus,
            child: Stack(
              children: [
                ListenableBuilder(
                  listenable: Listenable.merge([_controller, _focus]),
                  builder: (context, _) => Row(
                    children: [
                      for (var i = 0; i < widget.length; i++) ...[
                        if (i > 0) const SizedBox(width: WmSpace.sm),
                        Expanded(child: _Box(index: i, state: this)),
                      ],
                    ],
                  ),
                ),
                Positioned.fill(
                  child: Opacity(
                    opacity: 0,
                    child: TextField(
                      controller: _controller,
                      focusNode: _focus,
                      keyboardType: TextInputType.number,
                      autofillHints: const [AutofillHints.oneTimeCode],
                      enableInteractiveSelection: false,
                      showCursor: false,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(widget.length),
                      ],
                      onChanged: _onChanged,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (widget.errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: WmSpace.sm),
            child: Text(
              widget.errorText!,
              style: WmText.caption.copyWith(color: c.error),
            ),
          ),
      ],
    );
  }
}

class _Box extends StatelessWidget {
  const _Box({required this.index, required this.state});

  final int index;
  final _WmCodeInputState state;

  @override
  Widget build(BuildContext context) {
    final c = context.wm;
    final text = state._controller.text;
    final digit = index < text.length ? text[index] : '';
    final active = state._focus.hasFocus &&
        index == text.length.clamp(0, state.widget.length - 1);

    final Color border;
    if (state.widget.hasError) {
      border = c.error;
    } else if (active) {
      border = c.primary;
    } else {
      border = c.borderStrong;
    }

    return Container(
      constraints: const BoxConstraints(minHeight: 56),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: state.widget.hasError ? c.errorBg : c.surface,
        borderRadius: BorderRadius.circular(WmRadius.input),
        border: Border.all(color: border, width: active ? 2 : 1.5),
      ),
      child: Text(
        digit,
        style: WmText.heading.copyWith(
          color: c.textPrimary,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}
