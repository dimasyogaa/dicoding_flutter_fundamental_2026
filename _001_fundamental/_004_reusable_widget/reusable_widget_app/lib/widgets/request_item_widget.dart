import 'package:flutter/material.dart';
import '../model/request_item.dart';

class RequestItemWidget extends StatelessWidget {
  final RequestItem requestItem;

  const RequestItemWidget({
    super.key,
    required this.requestItem,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 0, 8),
      child: _card(context),
    );
  }

  Widget _card(BuildContext context) {
    return Container(
      width: 140,
      height: 120,
      decoration: _cardDecoration(),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _iconImage(),
            const SizedBox(height: 8),
            _moneyText(context),
            const SizedBox(height: 4),
            _titleText(context),
          ],
        ),
      ),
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

  Widget _iconImage() {
    return Container(
      width: 44,
      height: 44,
      decoration: _iconDecoration(),
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            requestItem.image,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  BoxDecoration _iconDecoration() {
    return BoxDecoration(
      color: const Color(0x4C39D2C0),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: const Color(0xFF39D2C0),
      ),
    );
  }

  Widget _moneyText(BuildContext context) {
    return Text(
      requestItem.money,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: const Color(0xFF15161E),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
    );
  }

  Widget _titleText(BuildContext context) {
    return Text(
      requestItem.title,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: const Color(0xFF39D2C0),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
    );
  }
}
