import 'package:flutter/material.dart';
import 'package:test/utils/utils.dart';

class ButtonWidget extends StatelessWidget {
  final bool isColor;
  final String? icon;
  final String title;
  final VoidCallback onTap;
  final bool? border;
  ButtonWidget({
    required this.isColor,
    required this.title,
    this.icon,
    required this.onTap,
    this.border = true,
  });
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.maxFinite,
        height: 60,
        decoration: BoxDecoration(
          border: Border.all(
            color: border == null || border == true
                ? isColor
                      ? Color.fromARGB(255, 120, 36, 199)
                      : Color.fromARGB(255, 222, 222, 222)
                : Colors.white,
          ),
          color: isColor ? Color.fromARGB(255, 120, 36, 199) : Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Spacer(),
            if (icon != null)
              SizedBox(
                height: 20,
                width: 20,
                child: Image.asset(icon ?? "", fit: BoxFit.fill),
              ),
            gapW8,
            Text(
              title,
              textAlign: TextAlign.center,
              style: isColor
                  ? FontStyles.colorButton()
                  : FontStyles.outlinedButton(),
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
