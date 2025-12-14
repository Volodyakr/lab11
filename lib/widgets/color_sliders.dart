import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../color_provider.dart';

class ColorSliders extends StatelessWidget {
  const ColorSliders({super.key});

  @override
  Widget build(BuildContext context) {
    final colorProvider = Provider.of<ColorProvider>(context);

    return Column(
      children: [
        Slider(
          value: colorProvider.red.toDouble(),
          min: 0,
          max: 255,
          activeColor: Colors.red,
          onChanged: colorProvider.setRed,
        ),
        Slider(
          value: colorProvider.green.toDouble(),
          min: 0,
          max: 255,
          activeColor: Colors.green,
          onChanged: colorProvider.setGreen,
        ),
        Slider(
          value: colorProvider.blue.toDouble(),
          min: 0,
          max: 255,
          activeColor: Colors.blue,
          onChanged: colorProvider.setBlue,
        ),
      ],
    );
  }
}