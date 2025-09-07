import 'package:bmi_calculator/core/colors.dart';
import 'package:bmi_calculator/widgets/gender_card.dart';
import 'package:bmi_calculator/widgets/mainbutton.dart';
import 'package:bmi_calculator/widgets/weightAgeCard.dart';
import 'package:flutter/material.dart';
import 'package:bmi_calculator/pages/result_screen.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  int weight = 60;
  int age = 24;
  int height = 170;
  bool ismale = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolors.bgcolor,
        title: const Text(
          'BMI Calculator',
          style: TextStyle(color: Appcolors.whitecolor),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          spacing: 10,
          children: [
            //male and female
            maleandfemale(),

            //height
            heightUi(),

            // weight and ages
            weightAndage(),

            //button
            Mainbutton(
              onTap: () {
                double result = weight / (height * height * 0.0001);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResultScreen(result: result),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Expanded heightUi() {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: Appcolors.secondarycolor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            Text(
              'Height',
              style: TextStyle(color: Appcolors.whitecolor, fontSize: 18),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  height.toString(),
                  style: TextStyle(
                    color: Appcolors.whitecolor,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('cm', style: TextStyle(color: Appcolors.whitecolor)),
              ],
            ),
            Slider(
              value: height.toDouble(),
              min: 80,
              max: 220,
              onChanged: (value) {
                setState(() {
                  height = value.toInt();
                });
              },
              activeColor: Appcolors.primarycolor,
              inactiveColor: Appcolors.greycolor,
            ),
          ],
        ),
      ),
    );
  }

  Expanded maleandfemale() {
    return Expanded(
      child: Row(
        spacing: 10,
        children: [
          GenderCard(
            title: 'Male',
            icon: Icons.male,
            color: ismale ? Appcolors.primarycolor : Appcolors.secondarycolor,
            onTap: () {
              setState(() {
                ismale = true;
              });
            },
          ),

          GenderCard(
            title: 'Female',
            icon: Icons.female,
            color: !ismale ? Appcolors.primarycolor : Appcolors.secondarycolor,
            onTap: () {
              setState(() {
                ismale = false;
              });
            },
          ),
        ],
      ),
    );
  }

  Expanded weightAndage() {
    return Expanded(
      child: Row(
        spacing: 10,
        children: [
          WeightAgeCard(
            title: ' weight',
            value: weight,
            onAdd: () {
              setState(() {
                weight++;
              });
            },
            onRemove: () {
              if (weight > 45) {
                return setState(() {
                  weight--;
                });
              }
            },
          ),
          WeightAgeCard(
            title: 'Age',
            value: age,
            onAdd: () {
              setState(() {
                age++;
              });
            },
            onRemove: () {
              if (age > 18) {
                setState(() {
                  age--;
                });
              }
            },
          ),
        ],
      ),
    );
  }
}
