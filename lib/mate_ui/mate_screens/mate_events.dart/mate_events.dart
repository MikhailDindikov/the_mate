import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:popover/popover.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_events.dart/mate_events_card.dart';
import 'package:the_mate/mate_ui/widgets/mate_inner_drawer.dart';
import 'package:the_mate/mate_utils/formatters/date_formatter.dart';
import 'package:the_mate/mate_utils/formatters/time_formatter.dart';
import 'package:the_mate/mate_controllers/mate_cases_controller.dart';
import 'package:the_mate/mate_controllers/mate_events_controller.dart';
import 'package:the_mate/data/mate_models/mate_event_model.dart';
import 'package:the_mate/mate_ui/mate_screens/dialog_text_field.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_appbar.dart';

class MateEvents extends StatefulWidget {
  final GlobalKey<InnerDrawerState> drawerKey;
  const MateEvents({required this.drawerKey, super.key});

  @override
  State<MateEvents> createState() => _MateEventsState();
}

class _MateEventsState extends State<MateEvents> {
  final orderFilters = ['The latest', 'The newest'];
  final eventsType = [
    'Tender',
    'Business meeting',
    'Personal meeting',
    'Assembly',
    'Other'
  ];
  final monthFilters = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December'
  ];
  final eventsCt = Get.find<MateEventsController>();
  final casesCt = Get.find<MateCasesController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      eventsCt.getEvents();
    });
  }

  void _addEvent() {
    final RxBool errorName = false.obs;
    final RxBool errorType = false.obs;
    final RxBool errorDate = false.obs;
    final RxBool errorTime = false.obs;
    final nameCt = TextEditingController();
    final typeCt = TextEditingController();
    final infoCt = TextEditingController();
    final dateCt = TextEditingController();
    final timeCt = TextEditingController();
    final remindCt = TextEditingController();
    showDialog(
      context: context,
      barrierColor: Colors.transparent,
      builder: (context) => IntrinsicHeight(
        child: Material(
          color: const Color.fromRGBO(24, 24, 24, 0.85),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 75),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(23),
                          child: Row(
                            children: [
                              Container(
                                height: double.infinity,
                                width: 7,
                                color: const Color.fromRGBO(255, 219, 39, 1),
                              ),
                              Expanded(
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(20)
                                      .copyWith(right: 32),
                                  decoration: const BoxDecoration(
                                    color: Color.fromRGBO(36, 36, 36, 1),
                                  ),
                                  child: Column(
                                    children: [
                                      const Align(
                                        alignment: Alignment.centerLeft,
                                        child: SizedBox(
                                          child: Text(
                                            'Let’s create new payment:',
                                            textAlign: TextAlign.start,
                                            style: TextStyle(
                                              fontFamily: 'Sarabun',
                                              fontSize: 24,
                                              fontWeight: FontWeight.w600,
                                              color: Color.fromRGBO(
                                                  245, 247, 248, 1),
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 12,
                                      ),
                                      Obx(
                                        () => DialogTextField(
                                          leadingIcon: SvgPicture.asset(
                                            'assets/icons/text_name_mate.svg',
                                            height: 16,
                                            fit: BoxFit.scaleDown,
                                          ),
                                          isError: errorName.value,
                                          mateCt: nameCt,
                                          helperText: 'Name (purpose)',
                                          mateIcons: [const SizedBox()],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 12,
                                      ),
                                      Builder(builder: (c) {
                                        return GestureDetector(
                                          behavior: HitTestBehavior.opaque,
                                          onTap: () {
                                            showPopover(
                                              context: c,
                                              direction:
                                                  PopoverDirection.bottom,
                                              radius: 23,
                                              backgroundColor:
                                                  const Color.fromRGBO(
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
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: List.generate(
                                                      eventsType.length,
                                                      (index) =>
                                                          GestureDetector(
                                                        onTap: () {
                                                          typeCt.text =
                                                              eventsType[index];
                                                          Get.back();
                                                        },
                                                        child: Container(
                                                          width:
                                                              Get.size.width /
                                                                  2,
                                                          margin:
                                                              const EdgeInsets
                                                                  .only(top: 7),
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(10),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: const Color
                                                                .fromRGBO(142,
                                                                142, 147, 0.25),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        4),
                                                          ),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Text(
                                                                eventsType[
                                                                    index],
                                                                style:
                                                                    const TextStyle(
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
                                                              eventsType[index] ==
                                                                      typeCt
                                                                          .text
                                                                  ? const Icon(
                                                                      Icons
                                                                          .done,
                                                                      color: Colors
                                                                          .white,
                                                                    )
                                                                  : const SizedBox(),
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
                                          child: SizedBox(
                                            child: Obx(
                                              () => IgnorePointer(
                                                child: DialogTextField(
                                                  leadingIcon: SvgPicture.asset(
                                                    'assets/icons/text_type_mate.svg',
                                                    height: 12,
                                                    fit: BoxFit.scaleDown,
                                                  ),
                                                  isError: errorType.value,
                                                  mateCt: typeCt,
                                                  helperText: 'Type',
                                                  mateIcons: [
                                                    SvgPicture.asset(
                                                        'assets/icons/bbottom_mate.svg')
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      }),
                                      const SizedBox(
                                        height: 12,
                                      ),
                                      DialogTextField(
                                        leadingIcon: SvgPicture.asset(
                                          'assets/icons/text_info_mate.svg',
                                          height: 15,
                                          fit: BoxFit.scaleDown,
                                        ),
                                        mateCt: infoCt,
                                        helperText: 'Little information',
                                        mateIcons: [const SizedBox()],
                                      ),
                                      const SizedBox(
                                        height: 12,
                                      ),
                                      Obx(
                                        () => DialogTextField(
                                          leadingIcon: SvgPicture.asset(
                                            'assets/icons/text_date_mate.svg',
                                            height: 17,
                                            fit: BoxFit.scaleDown,
                                          ),
                                          mateCt: dateCt,
                                          formatters: [
                                            DateTextFormatter(),
                                          ],
                                          isError: errorDate.value,
                                          helperText: 'Date',
                                          mateIcons: [const SizedBox()],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 12,
                                      ),
                                      Obx(
                                        () => DialogTextField(
                                          leadingIcon: SvgPicture.asset(
                                            'assets/icons/text_time_mate.svg',
                                            height: 18,
                                            fit: BoxFit.scaleDown,
                                          ),
                                          mateCt: timeCt,
                                          isError: errorTime.value,
                                          helperText: 'Time',
                                          formatters: [
                                            TimeTextFormatter(),
                                          ],
                                          mateIcons: [const SizedBox()],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 12,
                                      ),
                                      DialogTextField(
                                        leadingIcon: SvgPicture.asset(
                                          'assets/icons/text_remind_mate.svg',
                                          height: 19,
                                          fit: BoxFit.scaleDown,
                                        ),
                                        mateCt: remindCt,
                                        formatters: [
                                          FilteringTextInputFormatter.allow(
                                              RegExp(r'[0-9]')),
                                        ],
                                        helperText: 'Remind in ... days',
                                        mateIcons: [const SizedBox()],
                                      ),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      IntrinsicWidth(
                                        child: GestureDetector(
                                          onTap: () {
                                            bool isError = false;

                                            if (nameCt.text.isEmpty) {
                                              errorName.value = true;
                                              isError = true;
                                            } else {
                                              errorName.value = false;
                                            }
                                            if (typeCt.text.isEmpty) {
                                              errorType.value = true;
                                              isError = true;
                                            } else {
                                              errorType.value = false;
                                            }

                                            if (dateCt.text.isEmpty ||
                                                dateCt.text.length != 10) {
                                              errorDate.value = true;
                                              isError = true;
                                            } else {
                                              errorDate.value = false;
                                            }
                                            if (timeCt.text.isEmpty ||
                                                timeCt.text.length != 5) {
                                              errorTime.value = true;
                                              isError = true;
                                            } else {
                                              errorTime.value = false;
                                            }
                                            if (!isError) {
                                              eventsCt.addEvent(MateEventModel(
                                                  id: 0,
                                                  name: nameCt.text,
                                                  type: typeCt.text,
                                                  info: infoCt.text,
                                                  day:
                                                      dateCt.text.split('.')[0],
                                                  month:
                                                      dateCt.text.split('.')[1],
                                                  year:
                                                      dateCt.text.split('.')[2],
                                                  time: timeCt.text,
                                                  remind: remindCt.text));
                                              casesCt.getAllCases();
                                              casesCt.getAllCasesDates();
                                              Get.back();
                                            }
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12, horizontal: 36),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(200),
                                              color: const Color.fromRGBO(
                                                  255, 219, 39, 1),
                                            ),
                                            child: const Text(
                                              'Create',
                                              style: TextStyle(
                                                fontFamily: 'Sarabun',
                                                fontSize: 24,
                                                fontWeight: FontWeight.w600,
                                                color: Color.fromRGBO(
                                                    24, 24, 24, 1),
                                              ),
                                            ),
                                          ),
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
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 15,
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        height: 55,
                        width: 55,
                        decoration: const BoxDecoration(
                          color: Color.fromRGBO(36, 36, 36, 1),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: SvgPicture.asset(
                          'assets/icons/dial_cross_mate.svg',
                          height: 29,
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _updateEvent(MateEventModel matePaymentModel) {
    final RxBool errorName = false.obs;
    final RxBool errorType = false.obs;
    final RxBool errorDate = false.obs;
    final RxBool errorTime = false.obs;
    final nameCt = TextEditingController(text: matePaymentModel.name);
    final typeCt = TextEditingController(text: matePaymentModel.type);
    final infoCt = TextEditingController(text: matePaymentModel.info);
    final dateCt = TextEditingController(
        text:
            '${matePaymentModel.day}.${matePaymentModel.month}.${matePaymentModel.year}');
    final timeCt = TextEditingController(text: matePaymentModel.time);
    final remindCt = TextEditingController(text: matePaymentModel.remind);
    showDialog(
      context: context,
      barrierColor: Colors.transparent,
      builder: (context) => IntrinsicHeight(
        child: Material(
          color: const Color.fromRGBO(24, 24, 24, 0.85),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 75),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(23),
                          child: Row(
                            children: [
                              Container(
                                height: double.infinity,
                                width: 7,
                                color: const Color.fromRGBO(255, 219, 39, 1),
                              ),
                              Expanded(
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(20)
                                      .copyWith(right: 32),
                                  decoration: const BoxDecoration(
                                    color: Color.fromRGBO(36, 36, 36, 1),
                                  ),
                                  child: Column(
                                    children: [
                                      const Align(
                                        alignment: Alignment.centerLeft,
                                        child: SizedBox(
                                          child: Text(
                                            'Let’s update event:',
                                            textAlign: TextAlign.start,
                                            style: TextStyle(
                                              fontFamily: 'Sarabun',
                                              fontSize: 24,
                                              fontWeight: FontWeight.w600,
                                              color: Color.fromRGBO(
                                                  245, 247, 248, 1),
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 12,
                                      ),
                                      Obx(
                                        () => DialogTextField(
                                          leadingIcon: SvgPicture.asset(
                                            'assets/icons/text_name_mate.svg',
                                            height: 16,
                                            fit: BoxFit.scaleDown,
                                          ),
                                          mateCt: nameCt,
                                          isError: errorName.value,
                                          helperText: 'Name (purpose)',
                                          mateIcons: [const SizedBox()],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 12,
                                      ),
                                      Builder(builder: (c) {
                                        return GestureDetector(
                                          behavior: HitTestBehavior.opaque,
                                          onTap: () {
                                            showPopover(
                                              context: c,
                                              direction:
                                                  PopoverDirection.bottom,
                                              radius: 23,
                                              backgroundColor:
                                                  const Color.fromRGBO(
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
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: List.generate(
                                                      eventsType.length,
                                                      (index) =>
                                                          GestureDetector(
                                                        onTap: () {
                                                          typeCt.text =
                                                              eventsType[index];
                                                          Get.back();
                                                        },
                                                        child: Container(
                                                          width:
                                                              Get.size.width /
                                                                  2,
                                                          margin:
                                                              const EdgeInsets
                                                                  .only(top: 7),
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(10),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: const Color
                                                                .fromRGBO(142,
                                                                142, 147, 0.25),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        4),
                                                          ),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Text(
                                                                eventsType[
                                                                    index],
                                                                style:
                                                                    const TextStyle(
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
                                                              eventsType[index] ==
                                                                      typeCt
                                                                          .text
                                                                  ? const Icon(
                                                                      Icons
                                                                          .done,
                                                                      color: Colors
                                                                          .white,
                                                                    )
                                                                  : const SizedBox(),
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
                                          child: SizedBox(
                                            child: Obx(
                                              () => IgnorePointer(
                                                child: DialogTextField(
                                                  leadingIcon: SvgPicture.asset(
                                                    'assets/icons/text_type_mate.svg',
                                                    height: 12,
                                                    fit: BoxFit.scaleDown,
                                                  ),
                                                  isError: errorType.value,
                                                  mateCt: typeCt,
                                                  helperText: 'Type',
                                                  mateIcons: [
                                                    SvgPicture.asset(
                                                        'assets/icons/bbottom_mate.svg')
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      }),
                                      const SizedBox(
                                        height: 12,
                                      ),
                                      DialogTextField(
                                        leadingIcon: SvgPicture.asset(
                                          'assets/icons/text_info_mate.svg',
                                          height: 15,
                                          fit: BoxFit.scaleDown,
                                        ),
                                        mateCt: infoCt,
                                        helperText: 'Little information',
                                        mateIcons: [const SizedBox()],
                                      ),
                                      const SizedBox(
                                        height: 12,
                                      ),
                                      Obx(
                                        () => DialogTextField(
                                          leadingIcon: SvgPicture.asset(
                                            'assets/icons/text_date_mate.svg',
                                            height: 17,
                                            fit: BoxFit.scaleDown,
                                          ),
                                          mateCt: dateCt,
                                          isError: errorDate.value,
                                          formatters: [
                                            DateTextFormatter(),
                                          ],
                                          helperText: 'Date',
                                          mateIcons: [const SizedBox()],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 12,
                                      ),
                                      Obx(
                                        () => DialogTextField(
                                          leadingIcon: SvgPicture.asset(
                                            'assets/icons/text_time_mate.svg',
                                            height: 18,
                                            fit: BoxFit.scaleDown,
                                          ),
                                          mateCt: timeCt,
                                          isError: errorTime.value,
                                          formatters: [
                                            TimeTextFormatter(),
                                          ],
                                          helperText: 'Time',
                                          mateIcons: [const SizedBox()],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 12,
                                      ),
                                      DialogTextField(
                                        leadingIcon: SvgPicture.asset(
                                          'assets/icons/text_remind_mate.svg',
                                          height: 19,
                                          fit: BoxFit.scaleDown,
                                        ),
                                        mateCt: remindCt,
                                        formatters: [
                                          FilteringTextInputFormatter.allow(
                                              RegExp(r'[0-9]')),
                                        ],
                                        helperText: 'Remind in ... days',
                                        mateIcons: [const SizedBox()],
                                      ),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      IntrinsicWidth(
                                        child: GestureDetector(
                                          onTap: () {
                                            bool isError = false;

                                            if (nameCt.text.isEmpty) {
                                              errorName.value = true;
                                              isError = true;
                                            } else {
                                              errorName.value = false;
                                            }
                                            if (typeCt.text.isEmpty) {
                                              errorType.value = true;
                                              isError = true;
                                            } else {
                                              errorType.value = false;
                                            }
                                            if (dateCt.text.isEmpty ||
                                                dateCt.text.length != 10) {
                                              errorDate.value = true;
                                              isError = true;
                                            } else {
                                              errorDate.value = false;
                                            }
                                            if (timeCt.text.isEmpty ||
                                                timeCt.text.length != 5) {
                                              errorTime.value = true;
                                              isError = true;
                                            } else {
                                              errorTime.value = false;
                                            }
                                            if (!isError) {
                                              eventsCt.updateEvent(
                                                  MateEventModel(
                                                      id: matePaymentModel.id,
                                                      name: nameCt.text,
                                                      type: typeCt.text,
                                                      info: infoCt.text,
                                                      day: dateCt.text
                                                          .split('.')[0],
                                                      month: dateCt.text
                                                          .split('.')[1],
                                                      year: dateCt.text
                                                          .split('.')[2],
                                                      time: timeCt.text,
                                                      remind: remindCt.text));
                                              casesCt.getAllCases();
                                              casesCt.getAllCasesDates();
                                              Get.back();
                                            }
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12, horizontal: 36),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(200),
                                              color: const Color.fromRGBO(
                                                  255, 219, 39, 1),
                                            ),
                                            child: const Text(
                                              'Update',
                                              style: TextStyle(
                                                fontFamily: 'Sarabun',
                                                fontSize: 24,
                                                fontWeight: FontWeight.w600,
                                                color: Color.fromRGBO(
                                                    24, 24, 24, 1),
                                              ),
                                            ),
                                          ),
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
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 15,
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: Container(
                        height: 55,
                        width: 55,
                        decoration: const BoxDecoration(
                          color: Color.fromRGBO(36, 36, 36, 1),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: SvgPicture.asset(
                          'assets/icons/dial_cross_mate.svg',
                          height: 29,
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(24, 24, 24, 1),
      appBar: mateAppBar(widget.drawerKey),  body: Column(
        children: [
          const SizedBox(
            height: 20,
          ),
          const Align(
            alignment: Alignment.center,
            child: Text(
              'Events',
              style: TextStyle(
                fontFamily: 'Sarabun',
                fontSize: 32,
                fontWeight: FontWeight.w600,
                color: Color.fromRGBO(245, 247, 248, 1),
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          IntrinsicHeight(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Expanded(
                    child: Builder(builder: (c) {
                      return GestureDetector(
                        onTap: () {
                          showPopover(
                            context: c,
                            direction: PopoverDirection.bottom,
                            radius: 23,
                            backgroundColor:
                                const Color.fromRGBO(24, 24, 24, 1),
                            bodyBuilder: (popoverCtx) => Container(
                              padding: const EdgeInsets.only(
                                  top: 0, bottom: 7, left: 15, right: 20),
                              child: IntrinsicHeight(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: List.generate(
                                    orderFilters.length,
                                    (index) => GestureDetector(
                                      onTap: () {
                                        eventsCt.orderType.value = index;
                                        eventsCt.sortDate();
                                        Get.back();
                                      },
                                      child: Container(
                                        width: Get.size.width / 2,
                                        margin: const EdgeInsets.only(top: 7),
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: const Color.fromRGBO(
                                              142, 142, 147, 0.25),
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              orderFilters[index],
                                              style: const TextStyle(
                                                fontFamily: 'Sarabun',
                                                fontSize: 20,
                                                fontWeight: FontWeight.w500,
                                                color: Color.fromRGBO(
                                                    245, 247, 248, 1),
                                              ),
                                            ),
                                            Obx(
                                              () => index ==
                                                      eventsCt.orderType.value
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
                        child: Container(
                          padding: const EdgeInsets.only(
                              top: 7, bottom: 7, left: 15, right: 20),
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(142, 142, 147, 0.25),
                            borderRadius: BorderRadius.circular(200),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Obx(
                                () => Text(
                                  orderFilters[eventsCt.orderType.value],
                                  style: const TextStyle(
                                    fontFamily: 'Sarabun',
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromRGBO(245, 247, 248, 1),
                                  ),
                                ),
                              ),
                              SvgPicture.asset('assets/icons/bottom_mate.svg'),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: Builder(builder: (c) {
                      return GestureDetector(
                        onTap: () {
                          showPopover(
                            context: c,
                            direction: PopoverDirection.bottom,
                            radius: 23,
                            height: 200,
                            backgroundColor:
                                const Color.fromRGBO(24, 24, 24, 1),
                            bodyBuilder: (popoverCtx) => Container(
                              padding: const EdgeInsets.only(
                                  top: 0, bottom: 7, left: 15, right: 20),
                              child: IntrinsicHeight(
                                child: SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: List.generate(
                                      monthFilters.length,
                                      (index) => GestureDetector(
                                        onTap: () {
                                          eventsCt.selMonth.value = index + 1;
                                          eventsCt.getEvents();
                                          Get.back();
                                        },
                                        child: Container(
                                          width: Get.size.width / 2,
                                          margin: const EdgeInsets.only(top: 7),
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: const Color.fromRGBO(
                                                142, 142, 147, 0.25),
                                            borderRadius:
                                                BorderRadius.circular(4),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                monthFilters[index],
                                                style: const TextStyle(
                                                  fontFamily: 'Sarabun',
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.w500,
                                                  color: Color.fromRGBO(
                                                      245, 247, 248, 1),
                                                ),
                                              ),
                                              Obx(
                                                () => index ==
                                                        eventsCt.selMonth
                                                                .value -
                                                            1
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
                            ),
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          padding: const EdgeInsets.only(
                              top: 7, bottom: 7, left: 15, right: 20),
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(142, 142, 147, 0.25),
                            borderRadius: BorderRadius.circular(200),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Obx(
                                () => Text(
                                  monthFilters[eventsCt.selMonth.value - 1],
                                  style: TextStyle(
                                    fontFamily: 'Sarabun',
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    color: Color.fromRGBO(245, 247, 248, 1),
                                  ),
                                ),
                              ),
                              SvgPicture.asset('assets/icons/bottom_mate.svg'),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Expanded(
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                GetBuilder(
                    init: eventsCt,
                    builder: (_) {
                      if (eventsCt.mateEvents.isEmpty) {
                        return const SizedBox();
                      } else {
                        return ListView.separated(
                          padding: EdgeInsets.only(bottom: 90),
                          itemCount: eventsCt.mateEvents.length,
                          itemBuilder: (context, index) => MateEventCard(
                            mateEventModel: eventsCt.mateEvents[index],
                            onUpdate: () =>
                                _updateEvent(eventsCt.mateEvents[index]),
                            onDelete: () {
                              eventsCt.deleteEvent(eventsCt.mateEvents[index]);
                              casesCt.getAllCases();
                              casesCt.getAllCasesDates();
                            },
                          ),
                          separatorBuilder: (context, index) => const SizedBox(
                            height: 7,
                          ),
                        );
                      }
                    }),
                Padding(
                  padding: EdgeInsets.only(bottom: 20),
                  child: IntrinsicHeight(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            _addEvent();
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 36, vertical: 12.5),
                            decoration: BoxDecoration(
                              color: Color.fromRGBO(255, 219, 39, 1),
                              borderRadius: BorderRadius.circular(200),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'Create new event',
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
