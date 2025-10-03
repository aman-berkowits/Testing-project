import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import '../controllers/login_with_otp_controller.dart';

class OtpLoginScreen extends StatefulWidget {
  const OtpLoginScreen({super.key});

  @override
  State<OtpLoginScreen> createState() => _OtpLoginScreenState();
}

class _OtpLoginScreenState extends State<OtpLoginScreen> {
  final OtpLoginController controller = Get.put(OtpLoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Obx(() => controller.showOtpView.value
            ? _buildOtpView()
            : _buildPhoneView()),
      ),
    );
  }

  Widget _buildPhoneView() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          const SizedBox(height: 60),

          // Title
          const Text(
            'Login',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 8),

          // Subtitle
          Text(
            'Welcome To berkowits',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),

          const SizedBox(height: 40),

          // Phone Number section
          const Text(
            'Phone Number',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'Please login with your phone number',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),

          const SizedBox(height: 20),

          // Phone number input
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: TextField(
              controller: controller.phoneTextField,
              keyboardType: TextInputType.phone,
              onChanged: (value) {
                controller.phoneNumber.value = value;
              },
              decoration: InputDecoration(
                hintText: '+91 9999999999',
                hintStyle: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 16,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(16),
              ),
            ),
          ),

          SizedBox(height: MediaQuery.of(context).size.height * 0.25),

          // Send OTP button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: Obx(() => ElevatedButton(
              onPressed: controller.isLoadingSendOtp.value
                  ? null
                  : () {
                      FocusScope.of(context).unfocus();
                      controller.sendOtp();
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7DD1B8),
                foregroundColor: Colors.black,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
              child: controller.isLoadingSendOtp.value
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: Colors.black,
                        strokeWidth: 2,
                      ),
                    )
                  : const Text(
                      'Send OTP',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            )),
          ),

          const SizedBox(height: 32),

          // Terms section
         // _buildTermsSection(),
        ],
        ),
      ),
    );
  }

  Widget _buildOtpView() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          const SizedBox(height: 20),

          // Back button
          InkWell(
            onTap: () => controller.backToPhone(),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                size: 18,
                color: Colors.black,
              ),
            ),
          ),

          const SizedBox(height: 40),

          // Title
          const Text(
            'Login',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 8),

          // Subtitle
          Text(
            'Welcome To berkowits',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),

          const SizedBox(height: 40),

          // OTP verification section
          const Text(
            'OTP verification',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'Enter the verification code we just sent on your phone number.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),

          const SizedBox(height: 40),

          // OTP input fields
          OtpTextField(
            numberOfFields: 6,
            fieldWidth: 48,
            borderColor: Colors.grey[300]!,
            focusedBorderColor: const Color(0xFF7DD1B8),
            showFieldAsBox: true,
            enabledBorderColor: Colors.grey[300]!,
            borderWidth: 1,
            borderRadius: BorderRadius.circular(8),
            textStyle: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
            onCodeChanged: (String code) {
              controller.otpCode.value = code;
            },
            onSubmit: (String verificationCode) {
              controller.otpCode.value = verificationCode;
              if (verificationCode.length == 6) {
                controller.verifyOtp();
              }
            },
          ),

          const SizedBox(height: 32),

          const SizedBox(height: 16),

          // Verify button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: Obx(() => ElevatedButton(
              onPressed: controller.isLoadingVerifyOtp.value
                  ? null
                  : () => controller.verifyOtp(),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7DD1B8),
                foregroundColor: Colors.black,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
              child: controller.isLoadingVerifyOtp.value
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: Colors.black,
                        strokeWidth: 2,
                      ),
                    )
                  : const Text(
                      'Verify',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            )),
          ),

          const SizedBox(height: 20),

          // Resend OTP section
          Center(
            child: TextButton(
              onPressed: () => controller.resendOtp(),
              child: const Text(
                'Resend OTP',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF7DD1B8),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          const SizedBox(height: 32),
        ],
        ),
      ),
    );
  }

  Widget _buildTermsSection() {
    return Center(
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
          children: [
            const TextSpan(
              text: 'By Signing In, you accept our ',
              style: TextStyle(fontSize: 12),
            ),
            const TextSpan(
              text: 'T&Cs',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF7DD1B8),
                fontWeight: FontWeight.w600,
              ),
            ),
            const TextSpan(text: ' and '),
            const TextSpan(
              text: 'Privacy Policy',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF7DD1B8),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}