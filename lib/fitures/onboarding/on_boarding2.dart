import 'package:flutter/material.dart';
import 'package:ws_skl1/fitures/home/screens/home_screen.dart';
import 'package:ws_skl1/preference/colors.dart';

class OnBoarding2 extends StatefulWidget {
  const OnBoarding2({super.key});

  @override
  State<OnBoarding2> createState() => _OnBoarding2State();
}

class _OnBoarding2State extends State<OnBoarding2> {
  final _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset("assets/images/WS_bg2.png", fit: BoxFit.contain),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  Text(
                    "Mau Kenalan, Boleh ?",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xffD7500A),
                    ),
                  ),
                  SizedBox(height: 20),
                  Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0xA3D74E0A),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 20,
                          ),
                          child: TextFormField(
                            controller: _nameController,
                            style: TextStyle(color: Color(0xffffffff)),
                            decoration: InputDecoration.collapsed(
                              hintText: "Nama Kamu Siapa ?",
                              hintStyle: TextStyle(color: Colors.white70),
                            ),
                            cursorColor: Color(0xffffffff),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          String nameController = _nameController.text;
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  HomeScreen(name: nameController),
                            ),
                            (route) => false,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            horizontal: 70,
                            vertical: 20,
                          ),
                          backgroundColor: Color(0xffD7500A),
                          foregroundColor: Color(0xffffffff),
                        ),
                        child: Text("Selasai"),
                      ),
                    ],
                  ),
                  SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 10,
                        width: 40,
                        decoration: BoxDecoration(
                          color: MainColor.primary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      SizedBox(width: 10),
                      Container(
                        height: 10,
                        width: 40,
                        decoration: BoxDecoration(
                          color: MainColor.primary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
