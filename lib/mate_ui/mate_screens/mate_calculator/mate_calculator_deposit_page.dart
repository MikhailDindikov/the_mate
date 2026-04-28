import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:the_mate/mate_ui/widgets/deposit/deposit_amount_header.dart';
import 'package:the_mate/mate_ui/widgets/deposit/deposit_term_selector.dart';
import 'package:the_mate/mate_ui/widgets/deposit/deposit_frequency_control.dart';
import 'package:the_mate/mate_ui/widgets/deposit/deposit_rate_slider.dart';
import 'package:the_mate/mate_ui/widgets/deposit/deposit_calculate_button.dart';

class MateCaculatorDepositPage extends StatefulWidget {
  const MateCaculatorDepositPage({
    super.key,
  });

  @override
  State<MateCaculatorDepositPage> createState() =>
      _MateCaculatorDepositPageState();
}

class _MateCaculatorDepositPageState extends State<MateCaculatorDepositPage> {
  final depositSlide = 0.0.obs;
  final srokSlideY = 0.obs;
  final srokSlideM = 0.obs;
  final rateSlide1 = 0.0.obs;
  final curSlide1 = 1.obs;
  final curSlideSrok = 0.obs;

  final srokTypes = ['year', 'month'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: const Color.fromRGBO(36, 36, 36, 1),
            borderRadius: BorderRadius.circular(23),
          ),
          child: Column(
            children: [
              const SizedBox(height: 20),
              DepositAmountHeader(
                value: depositSlide,
                onChanged: (value) => depositSlide.value = value,
                min: 0,
                max: 300000,
                label: 'Deposit Amount, \$',
              ),
              const SizedBox(height: 20),
              DepositTermSelector(
                selectedTermIndex: curSlideSrok,
                termValue: curSlideSrok.value == 0 ? srokSlideY : srokSlideM,
                termTypes: srokTypes,
                onTermTypeChanged: (index) => curSlideSrok.value = index,
                onTermValueChanged: (value) {
                  if (curSlideSrok.value == 0) {
                    srokSlideY.value = value.toInt();
                  } else {
                    srokSlideM.value = value.toInt();
                  }
                },
                maxYear: 10,
                maxMonth: 12,
              ),
              const SizedBox(height: 20),
              Obx(
                () => curSlideSrok.value == 0
                    ? DepositFrequencyControl(
                        selectedFrequency: curSlide1,
                        onChanged: (value) => curSlide1.value = value,
                      )
                    : const SizedBox(),
              ),
              const SizedBox(height: 20),
              DepositRateSlider(
                rateValue: rateSlide1,
                onChanged: (value) =>
                    rateSlide1.value = double.parse(value.toStringAsFixed(1)),
                min: 0,
                max: 20,
                label: 'Interest Rate, %',
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
        const SizedBox(height: 20),
        DepositCalculateButton(
          onPressed: () {
            Get.offNamedUntil<void>(
              '/calculator/deposit_detal',
              (route) => true,
              id: 4,
              arguments: {
                'deposit': depositSlide.value,
                'percent': rateSlide1.value,
                'isYear': curSlideSrok.value != 0 ? false : curSlide1.value == 1,
                'months': curSlideSrok.value == 0
                    ? srokSlideY.value * 12
                    : srokSlideM.value
              },
            );
          },
          label: 'Calculate',
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
