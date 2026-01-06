import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:assignment/helper/texthelper.dart';

class ScreenC extends StatefulWidget {
  const ScreenC({super.key});

  @override
  State<ScreenC> createState() => _ScreenCState();
}

class _ScreenCState extends State<ScreenC> {
  final TextEditingController phraseController = TextEditingController();
  final TextEditingController hashtagController = TextEditingController();

  final Set<String> _autoHashtags = {};
  final Set<String> _manualHashtags = {};

  @override
  void initState() {
    super.initState();
    phraseController.addListener(_extractHashtags);
  }

  void _extractHashtags() {
    final regex = RegExp(r'#\w+');

    // Recompute hashtags from phrase
    final extracted = regex
        .allMatches(phraseController.text)
        .map((e) => e.group(0)!)
        .toSet();

    _autoHashtags
      ..clear()
      ..addAll(extracted);

    final allHashtags = {..._autoHashtags, ..._manualHashtags};

    hashtagController.value = TextEditingValue(
      text: allHashtags.join(' '),
      selection: TextSelection.collapsed(offset: allHashtags.join(' ').length),
    );

    setState(() {});
  }

  void _onHashtagChanged(String value) {
    _manualHashtags
      ..clear()
      ..addAll(
        value
            .split(RegExp(r'\s+'))
            .where((e) => e.startsWith('#') && e.length > 1),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          'Screen C',
          style: TextStyle(
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.deepOrangeAccent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Phrase', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(border: Border.all()),
              child: highlightText(phraseController.text),
            ),
            SizedBox(height: 20),
            TextField(
              controller: phraseController,
              style: const TextStyle(color: Colors.white, fontSize: 16),

              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.deepOrangeAccent),
                ),
                labelText: "Type phrase here",
                labelStyle: TextStyle(color: Colors.white),
                hintText: 'Type phrase here',
              ),
            ),
            const SizedBox(height: 16),
            
            TextField(
              
              style: const TextStyle(color: Colors.white, fontSize: 16),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Hashtags",
                labelStyle: TextStyle(color: Colors.white),
                hintText: 'Hashtags',
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.deepOrangeAccent),
                ),
              ),
              controller: hashtagController,
              onChanged: _onHashtagChanged,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                context.go(
                  '/screenb',
                  extra: {
                    'phrase': phraseController.text,
                    'hashtags': {..._autoHashtags, ..._manualHashtags}.toList(),
                  },
                );
              },
              child: const Text(
                'Submit',
                style: TextStyle(
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
