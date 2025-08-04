import 'dart:math';

import 'package:flutter/material.dart';
import 'package:ibm_project/screens/result-screen.dart';
import 'package:ibm_project/utils/assets-data.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool ismale = true;
  double height = 180.00;
  num wieght = 50;
  num age = 24;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Scaffold(
        backgroundColor: ColorData.bgcolor,
        appBar: AppBar(
          title: Text('Bmindex'),
          backgroundColor: ColorData.bgcolor,
        ),
        body: SafeArea(
          child: Container(
            padding: EdgeInsets.all(15),
            child: Column(
              spacing: 15,
              children: [
                // gender
                Expanded(
                  child: Row(
                    spacing: 15,
                    children: [
                      // male
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            ismale = true;
                            setState(() {});
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color:
                                  ismale == true
                                      ? ColorData.buttoncolor
                                      : ColorData.boxcolor,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(Icons.male, size: 100),
                                SizedBox(height: 10),
                                Text('male', style: TextStyle(fontSize: 22)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // female
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            ismale = false;
                            setState(() {});
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color:
                                  ismale == false
                                      ? ColorData.buttoncolor
                                      : ColorData.boxcolor,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(Icons.female, size: 100),
                                SizedBox(height: 10),
                                Text('female', style: TextStyle(fontSize: 22)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // height
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: ColorData.boxcolor,
                      borderRadius: ConstWidgets.Kradius,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Height', style: ConstWidgets.Ksmtext),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              height.toStringAsFixed(1),
                              style: ConstWidgets.Kbigtext,
                            ),
                            Text(
                              'cm',
                              style: ConstWidgets.Ksmtext.copyWith(
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        Slider(
                          min: 20,
                          max: 250,
                          activeColor: ColorData.buttoncolor,
                          value: height,
                          onChanged: (value) {
                            height = value;
                            setState(() {});
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                // weight and height
                Expanded(
                  child: Row(
                    spacing: 15,
                    children: [
                      // wieght
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: ColorData.boxcolor,
                            borderRadius: ConstWidgets.Kradius,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Weight', style: ConstWidgets.Ksmtext),
                              ConstWidgets.K10height, // 10px height
                              Text(
                                wieght.toString(),
                                style: ConstWidgets.Kbigtext,
                              ),
                              ConstWidgets.K10height, // 10px height
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ElevatedButton(
                                    onPressed: () {
                                      wieght++;
                                      setState(() {});
                                    },
                                    child: Icon(Icons.add),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      if (wieght <= 5) {
                                        return;
                                      }
                                      wieght--;
                                      setState(() {});
                                    },
                                    child: Icon(Icons.remove),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Age
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: ColorData.boxcolor,
                            borderRadius: ConstWidgets.Kradius,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Age', style: ConstWidgets.Ksmtext),
                              ConstWidgets.K10height, // 10px height
                              Text(
                                age.toString(),
                                style: ConstWidgets.Kbigtext,
                              ),
                              ConstWidgets.K10height, // 10px height
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ElevatedButton(
                                    onPressed: () {
                                      age++;
                                      setState(() {});
                                    },
                                    child: Icon(Icons.add),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      if (age <= 1) {
                                        return;
                                      }
                                      age--;
                                      setState(() {});
                                    },
                                    child: Icon(Icons.remove),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // calc button
                InkWell(
                  onTap: () {
                    double result = wieght / pow((height / 100), 2);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ResultScreen(result: result),
                      ),
                    );
                  },
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      color: ColorData.buttoncolor,
                      borderRadius: ConstWidgets.Kradius,
                    ),
                    child: Center(
                      child: Text(
                        'Calculate',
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
      ),
    );
  }
}
