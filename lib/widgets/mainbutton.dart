import 'package:bmi_calculator/core/colors.dart';
import 'package:flutter/material.dart';


class Mainbutton extends StatelessWidget {
  const Mainbutton({ super.key,required this.onTap});
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Appcolors.primarycolor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed:onTap,
        child: Text(
          'Calculate',
          style: TextStyle(
            color: Appcolors.whitecolor,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
