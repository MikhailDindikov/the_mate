import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class MonthSelector extends StatelessWidget {
  final Rx<DateTime> selectedDate;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const MonthSelector({
    super.key,
    required this.selectedDate,
    required this.onPrevious,
    required this.onNext,
  });

  String get _mateMonth {
    switch (selectedDate.value.month) {
      case 1:
        return 'January';
      case 2:
        return 'February';
      case 3:
        return 'March';
      case 4:
        return 'April';
      case 5:
        return 'May';
      case 6:
        return 'June';
      case 7:
        return 'July';
      case 8:
        return 'August';
      case 9:
        return 'September';
      case 10:
        return 'October';
      case 11:
        return 'November';
      case 12:
        return 'December';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: onPrevious,
          child: Container(
            height: 43,
            width: 43,
            decoration: BoxDecoration(
              color: const Color.fromRGBO(142, 142, 147, 0.25),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset('assets/icons/prev_date_mate.svg'),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          height: 43,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color.fromRGBO(142, 142, 147, 0.25),
            borderRadius: BorderRadius.circular(200),
          ),
          child: Obx(
            () => Text(
              '$_mateMonth ${selectedDate.value.year}',
              style: const TextStyle(
                fontFamily: 'Sarabun',
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Color.fromRGBO(245, 247, 248, 1),
                height: 1,
                letterSpacing: 1,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: onNext,
          child: Container(
            height: 43,
            width: 43,
            decoration: BoxDecoration(
              color: const Color.fromRGBO(142, 142, 147, 0.25),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset('assets/icons/next_date_mate.svg'),
          ),
        ),
      ],
    );
  }
}