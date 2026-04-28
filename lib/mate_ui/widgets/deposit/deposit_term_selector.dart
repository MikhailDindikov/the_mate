import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:popover/popover.dart';

class DepositTermSelector extends StatelessWidget {
  final RxInt selectedTermIndex;
  final RxInt termValue;
  final List<String> termTypes;
  final ValueChanged<int> onTermTypeChanged;
  final ValueChanged<double> onTermValueChanged;
  final double maxYear;
  final double maxMonth;

  const DepositTermSelector({
    super.key,
    required this.selectedTermIndex,
    required this.termValue,
    required this.termTypes,
    required this.onTermTypeChanged,
    required this.onTermValueChanged,
    this.maxYear = 10,
    this.maxMonth = 12,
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
              Builder(
                builder: (c) {
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      showPopover(
                        context: c,
                        direction: PopoverDirection.bottom,
                        radius: 23,
                        backgroundColor: const Color.fromRGBO(24, 24, 24, 1),
                        bodyBuilder: (popoverCtx) => Container(
                          padding: const EdgeInsets.only(
                            top: 0,
                            bottom: 7,
                            left: 15,
                            right: 20,
                          ),
                          child: IntrinsicHeight(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: List.generate(
                                termTypes.length,
                                (index) => GestureDetector(
                                  onTap: () {
                                    onTermTypeChanged(index);
                                    Get.back();
                                  },
                                  child: Container(
                                    width: Get.size.width / 2,
                                    margin: const EdgeInsets.only(top: 7),
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: const Color.fromRGBO(
                                        142,
                                        142,
                                        147,
                                        0.25,
                                      ),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          termTypes[index],
                                          style: const TextStyle(
                                            fontFamily: 'Sarabun',
                                            fontSize: 20,
                                            fontWeight: FontWeight.w500,
                                            color: Color.fromRGBO(
                                              245,
                                              247,
                                              248,
                                              1,
                                            ),
                                          ),
                                        ),
                                        Obx(
                                          () => index == selectedTermIndex.value
                                              ? const Icon(
                                                  Icons.done,
                                                  color: Colors.white,
                                                )
                                              : const SizedBox(),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                    child: Row(
                      children: [
                        Obx(
                          () => Text(
                            'Deposit Term, ${termTypes[selectedTermIndex.value]}',
                            style: const TextStyle(
                              fontFamily: 'Sarabun',
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Color.fromRGBO(245, 247, 248, 1),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Padding(
                          padding: EdgeInsets.only(top: 4.0),
                          child: SvgPicture.asset('assets/icons/bottom_mate.svg'),
                        ),
                      ],
                    ),
                  );
                },
              ),
              Obx(
                () => Text(
                  '${termValue.value.toInt()}',
                  style: const TextStyle(
                    fontFamily: 'Sarabun',
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Color.fromRGBO(245, 247, 248, 1),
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
              min: 0,
              max: selectedTermIndex.value == 0 ? maxYear : maxMonth,
              activeColor: const Color.fromRGBO(255, 219, 39, 1),
              inactiveColor: const Color.fromRGBO(142, 142, 147, 0.25),
              value: termValue.value * 1.0,
              onChanged: onTermValueChanged,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '0',
                style: TextStyle(
                  fontFamily: 'Sarabun',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color.fromRGBO(245, 247, 248, 0.25),
                ),
              ),
              Obx(
                () => Text(
                  selectedTermIndex.value == 0
                      ? maxYear.toInt().toString()
                      : maxMonth.toInt().toString(),
                  style: const TextStyle(
                    fontFamily: 'Sarabun',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color.fromRGBO(245, 247, 248, 0.25),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
