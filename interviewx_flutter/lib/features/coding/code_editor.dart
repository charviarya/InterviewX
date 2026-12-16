import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../design_system/app_theme.dart';

const codeFontFamily = 'monospace';
const codeFontFallback = ['Consolas', 'Menlo', 'Roboto Mono', 'Courier New'];
const _fontSize = 13.0;
const _lineHeight = 1.5;

TextStyle codeStyle(BuildContext context, {Color? color}) => TextStyle(
      fontFamily: codeFontFamily,
      fontFamilyFallback: codeFontFallback,
      fontSize: _fontSize,
      height: _lineHeight,
      color: color ?? context.colors.onSurface,
    );

/// A plain code editor: monospace text, line numbers, the Tab key inserts
/// spaces and long lines scroll sideways. It has no syntax highlighting.
/// Press Escape and then Tab to move keyboard focus out of the editor.
class CodeEditor extends StatefulWidget {
  final TextEditingController controller;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final double minHeight;
  final double maxHeight;

  const CodeEditor({
    super.key,
    required this.controller,
    this.enabled = true,
    this.onChanged,
    this.minHeight = 320,
    this.maxHeight = 520,
  });

  @override
  State<CodeEditor> createState() => _CodeEditorState();
}

class _CodeEditorState extends State<CodeEditor> {
  bool _tabLeaves = false;

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      _tabLeaves = true;
      return KeyEventResult.ignored;
    }
    if (event.logicalKey != LogicalKeyboardKey.tab) {
      _tabLeaves = false;
      return KeyEventResult.ignored;
    }
    if (_tabLeaves || HardwareKeyboard.instance.isShiftPressed || !widget.enabled) {
      _tabLeaves = false;
      return KeyEventResult.ignored;
    }
    final c = widget.controller;
    final sel = c.selection;
    if (!sel.isValid) return KeyEventResult.ignored;
    const spaces = '    ';
    final text = c.text.replaceRange(sel.start, sel.end, spaces);
    c.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: sel.start + spaces.length),
    );
    widget.onChanged?.call(text);
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final style = codeStyle(context);
    // The field is at least as tall as the editor box, so a click anywhere in
    // the box (not only on a line of text) focuses it.
    final fillLines = math.max(1, ((widget.minHeight - 24) / (_fontSize * _lineHeight)).floor());
    final muted = codeStyle(context, color: context.colors.onSurfaceVariant);
    final charWidth = (TextPainter(
      text: TextSpan(text: 'MMMMMMMMMM', style: style),
      textDirection: TextDirection.ltr,
    )..layout())
            .width /
        10;

    return Container(
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerHighest.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: context.colors.outlineVariant),
      ),
      constraints: BoxConstraints(minHeight: widget.minHeight, maxHeight: widget.maxHeight),
      child: ListenableBuilder(
        listenable: widget.controller,
        builder: (context, _) {
          final lines = widget.controller.text.split('\n');
          final longest = lines.fold<int>(0, (m, l) => math.max(m, l.length));
          final digits = lines.length.toString().length;
          final gutterWidth = math.max(36.0, digits * charWidth + 20);
          return LayoutBuilder(builder: (context, box) {
            final textWidth =
                math.max(box.maxWidth - gutterWidth, (longest + 6) * charWidth + 16);
            return SingleChildScrollView(
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  width: gutterWidth,
                  padding: const EdgeInsets.fromLTRB(0, 12, 8, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (var i = 1; i <= lines.length; i++)
                        Text('$i', style: muted, semanticsLabel: ''),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(
                      width: textWidth,
                      child: Focus(
                        onKeyEvent: _onKey,
                        child: TextField(
                          controller: widget.controller,
                          enabled: widget.enabled,
                          onChanged: widget.onChanged,
                          maxLines: null,
                          minLines: fillLines,
                          style: style,
                          cursorWidth: 1.5,
                          keyboardType: TextInputType.multiline,
                          autocorrect: false,
                          enableSuggestions: false,
                          smartDashesType: SmartDashesType.disabled,
                          smartQuotesType: SmartQuotesType.disabled,
                          decoration: const InputDecoration(
                            isCollapsed: true,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            filled: false,
                            contentPadding: EdgeInsets.fromLTRB(4, 12, 8, 12),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ]),
            );
          });
        },
      ),
    );
  }
}
