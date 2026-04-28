
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:popover/popover.dart';
import 'package:the_mate/data/mate_models/mate_event_model.dart';

class MateEventCard extends StatelessWidget {
  final MateEventModel mateEventModel;
  final void Function() onUpdate;
  final void Function() onDelete;
  const MateEventCard(
      {required this.mateEventModel,
      required this.onUpdate,
      required this.onDelete,
      super.key});

  Color get _mateColor {
    switch (mateEventModel.type) {
      case 'Tender':
        return Color.fromRGBO(29, 48, 255, 1);
      case 'Business meeting':
        return Color.fromRGBO(151, 71, 255, 1);
      case 'Personal meeting':
        return Color.fromRGBO(246, 0, 255, 1);
      case 'Assembly':
        return Color.fromRGBO(5, 231, 167, 1);
      case 'Other':
        return Color.fromRGBO(142, 142, 147, 0.25);
      default:
        return Color.fromRGBO(36, 36, 36, 1);
    }
  }

  String get _mateMonth {
    switch (mateEventModel.month) {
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
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Event',
                                  style: TextStyle(
                                    fontFamily: 'Sarabun',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromRGBO(245, 247, 248, 0.25),
                                  ),
                                ),
                                Builder(builder: (c) {
                                  return GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap: () {
                                      showPopover(
                                        context: c,
                                        direction: PopoverDirection.bottom,
                                        radius: 23,
                                        backgroundColor:
                                            const Color.fromRGBO(24, 24, 24, 1),
                                        bodyBuilder: (popoverCtx) => Container(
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
                                                      color:
                                                          const Color.fromRGBO(
                                                              142,
                                                              142,
                                                              147,
                                                              0.25),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4),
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
                                                                FontWeight.w500,
                                                            color:
                                                                Color.fromRGBO(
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
                                                      color:
                                                          const Color.fromRGBO(
                                                              142,
                                                              142,
                                                              147,
                                                              0.25),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4),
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
                                                                FontWeight.w500,
                                                            color:
                                                                Color.fromRGBO(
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
                            SizedBox(
                              child: Text(
                                mateEventModel.name,
                                style: TextStyle(
                                  fontFamily: 'Sarabun',
                                  fontSize: 24,
                                  fontWeight: FontWeight.w600,
                                  color: Color.fromRGBO(245, 247, 248, 1),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Row(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Text(
                                mateEventModel.info,
                                style: TextStyle(
                                  fontFamily: 'Sarabun',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Color.fromRGBO(142, 142, 147, 1),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: SizedBox(),
                            ),
                          ],
                        ),
                        SizedBox(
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
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              mateEventModel.type,
                              style: TextStyle(
                                fontFamily: 'Sarabun',
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Color.fromRGBO(142, 142, 147, 1),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 12,
                        ),
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Color.fromRGBO(142, 142, 147, 0.25),
                                borderRadius: BorderRadius.circular(200),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '${mateEventModel.day} $_mateMonth ${mateEventModel.year}',
                                style: TextStyle(
                                  fontFamily: 'Sarabun',
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: Color.fromRGBO(245, 247, 248, 1),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 15,
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Color.fromRGBO(142, 142, 147, 0.25),
                                borderRadius: BorderRadius.circular(200),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                mateEventModel.time,
                                style: TextStyle(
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
