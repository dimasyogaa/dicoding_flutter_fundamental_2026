import 'package:flutter/material.dart';
import '../widgets/header.dart';
import '../widgets/request_item_widget.dart';
import '../widgets/transaction_item_widget.dart';
import '../model/request_item.dart';
import '../model/transaction_item.dart';

class ListBudgetScreen extends StatelessWidget {
  const ListBudgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _appBar(context),
      body: _body(context),
    );
  }

  PreferredSizeWidget _appBar(BuildContext context) => AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Trip Budget',
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: const Color(0xFF15161E),
                fontSize: 32,
                fontWeight: FontWeight.normal,
              ),
        ),
        actions: const [],
        centerTitle: false,
        elevation: 0,
      );

  Widget _body(BuildContext context) {
    return SafeArea(
      top: true,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(1, 0, 0, 0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              _balanceCard(context),
              _sectionHeader(
                alignment: const AlignmentDirectional(-1, 0),
                child: const Header(
                  text: 'Recent Request',
                  padding: EdgeInsetsDirectional.fromSTEB(16, 12, 16, 0),
                ),
              ),
              _recentRequestList(),
              _sectionHeader(
                alignment: const AlignmentDirectional(-1, 0),
                child: const Header(
                  text: 'Transaction',
                  padding: EdgeInsetsDirectional.fromSTEB(16, 4, 16, 8),
                ),
              ),
              _transactionList(),
            ],
          ),
        ),
      ),
    );
  }

  // ====== sections ======

  Widget _balanceCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 0),
      child: Container(
        width: double.infinity,
        decoration: _cardDecoration(),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _balanceInfo(context),
              _requestButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _balanceInfo(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Header(
          text: 'Available Balance',
          padding: EdgeInsetsDirectional.fromSTEB(0, 4, 0, 0),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(0, 12, 0, 0),
          child: Text(
            '\$200.50',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: const Color(0xFF15161E),
                  fontSize: 36,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ],
    );
  }

  Widget _requestButton() {
    return FilledButton(
      onPressed: () async {},
      child: const Text('Request'),
    );
  }

  Widget _recentRequestList() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (var requestItem in requestItemList) ...[
              RequestItemWidget(requestItem: requestItem),
              const SizedBox(width: 12),
            ],
          ],
        ),
      ),
    );
  }

  Widget _transactionList() {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 44),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          for (var transactionItem in transactionItemList)
            TransactionItemWidget(transactionItem: transactionItem),
        ],
      ),
    );
  }

  // ====== helpers ======

  Widget _sectionHeader({
    required AlignmentDirectional alignment,
    required Widget child,
  }) {
    return Align(
      alignment: alignment,
      child: child,
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: const Color(0xFFE5E7EB),
        width: 2,
      ),
    );
  }
}
