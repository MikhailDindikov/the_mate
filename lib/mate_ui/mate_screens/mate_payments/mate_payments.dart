import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_payments/mate_payment_card.dart';
import 'package:the_mate/mate_ui/widgets/mate_inner_drawer.dart';
import 'package:the_mate/mate_ui/widgets/payments/payment_filter_row.dart';
import 'package:the_mate/mate_ui/widgets/payments/payment_form_dialog.dart';
import 'package:the_mate/mate_ui/widgets/payments/create_payment_button.dart';
import 'package:the_mate/mate_controllers/mate_cases_controller.dart';
import 'package:the_mate/mate_controllers/mate_payments_controller.dart';
import 'package:the_mate/mate_controllers/mate_summary_controller.dart';
import 'package:the_mate/data/mate_models/mate_payment_model.dart';
import 'package:the_mate/mate_ui/mate_screens/mate_appbar.dart';

class MatePayments extends StatefulWidget {
  final GlobalKey<InnerDrawerState> drawerKey;
  const MatePayments({required this.drawerKey, super.key});

  @override
  State<MatePayments> createState() => _MatePaymentsState();
}

class _MatePaymentsState extends State<MatePayments> {
  final orderFilters = ['The latest', 'The newest'];
  final paymentsType = ['Rent', 'Credit', 'Another', 'Salary'];
  final monthFilters = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];
  final paymentsCt = Get.find<MatePaymentsController>();
  final casesCt = Get.find<MateCasesController>();
  final summaryCt = Get.find<MateSummaryController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      paymentsCt.getPayments();
    });
  }

  void _addPayment() {
    showDialog(
      context: context,
      barrierColor: Colors.transparent,
      builder: (context) => PaymentFormDialog(
        title: 'Let\'s create new payment:',
        buttonText: 'Create',
        onSubmit: (payment) {
          paymentsCt.addPaymnet(payment);
          _refreshData();
          Get.back();
        },
      ),
    );
  }

  void _updatePayment(MatePaymentModel matePaymentModel) {
    showDialog(
      context: context,
      barrierColor: Colors.transparent,
      builder: (context) => PaymentFormDialog(
        initialPayment: matePaymentModel,
        title: 'Let\'s update payment:',
        buttonText: 'Update',
        onSubmit: (payment) {
          paymentsCt.updatePaymnet(payment);
          _refreshData();
          Get.back();
        },
      ),
    );
  }

  void _refreshData() {
    casesCt.getAllCases();
    casesCt.getAllCasesDates();
    summaryCt.getSummary();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(24, 24, 24, 1),
      appBar: mateAppBar(widget.drawerKey),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Align(
            alignment: Alignment.center,
            child: Text(
              'Payments',
              style: TextStyle(
                fontFamily: 'Sarabun',
                fontSize: 32,
                fontWeight: FontWeight.w600,
                color: Color.fromRGBO(245, 247, 248, 1),
              ),
            ),
          ),
          const SizedBox(height: 20),
          PaymentFilterRow(
            orderFilters: orderFilters,
            monthFilters: monthFilters,
            orderType: paymentsCt.orderType,
            selectedMonth: paymentsCt.selMonth,
            onOrderChanged: () {
              paymentsCt.sortDate();
            },
            onMonthChanged: () {
              paymentsCt.getPayments();
            },
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                _buildPaymentsList(),
                _buildCreateButton(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentsList() {
    return GetBuilder(
      init: paymentsCt,
      builder: (_) {
        if (paymentsCt.matePayments.isEmpty) {
          return const SizedBox();
        } else {
          return ListView.separated(
            padding: const EdgeInsets.only(bottom: 90),
            itemCount: paymentsCt.matePayments.length,
            itemBuilder: (context, index) => MatePaymentCard(
              matePaymentModel: paymentsCt.matePayments[index],
              onUpdate: () => _updatePayment(paymentsCt.matePayments[index]),
              onDelete: () {
                paymentsCt.deletePaymnet(paymentsCt.matePayments[index]);
                _refreshData();
              },
            ),
            separatorBuilder: (context, index) => const SizedBox(height: 7),
          );
        }
      },
    );
  }

  Widget _buildCreateButton() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: CreatePaymentButton(
        onPressed: _addPayment,
        label: 'Create new payment',
      ),
    );
  }
}
