import 'package:flutter/material.dart';
import 'package:task_3/screen/result_page.dart';
import 'package:task_3/widget/gender_card.dart';
import 'package:task_3/widget/round_icon_button.dart';

enum Gender { male, female }

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  Gender? selectedGender;
  double height = 180;
  int weight = 50;
  int age = 24;

  double calculateBMI() {
    double h = height / 100;
    return weight / (h * h);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0A0E21),

      appBar: AppBar(
        backgroundColor: const Color(0xff0A0E21),
        elevation: 0,
        title: const Text("BmiIndex"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
          
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedGender = Gender.male;
                      });
                    },
                    child: GenderCard(
                      icon: Icons.male,
                      text: "male",
                      color: selectedGender == Gender.male
                          ? const Color(0xffEB1555)
                          : const Color(0xff1D1E33),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedGender = Gender.female;
                      });
                    },
                    child: GenderCard(
                      icon: Icons.female,
                      text: "female",
                      color: selectedGender == Gender.female
                          ? const Color(0xffEB1555)
                          : const Color(0xff1D1E33),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

           
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xff1D1E33),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  const Text("Height", style: TextStyle(color: Colors.white70)),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        height.toInt().toString(),
                        style: const TextStyle(
                          fontSize: 40,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Text(" cm", style: TextStyle(color: Colors.white)),
                    ],
                  ),

                  Slider(
                    value: height,
                    min: 100,
                    max: 220,
                    activeColor: const Color(0xffEB1555),
                    inactiveColor: Colors.grey,
                    onChanged: (value) {
                      setState(() {
                        height = value;
                      });
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: const Color(0xff1D1E33),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "Weight",
                          style: TextStyle(color: Colors.white70),
                        ),

                        Text(
                          "$weight",
                          style: const TextStyle(
                            fontSize: 40,
                            color: Colors.white,
                          ),
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoundIconButton(
                              icon: Icons.remove,
                              onTap: () {
                                setState(() {
                                  weight--;
                                });
                              },
                            ),

                            const SizedBox(width: 10),

                            RoundIconButton(
                              icon: Icons.add,
                              onTap: () {
                                setState(() {
                                  weight++;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: const Color(0xff1D1E33),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "Age",
                          style: TextStyle(color: Colors.white70),
                        ),

                        Text(
                          "$age",
                          style: const TextStyle(
                            fontSize: 40,
                            color: Colors.white,
                          ),
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoundIconButton(
                              icon: Icons.remove,
                              onTap: () {
                                setState(() {
                                  age--;
                                });
                              },
                            ),

                            const SizedBox(width: 10),

                            RoundIconButton(
                              icon: Icons.add,
                              onTap: () {
                                setState(() {
                                  age++;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const Spacer(),

           
            GestureDetector(
              onTap: () {
                double bmi = calculateBMI();

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResultScreen(bmi: bmi),
                  ),
                );
              },
              child: Container(
                height: 60,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xffEB1555),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text(
                    "Calculate",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
