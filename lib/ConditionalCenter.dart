import 'package:flutter/material.dart';

class ConditionalCenter extends StatefulWidget {
  final bool shouldCenter;
  final Widget child;

  const ConditionalCenter({
    Key? key,
    required this.shouldCenter,
    required this.child,
  }) : super(key: key);

  @override
  _ConditionalCenterState createState() => _ConditionalCenterState();
}

class _ConditionalCenterState extends State<ConditionalCenter> {
  @override
  Widget build(BuildContext context) {
    return widget.shouldCenter
        ? Center(child: widget.child)
        : widget.child;
  }
}
