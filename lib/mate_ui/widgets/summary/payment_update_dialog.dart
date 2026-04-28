import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:popover/popover.dart';
import 'package:the_mate/mate_ui/mate_screens/dialog_text_field.dart';
import 'package:the_mate/mate_utils/formatters/date_formatter.dart';
import 'package:the_mate/mate_utils/formatters/time_formatter.dart';
import 'package:the_mate/data/mate_models/mate_payment_model.dart';
import 'package:the_mate/mate_controllers/mate_payments_controller.dart';

class PaymentUpdateDialog extends StatelessWidget {
  final MatePaymentModel matePaymentModel;
  final VoidCallback onUpdate;

  const PaymentUpdateDialog({
    super.key,
    required this.matePaymentModel,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    final errorName = false.obs;
    final errorType = false.obs;
    final errorAmount = false.obs;
    final errorDate = false.obs;
    final errorTime = false.obs;

    final nameCt = TextEditingController(text: matePaymentModel.name);
    final typeCt = TextEditingController(text: matePaymentModel.type);
    final amountCt = TextEditingController(text: matePaymentModel.amount);
    final infoCt = TextEditingController(text: matePaymentModel.info);
    final dateCt = TextEditingController(
      text: '${matePaymentModel.day}.${matePaymentModel.month}.${matePaymentModel.year}',
    );
    final timeCt = TextEditingController(text: matePaymentModel.time);
    final remindCt = TextEditingController(text: matePaymentModel.remind);

    final paymentsType = ['Rent', 'Credit', 'Another', 'Salary'];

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
                                padding: const EdgeInsets.all(20).copyWith(right: 32),
                                decoration: const BoxDecoration(
                                  color: Color.fromRGBO(36, 36, 36, 1),
                                ),
                                child: Column(
                                  children: [
                                    const Align(
                                      alignment: Alignment.centerLeft,
                                      child: SizedBox(
                                        child: Text(
                                          'Let\'s update payment:',
                                          textAlign: TextAlign.start,
                                          style: TextStyle(
                                            fontFamily: 'Sarabun',
                                            fontSize: 24,
                                            fontWeight: FontWeight.w600,
                                            color: Color.fromRGBO(245, 247, 248, 1),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Obx(() => DialogTextField(
                                      leadingIcon: SvgPicture.asset(
                                        'assets/icons/text_name_mate.svg',
                                        height: 16,
                                        fit: BoxFit.scaleDown,
                                      ),
                                      mateCt: nameCt,
                                      isError: errorName.value,
                                      helperText: 'Name (purpose)',
                                      mateIcons: const [SizedBox()],
                                    )),
                                    const SizedBox(height: 12),
                                    Builder(builder: (c) {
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
                                                  top: 0, bottom: 7, left: 15, right: 20),
                                              child: IntrinsicHeight(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: List.generate(
                                                    paymentsType.length,
                                                    (index) => GestureDetector(
                                                      onTap: () {
                                                        typeCt.text = paymentsType[index];
                                                        Get.back();
                                                      },
                                                      child: Container(
                                                        width: Get.size.width / 2,
                                                        margin: const EdgeInsets.only(top: 7),
                                                        padding: const EdgeInsets.all(10),
                                                        decoration: BoxDecoration(
                                                          color: const Color.fromRGBO(142, 142, 147, 0.25),
                                                          borderRadius: BorderRadius.circular(4),
                                                        ),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                          children: [
                                                            Text(
                                                              paymentsType[index],
                                                              style: const TextStyle(
                                                                fontFamily: 'Sarabun',
                                                                fontSize: 20,
                                                                fontWeight: FontWeight.w500,
                                                                color: Color.fromRGBO(245, 247, 248, 1),
                                                              ),
                                                            ),
                                                            paymentsType[index] == typeCt.text
                                                                ? const Icon(Icons.done, color: Colors.white)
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
                                          child: Obx(() => IgnorePointer(
                                            child: DialogTextField(
                                              leadingIcon: SvgPicture.asset(
                                                'assets/icons/text_type_mate.svg',
                                                height: 12,
                                                fit: BoxFit.scaleDown,
                                              ),
                                              isError: errorType.value,
                                              mateCt: typeCt,
                                              helperText: 'Type',
                                              mateIcons: [SvgPicture.asset('assets/icons/bbottom_mate.svg')],
                                            ),
                                          )),
                                        ),
                                      );
                                    }),
                                    const SizedBox(height: 12),
                                    Obx(() => DialogTextField(
                                      leadingIcon: SvgPicture.asset(
                                        'assets/icons/text_amount_mate.svg',
                                        height: 15,
                                        fit: BoxFit.scaleDown,
                                      ),
                                      mateCt: amountCt,
                                      isError: errorAmount.value,
                                      formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))],
                                      helperText: 'Amount, \$',
                                      mateIcons: const [SizedBox()],
                                    )),
                                    const SizedBox(height: 12),
                                    DialogTextField(
                                      leadingIcon: SvgPicture.asset(
                                        'assets/icons/text_info_mate.svg',
                                        height: 15,
                                        fit: BoxFit.scaleDown,
                                      ),
                                      mateCt: infoCt,
                                      helperText: 'Little information',
                                      mateIcons: const [SizedBox()],
                                    ),
                                    const SizedBox(height: 12),
                                    Obx(() => DialogTextField(
                                      leadingIcon: SvgPicture.asset(
                                        'assets/icons/text_date_mate.svg',
                                        height: 17,
                                        fit: BoxFit.scaleDown,
                                      ),
                                      mateCt: dateCt,
                                      isError: errorDate.value,
                                      formatters: [DateTextFormatter()],
                                      helperText: 'Date',
                                      mateIcons: const [SizedBox()],
                                    )),
                                    const SizedBox(height: 12),
                                    Obx(() => DialogTextField(
                                      leadingIcon: SvgPicture.asset(
                                        'assets/icons/text_time_mate.svg',
                                        height: 18,
                                        fit: BoxFit.scaleDown,
                                      ),
                                      mateCt: timeCt,
                                      isError: errorTime.value,
                                      formatters: [TimeTextFormatter()],
                                      helperText: 'Time',
                                      mateIcons: const [SizedBox()],
                                    )),
                                    const SizedBox(height: 12),
                                    DialogTextField(
                                      leadingIcon: SvgPicture.asset(
                                        'assets/icons/text_remind_mate.svg',
                                        height: 19,
                                        fit: BoxFit.scaleDown,
                                      ),
                                      mateCt: remindCt,
                                      helperText: 'Remind in ... days',
                                      formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))],
                                      mateIcons: const [SizedBox()],
                                    ),
                                    const SizedBox(height: 20),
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
                                          if (dateCt.text.isEmpty || dateCt.text.length != 10) {
                                            errorDate.value = true;
                                            isError = true;
                                          } else {
                                            errorDate.value = false;
                                          }
                                          if (timeCt.text.isEmpty || timeCt.text.length != 5) {
                                            errorTime.value = true;
                                            isError = true;
                                          } else {
                                            errorTime.value = false;
                                          }

                                          if (!isError) {
                                            final paymentsCt = Get.find<MatePaymentsController>();
                                            paymentsCt.updatePaymnet(MatePaymentModel(
                                              id: matePaymentModel.id,
                                              name: nameCt.text,
                                              type: typeCt.text,
                                              amount: amountCt.text,
                                              info: infoCt.text,
                                              day: dateCt.text.split('.')[0],
                                              month: dateCt.text.split('.')[1],
                                              year: dateCt.text.split('.')[2],
                                              time: timeCt.text,
                                              remind: remindCt.text,
                                            ));
                                            onUpdate();
                                            Get.back();
                                          }
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 36),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(200),
                                            color: const Color.fromRGBO(255, 219, 39, 1),
                                          ),
                                          child: const Text(
                                            'Update',
                                            style: TextStyle(
                                              fontFamily: 'Sarabun',
                                              fontSize: 24,
                                              fontWeight: FontWeight.w600,
                                              color: Color.fromRGBO(24, 24, 24, 1),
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
                    onTap: () => Get.back(),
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
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}