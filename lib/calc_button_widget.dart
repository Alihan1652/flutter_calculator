import 'package:flutter/material.dart';

class CalcButtonWidget extends StatefulWidget {
  final String text;
  final Function()? onTap;
  final Color? color;
  final Color? textColor;
  final double? width;

  const CalcButtonWidget({
    super.key,
    required this.text,
    this.onTap,
    this.color,
    this.textColor,
    this.width,
  });

  @override
  State<CalcButtonWidget> createState() => _CalcButtonWidgetState();
}

class _CalcButtonWidgetState extends State<CalcButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.all(8),
        height: 70,
        width: 70,

        decoration: BoxDecoration(
          color: widget.color ?? Colors.white,
          borderRadius: BorderRadius.circular(16),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              offset: const Offset(4, 4),
              blurRadius: 10,
            ),
            BoxShadow(
              color: Colors.white.withOpacity(0.8),
              offset: const Offset(-4, -4),
              blurRadius: 10,
            ),
          ],
        ),

        alignment: Alignment.center,

        child: Text(
          widget.text,
          style: TextStyle(
            fontSize: 22,
            color: widget.textColor ?? Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
