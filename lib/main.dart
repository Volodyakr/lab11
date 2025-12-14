import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'color_provider.dart';
import 'widgets/color_sliders.dart';
import 'widgets/color_preview.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ColorProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RGB Picker',
      home: Scaffold(
        appBar: AppBar(title: const Text('RGB Color Picker')),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [

            ColorPreview(),
            SizedBox(height: 20),

            ColorSliders(),
          ],
        ),
      ),
    );
  }
}