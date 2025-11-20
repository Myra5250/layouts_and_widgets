import 'package:flutter/material.dart';

/// A demo page showing several useful `Text` patterns:
/// - styled text
/// - selectable text
/// - overflow handling
/// - rich text with multiple styles
/// - using `DefaultTextStyle` to share a style
class TextWidget extends StatelessWidget {
  const TextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Text Widget')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const Text(
              'Basic styled text',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 12),

            const SelectableText(
              'Selectable text: Hi. My name is Namagembe Myrah',
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 12),

            // Overflow example
            Text(
              'Overflow example: ${List.filled(10, 'veryLongWord').join(' ')}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 12),

            // Rich text with different styles
            Text.rich(
              TextSpan(
                text: 'Rich text: ',
                style: const TextStyle(fontSize: 16, color: Colors.black),
                children: [
                  const TextSpan(text: 'plain '),
                  TextSpan(
                    text: 'bold ',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  TextSpan(
                    text: 'italic',
                    style: const TextStyle(
                      fontStyle: FontStyle.italic,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // DefaultTextStyle demonstrates sharing a style across children
            DefaultTextStyle(
              style:
                  theme.textTheme.bodyMedium ?? const TextStyle(fontSize: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('DefaultTextStyle: first line'),
                  Text('DefaultTextStyle: second line'),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // Small hint about accessibility / scaling
            Text(
              'Tip: text scales with system font size. Try changing accessibility settings.',
              style: theme.textTheme.bodySmall ?? const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
