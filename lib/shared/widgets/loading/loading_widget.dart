import 'package:flutter/material.dart';

class LoadingWidget extends StatelessWidget {
  final String? text;
  final Color? color;
  final Color? textColor;
  final double? size;
  final double strokeWidth;
  const LoadingWidget(
      {super.key,
      this.text,
      this.strokeWidth = 4,
      this.color,
      this.textColor,
      this.size});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: size,
          width: size,
          child: CircularProgressIndicator(
            strokeWidth: strokeWidth,
            color: color ?? Theme.of(context).colorScheme.primary,
          ),
        ),
        Visibility(
          visible: text != null,
          child: Column(
            children: [
              const SizedBox(height: 10),
              Text(
                text ?? '',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(color: textColor),
              ),
            ],
          ),
        )
      ],
    );
  }
}
