import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fitness/common/Color_extention.dart';

enum RoundButtonType { primary, line }

class RoundButton extends StatelessWidget {
  final String title;
  final RoundButtonType type;
  final double height;
  final double fontSize;
  final FontWeight fontweight;
  final double width;
  final VoidCallback onPressed;
  const RoundButton({
    super.key,
    required this.title,
    this.type = RoundButtonType.primary,
    this.height = 50,
    this.fontSize = 14,
    this.fontweight = FontWeight.w600,
    this.width = double.maxFinite,
    required this.onPressed,
  });

  @override
Widget build(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: MaterialButton(
      onPressed: onPressed,
      minWidth: width,
      elevation: 0,
      color: type == RoundButtonType.primary
          ? ColorExtention.primary
          : ColorExtention.txtBG,
      height: height,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18.0),
        side: type == RoundButtonType.line
            ? const BorderSide(
                width: 1,
                
              )
            : BorderSide.none,
      ),
      child: Text(
        title,
        style: TextStyle(
          color: type == RoundButtonType.primary
              ? ColorExtention.primary
              : ColorExtention.btnSecondaryText,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}

}
