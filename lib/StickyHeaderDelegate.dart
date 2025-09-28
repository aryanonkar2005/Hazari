import 'package:flutter/material.dart';

class StickyHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;

  StickyHeaderDelegate({required this.child});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Material(
      elevation: overlapsContent ? 4 : 0,
      textStyle: TextStyle(color: Theme.of(context).colorScheme.onPrimary),
      color: Theme.of(context).colorScheme.primary,
      child: child,
    );
  }

  @override
  double get maxExtent => childPreferredHeight;
  @override
  double get minExtent => childPreferredHeight;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }

  double get childPreferredHeight {
    return 40;
  }
}
