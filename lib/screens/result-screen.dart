import 'package:flutter/material.dart';
import 'package:ibm_project/utils/assets-data.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.result});
  final double result;

  @override
  Widget build(BuildContext context) {
    String type = '';
    Color color = Colors.white;
    String advice = '';
    if (result < 16) {
      type = 'Severe Thinness';
      color = Colors.redAccent;
      advice =
          'You need to gain weight safely\nseek medical advice and eat nutrient-rich foods.';
    } else if (result >= 16 && result <= 17) {
      type = 'Moderate Thinness';
      color = Colors.orange;
      advice =
          'Try to increase your calorie intake with healthy meals and regular eating habits.';
    } else if (result > 17 && result <= 18.5) {
      type = 'Mild Thinness';
      color = Colors.greenAccent;
      advice =
          'Focus on balanced meals and steady weight gain through nutritious food.';
    } else if (result > 18.5 && result <= 25) {
      type = 'Normal';
      color = ColorData.green;
      advice =
          'Great job! Maintain your healthy weight with a balanced lifestyle.';
    } else if (result > 25 && result <= 30) {
      type = 'Overweight';
      color = Colors.orangeAccent;
      advice =
          'Start making small lifestyle changes to manage your weight effectively.';
    } else if (result > 30 && result <= 35) {
      type = 'Obese Class I';
      color = Colors.orange;
      advice =
          'Adopt healthier habits to reduce health risks and improve your well-being.';
    } else if (result > 35 && result <= 40) {
      type = 'Obese Class II';
      color = Colors.redAccent;
      advice =
          'Consider structured weight loss with professional guidance and support.';
    } else if (result > 40) {
      type = 'Obese Class III';
      color = Colors.red;
      advice =
          'Seek medical help for a tailored plan to improve your health and quality of life.';
    }
    return Scaffold(
      backgroundColor: ColorData.bgcolor,
      appBar: AppBar(),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 15,
            children: [
              SizedBox(height: 20),
              Text(
                'Your result',
                style: ConstWidgets.Kbigtext.copyWith(
                  fontWeight: FontWeight.normal,
                ),
              ),
              SizedBox(height: 20),
              // result box
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: ColorData.boxcolor,
                    borderRadius: ConstWidgets.Kradius,
                  ),
                  child: Column(
                    spacing: 80,
                    children: [
                      SizedBox(height: 20),
                      // type
                      Text(
                        type,
                        style: ConstWidgets.Ksmtext.copyWith(
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                      // result
                      Text(
                        result.toStringAsFixed(1),
                        style: ConstWidgets.Kbigtext.copyWith(
                          fontSize: 80,
                          color: color,
                        ),
                      ),
                      // device
                      Text(advice, style: ConstWidgets.Ksmtext),
                    ],
                  ),
                ),
              ),
              // recalc button
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: ColorData.buttoncolor,
                    borderRadius: ConstWidgets.Kradius,
                  ),
                  child: Center(
                    child: Text(
                      'Recalculate',
                      style: ConstWidgets.Ksmtext.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
