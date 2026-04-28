import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:popover/popover.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_events.dart/mate_events_card.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_payments/mate_payment_card.dart';
import 'package:the_mate/mate_ui/widgets/custom_sliding_segment_control.dart';
import 'package:the_mate/mate_ui/widgets/mate_inner_drawer.dart';
import 'package:the_mate/mate_utils/formatters/date_formatter.dart';
import 'package:the_mate/mate_utils/formatters/time_formatter.dart';
import 'package:the_mate/mate_controllers/mate_cases_controller.dart';
import 'package:the_mate/mate_controllers/mate_events_controller.dart';
import 'package:the_mate/mate_controllers/mate_payments_controller.dart';
import 'package:the_mate/mate_controllers/mate_summary_controller.dart';
import 'package:the_mate/data/mate_models/mate_event_model.dart';
import 'package:the_mate/data/mate_models/mate_payment_model.dart';
import 'package:the_mate/mate_ui/mate_screens/dialog_text_field.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_appbar.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_calendar/mate_calendar_empty.dart';

class MateCalendarScreen extends StatefulWidget {
  final GlobalKey<InnerDrawerState> drawerKey;
  const MateCalendarScreen({required this.drawerKey, super.key});

  @override
  State<MateCalendarScreen> createState() => _MateCalendarScreenState();
}

class _MateCalendarScreenState extends State<MateCalendarScreen> {
  final summaryCt = Get.find<MateSummaryController>();
  final casesCt = Get.find<MateCasesController>();
  final paymentsCt = Get.find<MatePaymentsController>();
  final eventsCt = Get.find<MateEventsController>();
  final paymentsType = ['Rent', 'Credit', 'Another', 'Salary'];
  final eventsType = [
    'Tender',
    'Business meeting',
    'Personal meeting',
    'Assembly',
    'Other'
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      casesCt.getAllCasesDates();
      casesCt.getAllCases();
    });
  }

  void _addCase() {
    RxInt mateType = 1.obs;
    final RxBool errorName = false.obs;
    final RxBool errorType = false.obs;
    final RxBool errorAmount = false.obs;
    final RxBool errorDate = false.obs;
    final RxBool errorTime = false.obs;
    final nameCtP = TextEditingController();
    final typeCtP = TextEditingController();
    final amountCtP = TextEditingController();
    final infoCtP = TextEditingController();
    final dateCtP = TextEditingController();
    final timeCtP = TextEditingController();
    final remindCtP = TextEditingController();

    final RxBool errorNameE = false.obs;
    final RxBool errorTypeE = false.obs;
    final RxBool errorDateE = false.obs;
    final RxBool errorTimeE = false.obs;
    final nameCtE = TextEditingController();
    final typeCtE = TextEditingController();
    final infoCtE = TextEditingController();
    final dateCtE = TextEditingController();
    final timeCtE = TextEditingController();
    final remindCtE = TextEditingController();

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
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(23),
                        child: Builder(builder: (context) {
                          final key = GlobalKey();
                          RxDouble h = 0.0.obs;

                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            h.value = key.currentContext!.size!.height;
                          });

                          return Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Obx(
                                () => Container(
                                  height: h.value,
                                  width: 7,
                                  color: const Color.fromRGBO(255, 219, 39, 1),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  key: key,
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
                                            'Let’s create new case:',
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
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: CustomSlidingSegmentedControl(
                                          innerPadding: EdgeInsets.zero,
                                          padding: 0,
                                          height: 43,
                                          children: {
                                            1: Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 20,
                                                  top: 8,
                                                  right: 20,
                                                  bottom: 10),
                                              child: Obx(
                                                () => Text(
                                                  'Payment',
                                                  style: TextStyle(
                                                    fontFamily: 'Sarabun',
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w500,
                                                    color: mateType.value == 1
                                                        ? const Color.fromRGBO(
                                                            36, 36, 36, 1)
                                                        : const Color.fromRGBO(
                                                            142, 142, 147, 1),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            2: Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 20,
                                                  top: 8,
                                                  right: 20,
                                                  bottom: 10),
                                              child: Obx(
                                                () => Text(
                                                  'Event',
                                                  style: TextStyle(
                                                    fontFamily: 'Sarabun',
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w500,
                                                    color: mateType.value == 2
                                                        ? const Color.fromRGBO(
                                                            36, 36, 36, 1)
                                                        : const Color.fromRGBO(
                                                            142, 142, 147, 1),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          },
                                          decoration: BoxDecoration(
                                            color: const Color.fromRGBO(
                                                142, 142, 147, 0.25),
                                            borderRadius:
                                                BorderRadius.circular(200),
                                          ),
                                          thumbDecoration: BoxDecoration(
                                            color: const Color.fromRGBO(
                                                255, 219, 39, 1),
                                            borderRadius:
                                                BorderRadius.circular(200),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withValues(alpha: .3),
                                                blurRadius: 4.0,
                                                spreadRadius: 1.0,
                                                offset: const Offset(
                                                  0.0,
                                                  2.0,
                                                ),
                                              ),
                                            ],
                                          ),
                                          duration:
                                              const Duration(milliseconds: 300),
                                          curve: Curves.easeInToLinear,
                                          onValueChanged: (value) {
                                            mateType.value = value;
                                          },
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      Obx(
                                        () => IndexedStack(
                                          index: mateType.value - 1,
                                          children: [
                                            Column(
                                              children: [
                                                Obx(
                                                  () => DialogTextField(
                                                    leadingIcon:
                                                        SvgPicture.asset(
                                                      'assets/icons/text_name_mate.svg',
                                                      height: 16,
                                                      fit: BoxFit.scaleDown,
                                                    ),
                                                    mateCt: nameCtP,
                                                    isError: errorName.value,
                                                    helperText:
                                                        'Name (purpose)',
                                                    mateIcons: [
                                                      const SizedBox()
                                                    ],
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 12,
                                                ),
                                                Builder(builder: (c) {
                                                  return GestureDetector(
                                                    behavior:
                                                        HitTestBehavior.opaque,
                                                    onTap: () {
                                                      showPopover(
                                                        context: c,
                                                        direction:
                                                            PopoverDirection
                                                                .bottom,
                                                        radius: 23,
                                                        backgroundColor:
                                                            const Color
                                                                .fromRGBO(
                                                                24, 24, 24, 1),
                                                        bodyBuilder:
                                                            (popoverCtx) =>
                                                                Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  top: 0,
                                                                  bottom: 7,
                                                                  left: 15,
                                                                  right: 20),
                                                          child:
                                                              IntrinsicHeight(
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children:
                                                                  List.generate(
                                                                paymentsType
                                                                    .length,
                                                                (index) =>
                                                                    GestureDetector(
                                                                  onTap: () {
                                                                    typeCtP.text =
                                                                        paymentsType[
                                                                            index];
                                                                    Get.back();
                                                                  },
                                                                  child:
                                                                      Container(
                                                                    width: Get
                                                                            .size
                                                                            .width /
                                                                        2,
                                                                    margin: const EdgeInsets
                                                                        .only(
                                                                        top: 7),
                                                                    padding:
                                                                        const EdgeInsets
                                                                            .all(
                                                                            10),
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: const Color
                                                                          .fromRGBO(
                                                                          142,
                                                                          142,
                                                                          147,
                                                                          0.25),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              4),
                                                                    ),
                                                                    child: Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .spaceBetween,
                                                                      children: [
                                                                        Text(
                                                                          paymentsType[
                                                                              index],
                                                                          style:
                                                                              const TextStyle(
                                                                            fontFamily:
                                                                                'Sarabun',
                                                                            fontSize:
                                                                                20,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            color: Color.fromRGBO(
                                                                                245,
                                                                                247,
                                                                                248,
                                                                                1),
                                                                          ),
                                                                        ),
                                                                        paymentsType[index] ==
                                                                                typeCtP.text
                                                                            ? const Icon(
                                                                                Icons.done,
                                                                                color: Colors.white,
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
                                                          child:
                                                              DialogTextField(
                                                            leadingIcon:
                                                                SvgPicture
                                                                    .asset(
                                                              'assets/icons/text_type_mate.svg',
                                                              height: 12,
                                                              fit: BoxFit
                                                                  .scaleDown,
                                                            ),
                                                            isError:
                                                                errorType.value,
                                                            mateCt: typeCtP,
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
                                                Obx(
                                                  () => DialogTextField(
                                                    leadingIcon:
                                                        SvgPicture.asset(
                                                      'assets/icons/text_amount_mate.svg',
                                                      height: 15,
                                                      fit: BoxFit.scaleDown,
                                                    ),
                                                    mateCt: amountCtP,
                                                    isError: errorAmount.value,
                                                    helperText: 'Amount, \$',
                                                    formatters: [
                                                      FilteringTextInputFormatter
                                                          .allow(
                                                              RegExp(r'[0-9]')),
                                                    ],
                                                    mateIcons: [
                                                      const SizedBox()
                                                    ],
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 12,
                                                ),
                                                DialogTextField(
                                                  leadingIcon: SvgPicture.asset(
                                                    'assets/icons/text_info_mate.svg',
                                                    height: 15,
                                                    fit: BoxFit.scaleDown,
                                                  ),
                                                  mateCt: infoCtP,
                                                  helperText:
                                                      'Little information',
                                                  mateIcons: [const SizedBox()],
                                                ),
                                                const SizedBox(
                                                  height: 12,
                                                ),
                                                Obx(
                                                  () => DialogTextField(
                                                    leadingIcon:
                                                        SvgPicture.asset(
                                                      'assets/icons/text_date_mate.svg',
                                                      height: 17,
                                                      fit: BoxFit.scaleDown,
                                                    ),
                                                    mateCt: dateCtP,
                                                    isError: errorDate.value,
                                                    helperText: 'Date',
                                                    formatters: [
                                                      DateTextFormatter(),
                                                    ],
                                                    mateIcons: [
                                                      const SizedBox()
                                                    ],
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 12,
                                                ),
                                                Obx(
                                                  () => DialogTextField(
                                                    leadingIcon:
                                                        SvgPicture.asset(
                                                      'assets/icons/text_time_mate.svg',
                                                      height: 18,
                                                      fit: BoxFit.scaleDown,
                                                    ),
                                                    mateCt: timeCtP,
                                                    isError: errorTime.value,
                                                    helperText: 'Time',
                                                    formatters: [
                                                      TimeTextFormatter(),
                                                    ],
                                                    mateIcons: [
                                                      const SizedBox()
                                                    ],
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
                                                  mateCt: remindCtP,
                                                  formatters: [
                                                    FilteringTextInputFormatter
                                                        .allow(
                                                            RegExp(r'[0-9]')),
                                                  ],
                                                  helperText:
                                                      'Remind in ... days',
                                                  mateIcons: [const SizedBox()],
                                                ),
                                              ],
                                            ),
                                            Column(
                                              children: [
                                                Obx(
                                                  () => DialogTextField(
                                                    leadingIcon:
                                                        SvgPicture.asset(
                                                      'assets/icons/text_name_mate.svg',
                                                      height: 16,
                                                      fit: BoxFit.scaleDown,
                                                    ),
                                                    mateCt: nameCtE,
                                                    isError: errorNameE.value,
                                                    helperText:
                                                        'Name (purpose)',
                                                    mateIcons: [
                                                      const SizedBox()
                                                    ],
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 12,
                                                ),
                                                Builder(builder: (c) {
                                                  return GestureDetector(
                                                    behavior:
                                                        HitTestBehavior.opaque,
                                                    onTap: () {
                                                      showPopover(
                                                        context: c,
                                                        direction:
                                                            PopoverDirection
                                                                .bottom,
                                                        radius: 23,
                                                        backgroundColor:
                                                            const Color
                                                                .fromRGBO(
                                                                24, 24, 24, 1),
                                                        bodyBuilder:
                                                            (popoverCtx) =>
                                                                Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  top: 0,
                                                                  bottom: 7,
                                                                  left: 15,
                                                                  right: 20),
                                                          child:
                                                              IntrinsicHeight(
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children:
                                                                  List.generate(
                                                                eventsType
                                                                    .length,
                                                                (index) =>
                                                                    GestureDetector(
                                                                  onTap: () {
                                                                    typeCtE.text =
                                                                        eventsType[
                                                                            index];
                                                                    Get.back();
                                                                  },
                                                                  child:
                                                                      Container(
                                                                    width: Get
                                                                            .size
                                                                            .width /
                                                                        2,
                                                                    margin: const EdgeInsets
                                                                        .only(
                                                                        top: 7),
                                                                    padding:
                                                                        const EdgeInsets
                                                                            .all(
                                                                            10),
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: const Color
                                                                          .fromRGBO(
                                                                          142,
                                                                          142,
                                                                          147,
                                                                          0.25),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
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
                                                                            fontSize:
                                                                                20,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            color: Color.fromRGBO(
                                                                                245,
                                                                                247,
                                                                                248,
                                                                                1),
                                                                          ),
                                                                        ),
                                                                        eventsType[index] ==
                                                                                typeCtE.text
                                                                            ? const Icon(
                                                                                Icons.done,
                                                                                color: Colors.white,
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
                                                          child:
                                                              DialogTextField(
                                                            leadingIcon:
                                                                SvgPicture
                                                                    .asset(
                                                              'assets/icons/text_type_mate.svg',
                                                              height: 12,
                                                              fit: BoxFit
                                                                  .scaleDown,
                                                            ),
                                                            isError:
                                                                errorType.value,
                                                            mateCt: typeCtE,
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
                                                  mateCt: infoCtE,
                                                  helperText:
                                                      'Little information',
                                                  mateIcons: [const SizedBox()],
                                                ),
                                                const SizedBox(
                                                  height: 12,
                                                ),
                                                Obx(
                                                  () => DialogTextField(
                                                    leadingIcon:
                                                        SvgPicture.asset(
                                                      'assets/icons/text_date_mate.svg',
                                                      height: 17,
                                                      fit: BoxFit.scaleDown,
                                                    ),
                                                    mateCt: dateCtE,
                                                    isError: errorDateE.value,
                                                    helperText: 'Date',
                                                    formatters: [
                                                      DateTextFormatter(),
                                                    ],
                                                    mateIcons: [
                                                      const SizedBox()
                                                    ],
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 12,
                                                ),
                                                Obx(
                                                  () => DialogTextField(
                                                    leadingIcon:
                                                        SvgPicture.asset(
                                                      'assets/icons/text_time_mate.svg',
                                                      height: 18,
                                                      fit: BoxFit.scaleDown,
                                                    ),
                                                    mateCt: timeCtE,
                                                    formatters: [
                                                      TimeTextFormatter(),
                                                    ],
                                                    isError: errorTimeE.value,
                                                    helperText: 'Time',
                                                    mateIcons: [
                                                      const SizedBox()
                                                    ],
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
                                                  mateCt: remindCtE,
                                                  formatters: [
                                                    FilteringTextInputFormatter
                                                        .allow(
                                                            RegExp(r'[0-9]')),
                                                  ],
                                                  helperText:
                                                      'Remind in ... days',
                                                  mateIcons: [const SizedBox()],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      IntrinsicWidth(
                                        child: GestureDetector(
                                          onTap: () {
                                            bool isError = false;

                                            if (mateType.value == 1) {
                                              if (nameCtP.text.isEmpty) {
                                                errorName.value = true;
                                                isError = true;
                                              } else {
                                                errorName.value = false;
                                              }
                                              if (typeCtP.text.isEmpty) {
                                                errorType.value = true;
                                                isError = true;
                                              } else {
                                                errorType.value = false;
                                              }
                                              if (amountCtP.text.isEmpty) {
                                                errorAmount.value = true;
                                                isError = true;
                                              } else {
                                                errorAmount.value = false;
                                              }
                                              if (dateCtP.text.isEmpty ||
                                                  dateCtP.text.length != 10) {
                                                errorDate.value = true;
                                                isError = true;
                                              } else {
                                                errorDate.value = false;
                                              }
                                              if (timeCtP.text.isEmpty ||
                                                  timeCtP.text.length != 5) {
                                                errorTime.value = true;
                                                isError = true;
                                              } else {
                                                errorTime.value = false;
                                              }
                                              if (!isError) {
                                                casesCt.addPaymnet(
                                                    MatePaymentModel(
                                                        id: 0,
                                                        name: nameCtP.text,
                                                        type: typeCtP.text,
                                                        amount: amountCtP.text,
                                                        info: infoCtP.text,
                                                        day: dateCtP.text
                                                            .split('.')[0],
                                                        month: dateCtP.text
                                                            .split('.')[1],
                                                        year: dateCtP.text
                                                            .split('.')[2],
                                                        time: timeCtP.text,
                                                        remind:
                                                            remindCtP.text));
                                                paymentsCt.getPayments();
                                                summaryCt.getSummary();
                                                Get.back();
                                              }
                                            } else {
                                              if (nameCtE.text.isEmpty) {
                                                errorNameE.value = true;
                                                isError = true;
                                              } else {
                                                errorNameE.value = false;
                                              }
                                              if (typeCtE.text.isEmpty) {
                                                errorTypeE.value = true;
                                                isError = true;
                                              } else {
                                                errorTypeE.value = false;
                                              }

                                              if (dateCtE.text.isEmpty ||
                                                  dateCtE.text.length != 10) {
                                                errorDateE.value = true;
                                                isError = true;
                                              } else {
                                                errorDateE.value = false;
                                              }
                                              if (timeCtE.text.isEmpty ||
                                                  timeCtE.text.length != 5) {
                                                errorTimeE.value = true;
                                                isError = true;
                                              } else {
                                                errorTimeE.value = false;
                                              }
                                              if (!isError) {
                                                casesCt.addEvent(MateEventModel(
                                                    id: 0,
                                                    name: nameCtE.text,
                                                    type: typeCtE.text,
                                                    info: infoCtE.text,
                                                    day: dateCtE.text
                                                        .split('.')[0],
                                                    month: dateCtE.text
                                                        .split('.')[1],
                                                    year: dateCtE.text
                                                        .split('.')[2],
                                                    time: timeCtE.text,
                                                    remind: remindCtE.text));

                                                eventsCt.getEvents();
                                                Get.back();
                                              }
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
                          );
                        }),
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

  void _updatePayment(MatePaymentModel matePaymentModel) {
    final RxBool errorName = false.obs;
    final RxBool errorType = false.obs;
    final RxBool errorAmount = false.obs;
    final RxBool errorDate = false.obs;
    final RxBool errorTime = false.obs;
    final nameCt = TextEditingController(text: matePaymentModel.name);
    final typeCt = TextEditingController(text: matePaymentModel.type);
    final amountCt = TextEditingController(text: matePaymentModel.amount);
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
                                            'Let’s update payment:',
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
                                                      paymentsType.length,
                                                      (index) =>
                                                          GestureDetector(
                                                        onTap: () {
                                                          typeCt.text =
                                                              paymentsType[
                                                                  index];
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
                                                                paymentsType[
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
                                                              paymentsType[
                                                                          index] ==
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
                                      Obx(
                                        () => DialogTextField(
                                          leadingIcon: SvgPicture.asset(
                                            'assets/icons/text_amount_mate.svg',
                                            height: 15,
                                            fit: BoxFit.scaleDown,
                                          ),
                                          mateCt: amountCt,
                                          isError: errorAmount.value,
                                          formatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp(r'[0-9]')),
                                          ],
                                          helperText: 'Amount, \$',
                                          mateIcons: [const SizedBox()],
                                        ),
                                      ),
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
                                          formatters: [
                                            TimeTextFormatter(),
                                          ],
                                          isError: errorTime.value,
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
                                            if (amountCt.text.isEmpty) {
                                              errorAmount.value = true;
                                              isError = true;
                                            } else {
                                              errorAmount.value = false;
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
                                              casesCt.updatePaymnet(
                                                  MatePaymentModel(
                                                id: matePaymentModel.id,
                                                name: nameCt.text,
                                                type: typeCt.text,
                                                amount: amountCt.text,
                                                info: infoCt.text,
                                                day: dateCt.text.split('.')[0],
                                                month:
                                                    dateCt.text.split('.')[1],
                                                year: dateCt.text.split('.')[2],
                                                time: timeCt.text,
                                                remind: remindCt.text,
                                              ));
                                              paymentsCt.getPayments();
                                              summaryCt.getSummary();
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
                                              casesCt.updateEvent(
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
                                              eventsCt.getEvents();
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
      appBar: mateAppBar(widget.drawerKey), body: Column(
        children: [
          const SizedBox(
            height: 20,
          ),
          const Align(
            alignment: Alignment.center,
            child: Text(
              'Calendar of Cases',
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
          Expanded(
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                GetBuilder(
                    init: casesCt,
                    builder: (context) {
                      return SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              padding:
                                  const EdgeInsets.all(20).copyWith(top: 0),
                              decoration: BoxDecoration(
                                color: const Color.fromRGBO(36, 36, 36, 1),
                                borderRadius: BorderRadius.circular(23),
                              ),
                              child: Obx(
                                () => TableCalendar(
                                  focusedDay: casesCt.selDate.value,
                                  weekendDays: const [DateTime.sunday],
                                  onDaySelected: (selectedDay, focusedDay) {
                                    casesCt.selDate.value = selectedDay;
                                    casesCt.getAllCases();
                                  },
                                  onPageChanged: (focusedDay) {
                                    casesCt.selDate.value = focusedDay;
                                    casesCt.selCalDate.value = focusedDay;
                                    casesCt.getAllCases();
                                  },
                                  headerStyle: const HeaderStyle(
                                    titleCentered: true,
                                    formatButtonVisible: false,
                                    leftChevronIcon: Icon(
                                      Icons.chevron_left,
                                      size: 40,
                                      color: Color.fromRGBO(142, 142, 147, 1),
                                    ),
                                    rightChevronIcon: Icon(
                                      Icons.chevron_right,
                                      size: 40,
                                      color: Color.fromRGBO(142, 142, 147, 1),
                                    ),
                                    titleTextStyle: TextStyle(
                                      fontFamily: 'Sarabun',
                                      fontSize: 24,
                                      fontWeight: FontWeight.w600,
                                      color: Color.fromRGBO(245, 247, 248, 1),
                                    ),
                                  ),
                                  startingDayOfWeek: StartingDayOfWeek.monday,
                                  firstDay: DateTime.utc(
                                      DateTime.now().year - 1,
                                      DateTime.now().month,
                                      DateTime.now().day),
                                  lastDay: DateTime.utc(DateTime.now().year + 1,
                                      DateTime.now().month, DateTime.now().day),
                                  daysOfWeekHeight: 20,
                                  calendarStyle: const CalendarStyle(),
                                  daysOfWeekStyle: const DaysOfWeekStyle(
                                    weekdayStyle: TextStyle(
                                      fontFamily: 'Sarabun',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color.fromRGBO(142, 142, 147, 1),
                                    ),
                                    weekendStyle: TextStyle(
                                      fontFamily: 'Sarabun',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color.fromRGBO(142, 142, 147, 1),
                                    ),
                                  ),
                                  calendarBuilders: CalendarBuilders(
                                    defaultBuilder: (context, day, focusedDay) {
                                      return Container(
                                        height: 40,
                                        width: 40,
                                        decoration: casesCt.mateCasesDate
                                                .where((e) {
                                          return e.year == day.year &&
                                              e.month == day.month &&
                                              e.day == day.day;
                                        }).isNotEmpty
                                            ? BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  width: 1.5,
                                                  color: Color.fromRGBO(
                                                      255,
                                                      219,
                                                      39,
                                                      day.isBefore(
                                                              DateTime.now())
                                                          ? 0.5
                                                          : 1),
                                                ),
                                                color: day == focusedDay
                                                    ? Color.fromRGBO(
                                                        255, 219, 39, 1)
                                                    : Colors.transparent,
                                              )
                                            : day == focusedDay
                                                ? BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Color.fromRGBO(
                                                        142, 142, 147, 0.25),
                                                  )
                                                : null,
                                        alignment: Alignment.center,
                                        child: Text(
                                          day.day.toString(),
                                          style: TextStyle(
                                            fontFamily: 'Sarabun',
                                            fontSize: 20,
                                            fontWeight: FontWeight.w500,
                                            color: casesCt.mateCasesDate
                                                    .where((e) {
                                              return e.year == day.year &&
                                                  e.month == day.month &&
                                                  e.day == day.day;
                                            }).isNotEmpty
                                                ? day == focusedDay
                                                    ? Color.fromRGBO(
                                                        36, 36, 36, 1)
                                                    : Color.fromRGBO(
                                                        255,
                                                        219,
                                                        39,
                                                        day.isBefore(
                                                                DateTime.now())
                                                            ? 0.5
                                                            : 1)
                                                : day.weekday == DateTime.sunday
                                                    ? const Color.fromRGBO(
                                                        234, 57, 78, 1)
                                                    : const Color.fromRGBO(
                                                        245, 247, 248, 1),
                                          ),
                                        ),
                                      );
                                    },
                                    todayBuilder: (context, day, focusedDay) {
                                      return Container(
                                        height: 40,
                                        width: 40,
                                        decoration: day == focusedDay
                                            ? const BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Color.fromRGBO(
                                                    142, 142, 147, 0.25),
                                              )
                                            : null,
                                        alignment: Alignment.center,
                                        child: Text(
                                          day.day.toString(),
                                          style: TextStyle(
                                            fontFamily: 'Sarabun',
                                            fontSize: 20,
                                            fontWeight: FontWeight.w500,
                                            color:
                                                day.weekday == DateTime.sunday
                                                    ? const Color.fromRGBO(
                                                        234, 57, 78, 1)
                                                    : const Color.fromRGBO(
                                                        245, 247, 248, 1),
                                          ),
                                        ),
                                      );
                                    },
                                    outsideBuilder: (context, day, focusedDay) {
                                      return Container(
                                        height: 40,
                                        width: 40,
                                        alignment: Alignment.center,
                                        child: Text(
                                          day.day.toString(),
                                          style: TextStyle(
                                            fontFamily: 'Sarabun',
                                            fontSize: 20,
                                            fontWeight: FontWeight.w500,
                                            color:
                                                day.weekday == DateTime.sunday
                                                    ? const Color.fromRGBO(
                                                        234, 57, 78, 0.25)
                                                    : const Color.fromRGBO(
                                                        245, 247, 248, 0.25),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            if (casesCt.mateCases.isEmpty)
                              const MateCalendarEmptyCard()
                            else
                              ListView.separated(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                padding: const EdgeInsets.only(bottom: 90),
                                itemCount: casesCt.mateCases.length,
                                itemBuilder: (context, index) =>
                                    casesCt.mateCases[index] is MatePaymentModel
                                        ? MatePaymentCard(
                                            matePaymentModel:
                                                casesCt.mateCases[index],
                                            onUpdate: () => _updatePayment(
                                                casesCt.mateCases[index]),
                                            onDelete: () {
                                              casesCt.deletePaymnet(
                                                  casesCt.mateCases[index]);

                                              paymentsCt.getPayments();
                                              summaryCt.getSummary();
                                            },
                                          )
                                        : MateEventCard(
                                            mateEventModel:
                                                casesCt.mateCases[index],
                                            onUpdate: () => _updateEvent(
                                                casesCt.mateCases[index]),
                                            onDelete: () {
                                              casesCt.deleteEvent(
                                                  casesCt.mateCases[index]);
                                              eventsCt.getEvents();
                                            },
                                          ),
                                separatorBuilder: (context, index) =>
                                    const SizedBox(
                                  height: 7,
                                ),
                              ),
                            const SizedBox(
                              height: 90,
                            ),
                          ],
                        ),
                      );
                    }),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: IntrinsicHeight(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            _addCase();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 36, vertical: 12.5),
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
