import 'package:flutter/material.dart';
import 'package:iti_project/core/colors.dart' show AppColors;
import 'package:iti_project/core/customtext.dart' show CustomText;


class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key,
      required this.title,
      required this.onTab,
      this.width,
      this.height,
      this.buttonColor,
      this.rowItemsColor,
      this.inTracking = false,
      this.radius = 15.0,
      this.leading,
      this.fontSize,
      this.border,
      this.isBold});

  final VoidCallback onTab;
  final String title;
  final double? width;
  final double? height;
  final double? fontSize;

  final Color? buttonColor;
  final bool inTracking;
  final Color? rowItemsColor;
  final double radius;
  final Widget? leading;
  final bool? isBold;
  final Border? border;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return SizedBox(
      height: height ?? 60,
      width: width ?? size.width,
      child: GestureDetector(
        onTap: onTab,
        child: Stack(
          children: [
            Container(
              height: height ?? 60,
              width: width ?? size.width * 0.8,
              decoration: BoxDecoration(
                color: buttonColor ?? AppColors.primary,
                borderRadius: BorderRadius.circular(radius),
                border: border,
              ),
              child: leading != null
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        leading!,
                        const SizedBox(
                          width: 10,
                        ),
                        FittedBox(
                          child: CustomText(
                            title,
                            fontSize: fontSize ?? 18,
                            color: rowItemsColor ?? Colors.white,
                            height: 2,
                            weight: FontWeight.bold,
                          ),
                        ),
                      ],
                    )
                  : Center(
                      child: CustomText(
                        title,
                        // height: 1,
                        weight: isBold != null && isBold == true
                            ? FontWeight.bold
                            : FontWeight.normal,
                        height: 2,
                        fontSize: fontSize ?? 18,
                        color: rowItemsColor ?? Colors.white,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
