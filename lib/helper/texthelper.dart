import 'package:flutter/material.dart';

Widget highlightText(String text) {
final regex = RegExp(r'#\w+');
final spans = <TextSpan>[];
int start = 0;


for (final match in regex.allMatches(text)) {
if (match.start > start) {
spans.add(TextSpan(text: text.substring(start, match.start)));
}
spans.add(TextSpan(
text: match.group(0),
style: const TextStyle(color: Colors.deepOrangeAccent),
));
start = match.end;
}


if (start < text.length) {
spans.add(TextSpan(text: text.substring(start)));
}


return RichText(
text: TextSpan(
style: const TextStyle(color: Colors.white, fontSize: 16),
children: spans,
),
);
}