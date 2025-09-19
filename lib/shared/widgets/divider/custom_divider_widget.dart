import 'package:flutter/material.dart';

class CustomDividerWidget extends StatelessWidget {
  final Axis direction;
  final double height;
  final double width;
  final Color? color;
  final double thickness;
  const CustomDividerWidget(
      {super.key,
      this.direction = Axis.horizontal,
      this.height = 0,
      this.width = 0,
      this.color,
      this.thickness = 0.5});

  @override
  Widget build(BuildContext context) {
    return switch (direction) {
      Axis.horizontal => Divider(
          thickness: thickness,
          height: 0,
          color:
              color ?? Theme.of(context).colorScheme.primary.withOpacity(0.2),
        ),
      Axis.vertical => SizedBox(
          height: height, // Altura del divisor
          child: Container(
            width: thickness, // Grosor del divisor
            color: color ??
                Theme.of(context)
                    .colorScheme
                    .primary
                    .withOpacity(0.2), // Color del divisor
          ),
        ),
    };
  }
}
