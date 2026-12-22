import 'package:flutter/material.dart';

class CheckPoints extends StatelessWidget {
  const CheckPoints({
    Key? key, // Fix 1: Use Key? key instead of super.key
    this.checkTill = 1,
    this.checkPoints,
    this.checkPointFilledColor,
  }) : super(key: key); // Fix 1: Use Key? key instead of super.key

  final int? checkTill;
  final List<String>? checkPoints;
  final Color? checkPointFilledColor;
  final double circleDia = 32;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (c, s) {
        final double cWidth = ((s.maxWidth - (32.0 * checkPoints!.length)) /
            checkPoints!
                .length); // Fix 2: Use checkPoints!.length instead of (checkPoints!.length - 1)

        return SizedBox(
          height: 56,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: checkPoints!.map(
                    (e) {
                      int index = checkPoints!.indexOf(e);
                      return SizedBox(
                        height: circleDia,
                        child: Row(
                          children: [
                            Container(
                              width: circleDia,
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: index <= checkTill!
                                    ? checkPointFilledColor
                                    : checkPointFilledColor!.withOpacity(0.2),
                              ),
                              child: const Icon(
                                Icons.done,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                            index != (checkPoints!.length - 1)
                                ? Container(
                                    color: index < checkTill!
                                        ? checkPointFilledColor
                                        : checkPointFilledColor!
                                            .withOpacity(0.2),
                                    height: 4,
                                    width: cWidth,
                                  )
                                : Container()
                          ],
                        ),
                      );
                    },
                  ).toList(), // Added toList() to avoid runtime error
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: checkPoints!.map(
                    (e) {
                      return Text(
                        e,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ).toList(),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
