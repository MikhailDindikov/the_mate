import 'package:flutter/material.dart';

class ExpenseSummaryCard extends StatelessWidget {
  final String label;
  final double amount;
  final Color color;

  const ExpenseSummaryCard({
    super.key,
    required this.label,
    required this.amount,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(36, 36, 36, 1),
        borderRadius: BorderRadius.circular(23),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                height: 10,
                width: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color,
                ),
              ),
              const SizedBox(width: 5),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: amount.toString(),
                      style: const TextStyle(
                        fontFamily: 'Sarabun',
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Color.fromRGBO(245, 247, 248, 1),
                        height: 1,
                      ),
                    ),
                    const TextSpan(
                      text: '\$',
                      style: TextStyle(
                        fontFamily: 'Sarabun',
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Color.fromRGBO(245, 247, 248, 1),
                        height: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Sarabun',
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Color.fromRGBO(142, 142, 147, 1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ExpenseSummaryRow extends StatelessWidget {
  final double salary;
  final double rent;
  final double credit;
  final double another;

  const ExpenseSummaryRow({
    super.key,
    required this.salary,
    required this.rent,
    required this.credit,
    required this.another,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ExpenseSummaryCard(
              label: 'Salary',
              amount: salary,
              color: const Color.fromRGBO(11, 220, 243, 1),
            ),
            const SizedBox(width: 10),
            ExpenseSummaryCard(
              label: 'Rent',
              amount: rent,
              color: const Color.fromRGBO(26, 174, 0, 1),
            ),
            const SizedBox(width: 10),
            ExpenseSummaryCard(
              label: 'Credit',
              amount: credit,
              color: const Color.fromRGBO(243, 143, 21, 1),
            ),
            const SizedBox(width: 10),
            ExpenseSummaryCard(
              label: 'Another',
              amount: another,
              color: const Color.fromRGBO(255, 26, 114, 1),
            ),
          ],
        ),
      ),
    );
  }
}