import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:the_mate/mate_ui/widgets/custom_sliding_segment_control.dart';

class DepositFrequencyControl extends StatelessWidget {
  final RxInt selectedFrequency;
  final ValueChanged<int> onChanged;

  const DepositFrequencyControl({
    super.key,
    required this.selectedFrequency,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Payment Frequency',
              style: TextStyle(
                fontFamily: 'Sarabun',
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Color.fromRGBO(245, 247, 248, 1),
              ),
            ),
          ),
        ),
        const SizedBox(height: 15),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Align(
            alignment: Alignment.centerLeft,
            child: CustomSlidingSegmentedControl(
              innerPadding: EdgeInsets.zero,
              padding: 20,
              height: 48,
              children: {
                1: Padding(
                  padding: const EdgeInsets.only(
                      left: 20, top: 8, right: 20, bottom: 10),
                  child: Obx(
                    () => Text(
                      'Yearly',
                      style: TextStyle(
                        fontFamily: 'Sarabun',
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: selectedFrequency.value == 1
                            ? const Color.fromRGBO(36, 36, 36, 1)
                            : const Color.fromRGBO(142, 142, 147, 1),
                      ),
                    ),
                  ),
                ),
                2: Padding(
                  padding: const EdgeInsets.only(
                      left: 20, top: 8, right: 20, bottom: 10),
                  child: Obx(
                    () => Text(
                      'Monthly',
                      style: TextStyle(
                        fontFamily: 'Sarabun',
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: selectedFrequency.value == 2
                            ? const Color.fromRGBO(36, 36, 36, 1)
                            : const Color.fromRGBO(142, 142, 147, 1),
                      ),
                    ),
                  ),
                ),
              },
              decoration: BoxDecoration(
                color: const Color.fromRGBO(142, 142, 147, 0.25),
                borderRadius: BorderRadius.circular(200),
              ),
              thumbDecoration: BoxDecoration(
                color: const Color.fromRGBO(255, 219, 39, 1),
                borderRadius: BorderRadius.circular(200),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: .3),
                    blurRadius: 4.0,
                    spreadRadius: 1.0,
                    offset: const Offset(0.0, 2.0),
                  ),
                ],
              ),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInToLinear,
              onValueChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}