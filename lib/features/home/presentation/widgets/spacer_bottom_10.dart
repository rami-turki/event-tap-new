import 'package:flutter/material.dart';

class SpacerBottom10 extends StatelessWidget {
  final Widget? child;
  const SpacerBottom10({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: child ?? SizedBox.shrink(),
    );
  }
}
