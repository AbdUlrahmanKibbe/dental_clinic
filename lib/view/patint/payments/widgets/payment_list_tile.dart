import 'package:flutter/material.dart';

class PaymentListTile extends StatelessWidget {
  final String title;
  final String date;
  final int amount;

  const PaymentListTile({
    required this.title,
    required this.date,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      subtitle: Text(date),
      trailing: Text('$amount ₺'),
    );
  }
}
