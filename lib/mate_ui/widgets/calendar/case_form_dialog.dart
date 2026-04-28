import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:popover/popover.dart';
import 'package:the_mate/data/mate_models/mate_event_model.dart';
import 'package:the_mate/data/mate_models/mate_payment_model.dart';
import 'package:the_mate/mate_controllers/mate_cases_controller.dart';
import 'package:the_mate/mate_controllers/mate_events_controller.dart';
import 'package:the_mate/mate_controllers/mate_payments_controller.dart';
import 'package:the_mate/mate_controllers/mate_summary_controller.dart';
import 'package:the_mate/mate_ui/mate_screens/dialog_text_field.dart';
import 'package:the_mate/mate_ui/widgets/custom_sliding_segment_control.dart';
import 'package:the_mate/mate_utils/formatters/date_formatter.dart';
import 'package:the_mate/mate_utils/formatters/time_formatter.dart';

class CaseFormDialog extends StatefulWidget {
  final MatePaymentModel? payment;
  final MateEventModel? event;
  final bool isCreate;

  const CaseFormDialog({
    super.key,
    this.payment,
    this.event,
    required this.isCreate,
  });

  @override
  State<CaseFormDialog> createState() => _CaseFormDialogState();
}

class _CaseFormDialogState extends State<CaseFormDialog> {
  final casesCt = Get.find<MateCasesController>();
  final paymentsCt = Get.find<MatePaymentsController>();
  final eventsCt = Get.find<MateEventsController>();
  final summaryCt = Get.find<MateSummaryController>();

  final paymentsType = ['Rent', 'Credit', 'Another', 'Salary'];
  final eventsType = ['Tender', 'Business meeting', 'Personal meeting', 'Assembly', 'Other'];

  late final RxInt mateType;
  late final TextEditingController nameCt;
  late final TextEditingController typeCt;
  late final TextEditingController amountCt;
  late final TextEditingController infoCt;
  late final TextEditingController dateCt;
  late final TextEditingController timeCt;
  late final TextEditingController remindCt;

  late final RxBool errorName;
  late final RxBool errorType;
  late final RxBool errorAmount;
  late final RxBool errorDate;
  late final RxBool errorTime;

  @override
  void initState() {
    super.initState();
    
    if (widget.isCreate) {
      mateType = 1.obs;
      nameCt = TextEditingController();
      typeCt = TextEditingController();
      amountCt = TextEditingController();
      infoCt = TextEditingController();
      dateCt = TextEditingController();
      timeCt = TextEditingController();
      remindCt = TextEditingController();
    } else {
      if (widget.payment != null) {
        mateType = 1.obs;
        nameCt = TextEditingController(text: widget.payment!.name);
        typeCt = TextEditingController(text: widget.payment!.type);
        amountCt = TextEditingController(text: widget.payment!.amount);
        infoCt = TextEditingController(text: widget.payment!.info);
        dateCt = TextEditingController(text: '${widget.payment!.day}.${widget.payment!.month}.${widget.payment!.year}');
        timeCt = TextEditingController(text: widget.payment!.time);
        remindCt = TextEditingController(text: widget.payment!.remind);
      } else {
        mateType = 2.obs;
        nameCt = TextEditingController(text: widget.event!.name);
        typeCt = TextEditingController(text: widget.event!.type);
        amountCt = TextEditingController();
        infoCt = TextEditingController(text: widget.event!.info);
        dateCt = TextEditingController(text: '${widget.event!.day}.${widget.event!.month}.${widget.event!.year}');
        timeCt = TextEditingController(text: widget.event!.time);
        remindCt = TextEditingController(text: widget.event!.remind);
      }
    }

    errorName = false.obs;
    errorType = false.obs;
    errorAmount = false.obs;
    errorDate = false.obs;
    errorTime = false.obs;
  }

  @override
  void dispose() {
    nameCt.dispose();
    typeCt.dispose();
    amountCt.dispose();
    infoCt.dispose();
    dateCt.dispose();
    timeCt.dispose();
    remindCt.dispose();
    super.dispose();
  }

  void _submit() {
    bool isError = false;

    if (mateType.value == 1) {
      if (nameCt.text.isEmpty) { errorName.value = true; isError = true; } else { errorName.value = false; }
      if (typeCt.text.isEmpty) { errorType.value = true; isError = true; } else { errorType.value = false; }
      if (amountCt.text.isEmpty) { errorAmount.value = true; isError = true; } else { errorAmount.value = false; }
      if (dateCt.text.isEmpty || dateCt.text.length != 10) { errorDate.value = true; isError = true; } else { errorDate.value = false; }
      if (timeCt.text.isEmpty || timeCt.text.length != 5) { errorTime.value = true; isError = true; } else { errorTime.value = false; }

      if (!isError) {
        if (widget.isCreate) {
          casesCt.addPaymnet(MatePaymentModel(
            id: 0, name: nameCt.text, type: typeCt.text, amount: amountCt.text,
            info: infoCt.text, day: dateCt.text.split('.')[0],
            month: dateCt.text.split('.')[1], year: dateCt.text.split('.')[2],
            time: timeCt.text, remind: remindCt.text,
          ));
        } else {
          casesCt.updatePaymnet(MatePaymentModel(
            id: widget.payment!.id, name: nameCt.text, type: typeCt.text, amount: amountCt.text,
            info: infoCt.text, day: dateCt.text.split('.')[0],
            month: dateCt.text.split('.')[1], year: dateCt.text.split('.')[2],
            time: timeCt.text, remind: remindCt.text,
          ));
        }
        paymentsCt.getPayments();
        summaryCt.getSummary();
        Get.back();
      }
    } else {
      if (nameCt.text.isEmpty) { errorName.value = true; isError = true; } else { errorName.value = false; }
      if (typeCt.text.isEmpty) { errorType.value = true; isError = true; } else { errorType.value = false; }
      if (dateCt.text.isEmpty || dateCt.text.length != 10) { errorDate.value = true; isError = true; } else { errorDate.value = false; }
      if (timeCt.text.isEmpty || timeCt.text.length != 5) { errorTime.value = true; isError = true; } else { errorTime.value = false; }

      if (!isError) {
        if (widget.isCreate) {
          casesCt.addEvent(MateEventModel(
            id: 0, name: nameCt.text, type: typeCt.text, info: infoCt.text,
            day: dateCt.text.split('.')[0], month: dateCt.text.split('.')[1],
            year: dateCt.text.split('.')[2], time: timeCt.text, remind: remindCt.text,
          ));
        } else {
          casesCt.updateEvent(MateEventModel(
            id: widget.event!.id, name: nameCt.text, type: typeCt.text, info: infoCt.text,
            day: dateCt.text.split('.')[0], month: dateCt.text.split('.')[1],
            year: dateCt.text.split('.')[2], time: timeCt.text, remind: remindCt.text,
          ));
        }
        eventsCt.getEvents();
        Get.back();
      }
    }
  }

  Widget _buildTypeSelector(List<String> types) {
    return Builder(builder: (c) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          showPopover(
            context: c,
            direction: PopoverDirection.bottom,
            radius: 23,
            backgroundColor: const Color.fromRGBO(24, 24, 24, 1),
            bodyBuilder: (popoverCtx) => Container(
              padding: const EdgeInsets.only(top: 0, bottom: 7, left: 15, right: 20),
              child: IntrinsicHeight(
                child: Column(
                  children: types.map((type) => GestureDetector(
                    onTap: () { typeCt.text = type; Navigator.of(popoverCtx).pop(); },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      child: Text(type, style: const TextStyle(
                        fontFamily: 'Sarabun', fontSize: 18, color: Color.fromRGBO(245, 247, 248, 1),
                      )),
                    ),
                  )).toList(),
                ),
              ),
            ),
          );
        },
        child: Obx(() => IgnorePointer(
          child: DialogTextField(
            leadingIcon: SvgPicture.asset('assets/icons/text_type_mate.svg', height: 16, fit: BoxFit.scaleDown),
            isError: errorType.value,
            mateCt: typeCt,
            helperText: 'Type',
            mateIcons: [const SizedBox()],
          ),
        )),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.isCreate
        ? "Let's create new case:"
        : (widget.payment != null ? "Let's update payment:" : "Let's update event:");

    final buttonText = widget.isCreate ? 'Create' : 'Update';

    return IntrinsicHeight(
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
                          h.value = key.currentContext?.size?.height ?? 0;
                        });

                        return Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Obx(() => Container(height: h.value, width: 7, color: const Color.fromRGBO(255, 219, 39, 1))),
                            Expanded(
                              child: Container(
                                key: key,
                                width: double.infinity,
                                padding: const EdgeInsets.all(20).copyWith(right: 32),
                                decoration: const BoxDecoration(color: Color.fromRGBO(36, 36, 36, 1)),
                                child: Column(
                                  children: [
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(title, textAlign: TextAlign.start, style: const TextStyle(
                                        fontFamily: 'Sarabun', fontSize: 24, fontWeight: FontWeight.w600,
                                        color: Color.fromRGBO(245, 247, 248, 1),
                                      )),
                                    ),
                                    const SizedBox(height: 12),
                                    if (widget.isCreate)
                                      Obx(() => CustomSlidingSegmentedControl(
                                        innerPadding: EdgeInsets.zero, padding: 0, height: 43,
                                        children: {
                                          1: Padding(
                                            padding: const EdgeInsets.only(left: 20, top: 8, right: 20, bottom: 10),
                                            child: Text('Payment', style: TextStyle(
                                              fontFamily: 'Sarabun', fontSize: 20, fontWeight: FontWeight.w500,
                                              color: mateType.value == 1 ? const Color.fromRGBO(24, 24, 24, 1) : const Color.fromRGBO(245, 247, 248, 1),
                                            )),
                                          ),
                                          2: Padding(
                                            padding: const EdgeInsets.only(left: 20, top: 8, right: 20, bottom: 10),
                                            child: Text('Event', style: TextStyle(
                                              fontFamily: 'Sarabun', fontSize: 20, fontWeight: FontWeight.w500,
                                              color: mateType.value == 2 ? const Color.fromRGBO(24, 24, 24, 1) : const Color.fromRGBO(245, 247, 248, 1),
                                            )),
                                          ),
                                        },
                                        decoration: BoxDecoration(
                                          color: const Color.fromRGBO(142, 142, 147, 0.25),
                                          borderRadius: BorderRadius.circular(200),
                                        ),
                                        thumbDecoration: BoxDecoration(
                                          color: const Color.fromRGBO(255, 219, 39, 1),
                                          borderRadius: BorderRadius.circular(200),
                                          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .3), blurRadius: 4.0, spreadRadius: 1.0, offset: const Offset(0.0, 2.0))],
                                        ),
                                        duration: const Duration(milliseconds: 300),
                                        curve: Curves.easeInToLinear,
                                        onValueChanged: (value) => mateType.value = value,
                                      )),
                                    const SizedBox(height: 8),
                                    Obx(() => IndexedStack(
                                      index: mateType.value - 1,
                                      children: [
                                        Column(children: [
                                          Obx(() => DialogTextField(
                                            leadingIcon: SvgPicture.asset('assets/icons/text_name_mate.svg', height: 16, fit: BoxFit.scaleDown),
                                            mateCt: nameCt, isError: errorName.value,
                                            helperText: 'Name (purpose)', mateIcons: [const SizedBox()],
                                          )),
                                          const SizedBox(height: 12),
                                          _buildTypeSelector(paymentsType),
                                          const SizedBox(height: 12),
                                          Obx(() => DialogTextField(
                                            leadingIcon: SvgPicture.asset('assets/icons/text_amount_mate.svg', height: 15, fit: BoxFit.scaleDown),
                                            mateCt: amountCt, isError: errorAmount.value,
                                            formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))],
                                            helperText: 'Amount, \$', mateIcons: [const SizedBox()],
                                          )),
                                          const SizedBox(height: 12),
                                          DialogTextField(
                                            leadingIcon: SvgPicture.asset('assets/icons/text_info_mate.svg', height: 15, fit: BoxFit.scaleDown),
                                            mateCt: infoCt, helperText: 'Little information', mateIcons: [const SizedBox()],
                                          ),
                                          const SizedBox(height: 12),
                                          Obx(() => DialogTextField(
                                            leadingIcon: SvgPicture.asset('assets/icons/text_date_mate.svg', height: 17, fit: BoxFit.scaleDown),
                                            mateCt: dateCt, isError: errorDate.value,
                                            formatters: [DateTextFormatter()],
                                            helperText: 'Date', mateIcons: [const SizedBox()],
                                          )),
                                          const SizedBox(height: 12),
                                          Obx(() => DialogTextField(
                                            leadingIcon: SvgPicture.asset('assets/icons/text_time_mate.svg', height: 18, fit: BoxFit.scaleDown),
                                            mateCt: timeCt, isError: errorTime.value,
                                            formatters: [TimeTextFormatter()],
                                            helperText: 'Time', mateIcons: [const SizedBox()],
                                          )),
                                          const SizedBox(height: 12),
                                          DialogTextField(
                                            leadingIcon: SvgPicture.asset('assets/icons/text_remind_mate.svg', height: 19, fit: BoxFit.scaleDown),
                                            mateCt: remindCt,
                                            formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))],
                                            helperText: 'Remind in ... days', mateIcons: [const SizedBox()],
                                          ),
                                        ]),
                                        Column(children: [
                                          Obx(() => DialogTextField(
                                            leadingIcon: SvgPicture.asset('assets/icons/text_name_mate.svg', height: 16, fit: BoxFit.scaleDown),
                                            mateCt: nameCt, isError: errorName.value,
                                            helperText: 'Name (purpose)', mateIcons: [const SizedBox()],
                                          )),
                                          const SizedBox(height: 12),
                                          _buildTypeSelector(eventsType),
                                          const SizedBox(height: 12),
                                          DialogTextField(
                                            leadingIcon: SvgPicture.asset('assets/icons/text_info_mate.svg', height: 15, fit: BoxFit.scaleDown),
                                            mateCt: infoCt, helperText: 'Little information', mateIcons: [const SizedBox()],
                                          ),
                                          const SizedBox(height: 12),
                                          Obx(() => DialogTextField(
                                            leadingIcon: SvgPicture.asset('assets/icons/text_date_mate.svg', height: 17, fit: BoxFit.scaleDown),
                                            mateCt: dateCt, isError: errorDate.value,
                                            formatters: [DateTextFormatter()],
                                            helperText: 'Date', mateIcons: [const SizedBox()],
                                          )),
                                          const SizedBox(height: 12),
                                          Obx(() => DialogTextField(
                                            leadingIcon: SvgPicture.asset('assets/icons/text_time_mate.svg', height: 18, fit: BoxFit.scaleDown),
                                            mateCt: timeCt, isError: errorTime.value,
                                            formatters: [TimeTextFormatter()],
                                            helperText: 'Time', mateIcons: [const SizedBox()],
                                          )),
                                          const SizedBox(height: 12),
                                          DialogTextField(
                                            leadingIcon: SvgPicture.asset('assets/icons/text_remind_mate.svg', height: 19, fit: BoxFit.scaleDown),
                                            mateCt: remindCt,
                                            formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))],
                                            helperText: 'Remind in ... days', mateIcons: [const SizedBox()],
                                          ),
                                        ]),
                                      ],
                                    )),
                                    const SizedBox(height: 20),
                                    IntrinsicWidth(
                                      child: GestureDetector(
                                        onTap: _submit,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 36),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(200),
                                            color: const Color.fromRGBO(255, 219, 39, 1),
                                          ),
                                          child: Text(buttonText, style: const TextStyle(
                                            fontFamily: 'Sarabun', fontSize: 24, fontWeight: FontWeight.w600,
                                            color: Color.fromRGBO(24, 24, 24, 1),
                                          )),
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
                  top: 0, right: 15,
                  child: GestureDetector(
                    onTap: () => Get.back(),
                    child: Container(
                      height: 55, width: 55,
                      decoration: const BoxDecoration(color: Color.fromRGBO(36, 36, 36, 1), shape: BoxShape.circle),
                      alignment: Alignment.center,
                      child: SvgPicture.asset('assets/icons/dial_cross_mate.svg', height: 29, fit: BoxFit.scaleDown),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}