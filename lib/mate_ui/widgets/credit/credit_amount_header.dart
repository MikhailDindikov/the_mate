import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreditAmountHeader extends StatelessWidget {
  final RxDouble value;
  final ValueChanged<double> onChanged;
  final double min;
  final double max;
  final String label;

  const CreditAmountHeader({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 1000000,
    this.label = 'Loan Amount, \$',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontFamily: 'Sarabun',
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Color.fromRGBO(245, 247, 248, 1),
                ),
              ),
              Obx(
                () => RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '${value.value.toInt()}',
                        style: const TextStyle(
                          fontFamily: 'Sarabun',
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: Color.fromRGBO(245, 247, 248, 1),
                        ),
                      ),
                      const TextSpan(
                        text: '\$',
                        style: TextStyle(
                          fontFamily: 'Sarabun',
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(245, 247, 248, 1),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          width: double.infinity,
          child: Obx(
            () => Slider(
              min: min,
              max: max,
              activeColor: const Color.fromRGBO(255, 219, 39, 1),
              inactiveColor: const Color.fromRGBO(142, 142, 147, 0.25),
              value: value.value,
              onChanged: onChanged,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '\$${min.toInt()}',
                style: const TextStyle(
                  fontFamily: 'Sarabun',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color.fromRGBO(245, 247, 248, 0.25),
                ),
              ),
              Text(
                '\$${_formatNumber(max.toInt())}',
                style: const TextStyle(
                  fontFamily: 'Sarabun',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color.fromRGBO(245, 247, 248, 0.25),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toInt()} 000 000\$';
    } else if (number >= 1000) {
      return '${(number / 1000).toInt()} 000\$';
    }
    return number.toString();
  }
}