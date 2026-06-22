// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, avoid_unnecessary_containers, unused_local_variable, file_names

import 'package:flutter/material.dart';

import 'package:get_x/get_core/src/get_main.dart';
import 'package:get_x/get_instance/src/extension_instance.dart';
import 'package:get_x/get_navigation/src/extension_navigation.dart';
import 'package:get_x/get_navigation/src/snackbar/snackbar.dart';

import 'package:lottie/lottie.dart';

import '../../Utils/appconstant.dart';
import '../../controllers/forget-password-controller.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final ForgerPasswordController forgerPasswordController =
  Get.put(ForgerPasswordController());

  TextEditingController userEmail = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(
          backgroundColor: AppConstant.appScendoryColor,
          centerTitle: true,
          title: Text(
            "Forget Password",
            style: TextStyle(color: AppConstant.appTextColor),
          ),
        ),
        body: Column(
          children: [
            Card(
              child: Text('')
            ),

            SizedBox(height: Get.height / 20),

            Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextFormField(
                controller: userEmail,
                cursorColor: AppConstant.appScendoryColor,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Email",
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
            ),

            SizedBox(height: Get.height / 20),

            Container(
              width: Get.width / 2,
              height: Get.height / 18,
              decoration: BoxDecoration(
                color: AppConstant.appScendoryColor,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: TextButton(
                child: Text(
                  "Forget",
                  style: TextStyle(color: AppConstant.appTextColor),
                ),
                onPressed: () {
                  String email = userEmail.text.trim();

                  if (email.isEmpty) {
                    Get.snackbar(
                      "Error",
                      "Please enter email",
                      snackPosition: SnackPosition.bottom,
                      backgroundColor: AppConstant.appScendoryColor,
                      colorText: AppConstant.appTextColor,
                    );
                  } else {
                    forgerPasswordController.ForgetPasswordMethod(email);
                  }
                },
              ),
            ),
          ],
        ),
    );
  }
}


