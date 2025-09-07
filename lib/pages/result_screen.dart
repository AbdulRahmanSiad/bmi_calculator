import 'package:bmi_calculator/core/colors.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.result});
  final double result;

  String getCategory() {
    if (result < 18.5) {
      return 'NORMAL'; 
    } else if (result >= 18.5 && result < 24.9) {
      return 'NORMAL';
    } else if (result >= 25 && result < 29.9) {
      return 'OVERWEIGHT';
    } else {
      return 'OBESE';
    }
  }

  String getInterpretation() {
    if (result < 18.5) {
      return 'you are underweight, try to eat a balanced diet.';
    } else if (result >= 18.5 && result < 24.9) {
      return 'your body weight is absolutely normal,\ngood job! 💪';
    } else if (result >= 25 && result < 29.9) {
      return 'you are overweight, consider exercising more.';
    } else {
      return 'your bmi is in the obese range, please consult a doctor for advice.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.bgcolor,
      appBar: AppBar(
        backgroundColor: Appcolors.bgcolor,
        foregroundColor: Appcolors.whitecolor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 24, top: 0, bottom: 16),
            child: Text(
              'Your result',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Appcolors.secondarycolor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    getCategory(),
                    style: TextStyle(
                      color: Appcolors.greencolor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 56),
                  Text(
                    result.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 70,
                      fontWeight: FontWeight.normal,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 60),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        getInterpretation(),
                        style: TextStyle(
                          color: Appcolors.whitecolor.withOpacity(0.7),
                          fontSize: 13,
                          fontWeight: FontWeight.normal,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Appcolors.primarycolor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Recalculate',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
