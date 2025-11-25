import 'package:flutter/material.dart';
import 'preview_screen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final _textController = TextEditingController();
  double _fontSize = 16;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Text previewer')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 16),
            TextField(
              controller: _textController,
              decoration: const InputDecoration(
                labelText: 'Text',
                hintText: 'Enter some text',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text('Font size: ${_fontSize.toInt()}'),
                Expanded(
                  child: Slider(
                    min: 12,
                    max: 48,
                    value: _fontSize,
                    onChanged: (value) {
                      setState(() {
                        _fontSize = value;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PreviewScreen(
                      text: _textController.text,
                      fontSize: _fontSize,
                    ),
                  ),
                );

                if (!context.mounted) return;

                String message;
                if (result == 'ok') {
                  message = 'Cool!';
                } else if (result == 'cancel') {
                  message = 'Let’s try something else';
                } else {
                  message = 'Don\'t know what to say';
                }

                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Image.network('https://emojiisland.com/cdn/shop/products/Robot_Emoji_Icon_abe1111a-1293-4668-bdf9-9ceb05cff58e_large.png?v=1571606090', height: 50),
                    content: Text(message, textAlign: TextAlign.center),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text('Preview'),
            ),
          ],
        ),
      ),
    );
  }
}