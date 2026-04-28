import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:popover/popover.dart';

class PaymentFilterRow extends StatelessWidget {
  final List<String> orderFilters;
  final List<String> monthFilters;
  final RxInt orderType;
  final RxInt selectedMonth;
  final VoidCallback onOrderChanged;
  final VoidCallback onMonthChanged;

  const PaymentFilterRow({
    super.key,
    required this.orderFilters,
    required this.monthFilters,
    required this.orderType,
    required this.selectedMonth,
    required this.onOrderChanged,
    required this.onMonthChanged,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Row(
          children: [
            Expanded(child: _buildOrderFilter()),
            const SizedBox(width: 10),
            Expanded(child: _buildMonthFilter()),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderFilter() {
    return Builder(builder: (c) {
      return GestureDetector(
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(
                    orderFilters.length,
                    (index) => GestureDetector(
                      onTap: () {
                        onOrderChanged();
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
                              orderFilters[index],
                              style: const TextStyle(
                                fontFamily: 'Sarabun',
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                color: Color.fromRGBO(245, 247, 248, 1),
                              ),
                            ),
                            Obx(
                              () => index == orderType.value
                                  ? const Icon(Icons.done, color: Colors.white)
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
          padding: const EdgeInsets.only(top: 7, bottom: 7, left: 15, right: 20),
          decoration: BoxDecoration(
            color: const Color.fromRGBO(142, 142, 147, 0.25),
            borderRadius: BorderRadius.circular(200),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(
                () => Text(
                  orderFilters[orderType.value],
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
    });
  }

  Widget _buildMonthFilter() {
    return Builder(builder: (c) {
      return GestureDetector(
        onTap: () {
          showPopover(
            context: c,
            direction: PopoverDirection.bottom,
            radius: 23,
            height: 200,
            backgroundColor: const Color.fromRGBO(24, 24, 24, 1),
            bodyBuilder: (popoverCtx) => Container(
              padding: const EdgeInsets.only(top: 0, bottom: 7, left: 15, right: 20),
              child: IntrinsicHeight(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(
                      monthFilters.length,
                      (index) => GestureDetector(
                        onTap: () {
                          onMonthChanged();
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
                                monthFilters[index],
                                style: const TextStyle(
                                  fontFamily: 'Sarabun',
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: Color.fromRGBO(245, 247, 248, 1),
                                ),
                              ),
                              Obx(
                                () => index == selectedMonth.value - 1
                                    ? const Icon(Icons.done, color: Colors.white)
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
          padding: const EdgeInsets.only(top: 7, bottom: 7, left: 15, right: 20),
          decoration: BoxDecoration(
            color: const Color.fromRGBO(142, 142, 147, 0.25),
            borderRadius: BorderRadius.circular(200),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(
                () => Text(
                  monthFilters[selectedMonth.value - 1],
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
    });
  }
}