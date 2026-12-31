import 'package:flutter/material.dart';

/// Full-width red button: title on the left, arrow on the right.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.title, required this.onPressed});

  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(child: Text(title, overflow: TextOverflow.ellipsis)),
            const Icon(Icons.arrow_forward),
          ],
        ),
      ),
    );
  }
}
