import 'package:flutter/material.dart';

class DepositCalculateButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;

  const DepositCalculateButton({
    super.key,
    required this.onPressed,
    this.label = 'Calculate',
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 12.5),
          decoration: BoxDecoration(
            color: const Color.fromRGBO(255, 219, 39, 1),
            borderRadius: BorderRadius.circular(200),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: const TextStyle(
              fontFamily: 'Sarabun',
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Color.fromRGBO(24, 24, 24, 1),
            ),
          ),
        ),
      ),
    );
  }
}