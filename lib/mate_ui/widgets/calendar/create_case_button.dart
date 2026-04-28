import 'package:flutter/material.dart';

class CreateCaseButton extends StatelessWidget {
  final VoidCallback onTap;

  const CreateCaseButton({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: IntrinsicHeight(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: onTap,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 12.5),
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(255, 219, 39, 1),
                  borderRadius: BorderRadius.circular(200),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Create new case',
                  style: TextStyle(
                    fontFamily: 'Sarabun',
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Color.fromRGBO(24, 24, 24, 1),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}