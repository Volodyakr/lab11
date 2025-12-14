import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../color_provider.dart';
import 'package:flutter/services.dart';

class ColorPreview extends StatelessWidget {
  const ColorPreview({super.key});

  @override
  Widget build(BuildContext context) {
    final colorProvider = Provider.of<ColorProvider>(context);

    return Column(
      children: [
        Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            color: colorProvider.color,
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              'R:${colorProvider.red} G:${colorProvider.green} B:${colorProvider.blue}',
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: () {
            Clipboard.setData(ClipboardData(text: colorProvider.hex));
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('HEX скопійовано: ${colorProvider.hex}')),
            );
          },
          child: const Text("Copy HEX"),
        ),
      ],
    );
  }
}