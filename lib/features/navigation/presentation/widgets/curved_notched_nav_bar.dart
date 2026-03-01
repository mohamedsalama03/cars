import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:car_showcase/features/navigation/domain/nav_item_data.dart';

class CurvedNotchedNavBar extends StatelessWidget {
  const CurvedNotchedNavBar({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onTap,
  });

  final int currentIndex;
  final List<NavItemData> items;
  final ValueChanged<int> onTap;

  double _bubbleOffset(int index, double slotWidth, double centerGap) {
    if (index < 2) {
      return index * slotWidth;
    }
    return (index * slotWidth) + centerGap;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 14),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Color(0x33000E2C),
              blurRadius: 24,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(34),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF03163D).withValues(alpha: 0.88),
                    const Color(0xFF04295E).withValues(alpha: 0.88),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(34),
                border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
              ),
              child: BottomAppBar(
                elevation: 0,
                color: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                notchMargin: 9,
                clipBehavior: Clip.antiAlias,
                padding: EdgeInsets.zero,
                shape: const AutomaticNotchedShape(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(34)),
                  ),
                  StadiumBorder(),
                ),
                child: SizedBox(
                  height: 84,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      const centerGap = 82.0;
                      final slotWidth = (constraints.maxWidth - centerGap) / 4;
                      final bubbleLeft =
                          _bubbleOffset(currentIndex, slotWidth, centerGap) + 6;

                      return Stack(
                        children: [
                          Positioned(
                            left: 14,
                            right: 14,
                            top: 1,
                            child: Container(
                              height: 1,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.white.withValues(alpha: 0),
                                    Colors.white.withValues(alpha: 0.42),
                                    Colors.white.withValues(alpha: 0),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 340),
                            curve: Curves.easeOutCubic,
                            left: bubbleLeft,
                            top: 16,
                            width: slotWidth - 12,
                            height: 48,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF2E8DFF),
                                    Color(0xFF0A5BFF),
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.2),
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x550A5BFF),
                                    blurRadius: 12,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: slotWidth,
                                child: CurvedNavButton(
                                  item: items[0],
                                  selected: currentIndex == 0,
                                  onTap: () => onTap(0),
                                ),
                              ),
                              SizedBox(
                                width: slotWidth,
                                child: CurvedNavButton(
                                  item: items[1],
                                  selected: currentIndex == 1,
                                  onTap: () => onTap(1),
                                ),
                              ),
                              const SizedBox(width: centerGap),
                              SizedBox(
                                width: slotWidth,
                                child: CurvedNavButton(
                                  item: items[2],
                                  selected: currentIndex == 2,
                                  onTap: () => onTap(2),
                                ),
                              ),
                              SizedBox(
                                width: slotWidth,
                                child: CurvedNavButton(
                                  item: items[3],
                                  selected: currentIndex == 3,
                                  onTap: () => onTap(3),
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CurvedNavButton extends StatelessWidget {
  const CurvedNavButton({
    super.key,
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final NavItemData item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOut,
              scale: selected ? 1.06 : 1,
              child: Icon(
                item.icon,
                size: 19,
                color: selected
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.74),
              ),
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 260),
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: selected
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.7),
              ),
              child: Text(item.label),
            ),
            const SizedBox(height: 3),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 240),
              opacity: selected ? 1 : 0,
              child: Container(
                width: 13,
                height: 2,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF9E43),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
