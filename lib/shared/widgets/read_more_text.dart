import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:slyce/shared/app_colors.dart';

class ReadMoreText extends StatefulWidget {

  final String text;
  final int trimLines;
  final TextStyle? style;
  final TextStyle? linkStyle;

  const new({
    super.key,
    required this.text,
    this.trimLines = 3,
    this.style,
    this.linkStyle,
  });

  @override
  State<ReadMoreText> createState() => _ReadMoreTextState();
}

class _ReadMoreTextState extends State<ReadMoreText> {
  bool _isExpanded = false;
  late final TapGestureRecognizer _tapRecognizer;

  @override
  void initState() {
    super.initState();
    _tapRecognizer = TapGestureRecognizer()..onTap = _toggleExpanded;
  }

  @override
  void dispose() {
    _tapRecognizer.dispose();
    super.dispose();
  }

  void _toggleExpanded() {
    setState(() => _isExpanded = !_isExpanded);
  }

  String _getTrimmedText(
    double maxWidth,
    TextDirection textDirection,
    TextStyle textStyle,
    TextStyle linkStyle,
    String suffix,
  ) {
    int low = 0;
    int high = widget.text.length;
    int bestEnd = 0;

    final painter = TextPainter(textDirection: textDirection);

    while (low <= high) {
      final mid = (low + high) ~/ 2;
      final candidate = widget.text.substring(0, mid).trimRight();

      painter.text = TextSpan(
        text: candidate,
        style: textStyle,
        children: [
          TextSpan(text: suffix, style: linkStyle),
        ],
      );
      painter.maxLines = widget.trimLines;
      painter.layout(maxWidth: maxWidth);

      if (!painter.didExceedMaxLines) {
        bestEnd = mid;
        low = mid + 1;
      } else {
        high = mid - 1;
      }
    }

    painter.dispose();
    return widget.text.substring(0, bestEnd).trimRight();
  }

  @override
  Widget build(BuildContext context) {
    final defaultTextStyle = widget.style ??
        const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: AppColors.outlineGrey,
          height: 1.2,
        );

    final defaultLinkStyle = widget.linkStyle ??
        const TextStyle(
          color: Colors.green,
          fontWeight: FontWeight.bold,
        );

    return LayoutBuilder(
      builder: (context, constraints) {
        final textDirection = Directionality.of(context);

        final fullPainter = TextPainter(
          text: TextSpan(text: widget.text, style: defaultTextStyle),
          maxLines: widget.trimLines,
          textDirection: textDirection,
        )..layout(maxWidth: constraints.maxWidth);

        final isOverflowing = fullPainter.didExceedMaxLines;
        fullPainter.dispose();

        if (!isOverflowing) {
          return Text(widget.text, style: defaultTextStyle);
        }

        final linkLabel = _isExpanded ? ' Read Less' : '... Read More';
        final displayText = _isExpanded
            ? widget.text
            : _getTrimmedText(
                constraints.maxWidth,
                textDirection,
                defaultTextStyle,
                defaultLinkStyle,
                linkLabel,
              );

        return GestureDetector(
          onTap: _toggleExpanded,
          child: RichText(
            textHeightBehavior: TextHeightBehavior(
              applyHeightToLastDescent: false,
              applyHeightToFirstAscent: false
            ),
            text: TextSpan(
              text: displayText,
              style: defaultTextStyle,
              children: [
                TextSpan(
                  text: linkLabel,
                  style: defaultLinkStyle,
                  recognizer: _tapRecognizer,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}