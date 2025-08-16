import 'package:flutter/material.dart';
import 'package:newseat/common/widgets/stripe_payment.dart';

class name extends StatefulWidget {
  const name({super.key});

  @override
  State<name> createState() => _nameState();
}

class _nameState extends State<name> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TextButton(
        onPressed: () {},
        child: Center(child: Text('purchase')),
      ),
    );
  }
}
