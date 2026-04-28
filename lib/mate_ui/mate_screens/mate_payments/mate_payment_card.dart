
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:popover/popover.dart';
import 'package:the_mate/data/mate_models/mate_payment_model.dart';

class MatePaymentCard extends StatelessWidget {
  final MatePaymentModel matePaymentModel;
  final void Function() onUpdate;
  final void Function() onDelete;
  const MatePaymentCard(
      {required this.matePaymentModel,
      required this.onUpdate,
      required this.onDelete,
      super.key});

  Color get _mateColor {
    switch (matePaymentModel.type) {
      case 'Rent':
        return Color.fromRGBO(26, 174, 0, 1);
      case 'Credit':
        return Color.fromRGBO(243, 143, 21, 1);
      case 'Another':
        return Color.fromRGBO(255, 26, 114, 1);
      case 'Salary':
        return Color.fromRGBO(11, 220, 243, 1);
      default:
        return Color.fromRGBO(36, 36, 36, 1);
    }
  }

  String get _mateMonth {
    switch (matePaymentModel.month) {
      case '01':
        return 'January';
      case '02':
        return 'February';
      case '03':
        return 'March';
      case '04':
        return 'April';
      case '05':
        return 'May';
      case '06':
        return 'June';
      case '07':
        return 'July';
      case '08':
        return 'August';
      case '09':
        return 'September';
      case '10':
        return 'October';
      case '11':
        return 'November';
      case '12':
        return 'December';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(23),
          child: Container(
            decoration: const BoxDecoration(
              color: Color.fromRGBO(36, 36, 36, 1),
            ),
            child: Row(
              children: [
                Container(
                  height: double.infinity,
                  width: 7,
                  color: _mateColor,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 20,
                      right: 20,
                      bottom: 30,
                      left: 19,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Payment',
                                    style: TextStyle(
                                      fontFamily: 'Sarabun',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color:
                                          Color.fromRGBO(245, 247, 248, 0.25),
                                    ),
                                  ),
                                  SizedBox(
                                    child: Text(
                                      matePaymentModel.name,
                                      style: const TextStyle(
                                        fontFamily: 'Sarabun',
                                        fontSize: 24,
                                        fontWeight: FontWeight.w600,
                                        color: Color.fromRGBO(245, 247, 248, 1),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    key: key,
                                    height: 100,
                                    width: 100,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Color.fromRGBO(255, 214, 10, 0.25),
                                    ),
                                    child: FittedBox(
                                      fit: BoxFit.fitWidth,
                                      child: AutoSizeText(
                                        '${matePaymentModel.amount}\$',
                                        group: AutoSizeGroup(),
                                        key: UniqueKey(),
                                        maxFontSize: 40,
                                        textScaleFactor: 1,
                                        minFontSize: 5,
                                        maxLines: 1,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontFamily: 'Sarabun',
                                          fontWeight: FontWeight.w600,
                                          color:
                                              Color.fromRGBO(255, 219, 39, 1),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 20,
                                  ),
                                  Builder(builder: (c) {
                                    return GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () {
                                        showPopover(
                                          context: c,
                                          direction: PopoverDirection.bottom,
                                          radius: 23,
                                          backgroundColor: const Color.fromRGBO(
                                              24, 24, 24, 1),
                                          bodyBuilder: (popoverCtx) =>
                                              Container(
                                            padding: const EdgeInsets.only(
                                                top: 0,
                                                bottom: 7,
                                                left: 15,
                                                right: 20),
                                            child: IntrinsicHeight(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      Get.back();
                                                      onUpdate();
                                                    },
                                                    child: Container(
                                                      width: Get.size.width / 2,
                                                      margin:
                                                          const EdgeInsets.only(
                                                              top: 7),
                                                      padding:
                                                          const EdgeInsets.all(
                                                              10),
                                                      decoration: BoxDecoration(
                                                        color: const Color
                                                            .fromRGBO(142, 142,
                                                            147, 0.25),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(4),
                                                      ),
                                                      child: const Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Text(
                                                            'Update',
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'Sarabun',
                                                              fontSize: 20,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color: Color
                                                                  .fromRGBO(
                                                                      245,
                                                                      247,
                                                                      248,
                                                                      1),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      Get.back();
                                                      onDelete();
                                                    },
                                                    child: Container(
                                                      width: Get.size.width / 2,
                                                      margin:
                                                          const EdgeInsets.only(
                                                              top: 7),
                                                      padding:
                                                          const EdgeInsets.all(
                                                              10),
                                                      decoration: BoxDecoration(
                                                        color: const Color
                                                            .fromRGBO(142, 142,
                                                            147, 0.25),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(4),
                                                      ),
                                                      child: const Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Text(
                                                            'Delete',
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'Sarabun',
                                                              fontSize: 20,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color: Color
                                                                  .fromRGBO(
                                                                      245,
                                                                      247,
                                                                      248,
                                                                      1),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                      child: SizedBox(
                                        height: 18,
                                        width: 18,
                                        child: SvgPicture.asset(
                                          'assets/icons/etc_mate.svg',
                                        ),
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Text(
                                matePaymentModel.info,
                                style: const TextStyle(
                                  fontFamily: 'Sarabun',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Color.fromRGBO(142, 142, 147, 1),
                                ),
                              ),
                            ),
                            const Expanded(
                              flex: 1,
                              child: SizedBox(),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 13,
                        ),
                        Row(
                          children: [
                            Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: _mateColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text(
                              matePaymentModel.type,
                              style: const TextStyle(
                                fontFamily: 'Sarabun',
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Color.fromRGBO(142, 142, 147, 1),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 12,
                        ),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    const Color.fromRGBO(142, 142, 147, 0.25),
                                borderRadius: BorderRadius.circular(200),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '${matePaymentModel.day} $_mateMonth ${matePaymentModel.year}',
                                style: const TextStyle(
                                  fontFamily: 'Sarabun',
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: Color.fromRGBO(245, 247, 248, 1),
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 15,
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    const Color.fromRGBO(142, 142, 147, 0.25),
                                borderRadius: BorderRadius.circular(200),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                matePaymentModel.time,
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
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
