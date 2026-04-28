import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:the_mate/mate_ui/widgets/credit/credit_amount_header.dart';
import 'package:the_mate/mate_ui/widgets/credit/credit_term_selector.dart';
import 'package:the_mate/mate_ui/widgets/credit/credit_rate_slider.dart';
import 'package:the_mate/mate_ui/widgets/credit/credit_calculate_button.dart';

class MateCaculatorCreditPage extends StatefulWidget {
  const MateCaculatorCreditPage({
    super.key,
  });

  @override
  State<MateCaculatorCreditPage> createState() =>
      _MateCaculatorCreditPageState();
}

class _MateCaculatorCreditPageState extends State<MateCaculatorCreditPage> {
  final debtSlide = 0.0.obs;
  final srokSlideY = 0.obs;
  final srokSlideM = 0.obs;
  final rateSlide = 0.0.obs;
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
              CreditAmountHeader(
                value: debtSlide,
                onChanged: (value) => debtSlide.value = value,
                min: 0,
                max: 1000000,
                label: 'Loan Amount, \$',
              ),
              const SizedBox(height: 20),
              CreditTermSelector(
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
                maxYear: 35,
                maxMonth: 12,
              ),
              const SizedBox(height: 20),
              CreditRateSlider(
                rateValue: rateSlide,
                onChanged: (value) =>
                    rateSlide.value = double.parse(value.toStringAsFixed(1)),
                min: 0,
                max: 20,
                label: 'Interest Rate, %',
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
        const SizedBox(height: 20),
        CreditCalculateButton(
          onPressed: () {
            Get.offNamedUntil<void>(
              '/calculator/credit_detal',
              (route) => true,
              id: 4,
              arguments: {
                'allSum': debtSlide.value,
                'percent': rateSlide.value,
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
