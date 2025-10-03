import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'otp_login_screen.dart';

class LoginOptionsScreen extends StatelessWidget {
  const LoginOptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),


              
              // Logo/Brand section
              Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.all(30),
                child: Image.asset(
                  "assets/images/icon_text.png",
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[200],
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported,
                          color: Colors.grey,
                          size: 40,
                        ),
                      ),
                    );
                  },
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Login options
              Container(
                  alignment: Alignment.center,
                  child: LoginOptionsList()),
            ],
          ),
        ),
      ),
    );
  }
}

class LoginOptionsList extends StatelessWidget {
  LoginOptionsList({super.key});

  final List<LoginOptionData> loginOptions = [
    LoginOptionData(
      title: 'Login as patient',
      imagePath: 'assets/images/option_1.png',
      onTap: () => Get.to(OtpLoginScreen()),
    ),
    LoginOptionData(
      title: 'Login as doctor',
      imagePath: 'assets/images/option_3.png',
      onTap: () => Get.to(OtpLoginScreen()),
    ),
    LoginOptionData(
      title: 'Login as student',
      imagePath: 'assets/images/option_2.png',
      onTap: () => Get.to(OtpLoginScreen()),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: loginOptions.map((option) => 
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: LoginOptionCard(data: option),
        ),
      ).toList(),
    );
  }
}

class LoginOptionCard extends StatelessWidget {
  final LoginOptionData data;

  const LoginOptionCard({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: data.onTap,
      child: Column(

        children: [
          // Image section
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              data.imagePath,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[200],
                  child: const Center(
                    child: Icon(
                      Icons.image_not_supported,
                      color: Colors.grey,
                      size: 40,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class LoginOptionData {
  final String title;
  final String imagePath;
  final VoidCallback onTap;

  LoginOptionData({
    required this.title,
    required this.imagePath,
    required this.onTap,
  });
}