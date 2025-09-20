
import 'package:flutter/material.dart';

class FormattedText extends StatelessWidget {
  final String text;
  final bool isUser;

  const FormattedText({
    required this.text,
    required this.isUser,
  });

  List<TextSpan> _parseText(String text) {
    final List<TextSpan> spans = [];
    final RegExp boldPattern = RegExp(r'\*\*(.*?)\*\*');

    int lastEnd = 0;

    for (final Match match in boldPattern.allMatches(text)) {
      // Add text before the match
      if (match.start > lastEnd) {
        spans.add(TextSpan(
          text: text.substring(lastEnd, match.start),
          style: TextStyle(
            color: isUser ? Colors.white : const Color(0xFF1A1A1A),
            fontSize: 16,
            fontWeight: FontWeight.w400,
            height: 1.4,
            letterSpacing: 0.2,
          ),
        ));
      }

      // Add the bold text
      spans.add(TextSpan(
        text: match.group(1),
        style: TextStyle(
          color: isUser ? Colors.white : const Color(0xFF1A1A1A),
          fontSize: 16,
          fontWeight: FontWeight.w700,
          height: 1.4,
          letterSpacing: 0.2,
        ),
      ));

      lastEnd = match.end;
    }

    // Add remaining text
    if (lastEnd < text.length) {
      spans.add(TextSpan(
        text: text.substring(lastEnd),
        style: TextStyle(
          color: isUser ? Colors.white : const Color(0xFF1A1A1A),
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 1.4,
          letterSpacing: 0.2,
        ),
      ));
    }

    return spans;
  }

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: _parseText(text),
      ),
    );
  }
}