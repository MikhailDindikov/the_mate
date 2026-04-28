import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DepositRateSlider extends StatelessWidget {
  final RxDouble rateValue;
  final ValueChanged<double> onChanged;
  final double min;
  final double max;
  final String label;

  const DepositRateSlider({
    super.key,
    required this.rateValue,
    required this.onChanged,
    this.min = 0,
    this.max = 20,
    this.label = 'Interest Rate, %',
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
                        text: rateValue.value
                            .toStringAsFixed(1)
                            .replaceAll('.', ','),
                        style: const TextStyle(
                          fontFamily: 'Sarabun',
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: Color.fromRGBO(245, 247, 248, 1),
                        ),
                      ),
                      const TextSpan(
                        text: '%',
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
              value: rateValue.value,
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
                min.toInt().toString(),
                style: const TextStyle(
                  fontFamily: 'Sarabun',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color.fromRGBO(245, 247, 248, 0.25),
                ),
              ),
              Text(
                max.toInt().toString(),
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
}