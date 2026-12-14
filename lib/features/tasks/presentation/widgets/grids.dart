import 'package:flutter/material.dart';

class Grids extends StatelessWidget {
  final Widget text;
  final Widget? text2;
  final Icon icon;
  final Color? color;
  const Grids({
    super.key,
    required this.text,
    required this.icon,
    required this.text2,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final s80 = MediaQuery.sizeOf(context).width * 0.27;
    final s85 = MediaQuery.sizeOf(context).width * 0.28;
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Card(
          elevation: 1,
          child: Container(
            height: s80,
            width: s85,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    maxRadius: 15,
                    backgroundColor: color ?? Colors.transparent,
                    child: icon,
                  ),
                  text,
                  ?text2,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}