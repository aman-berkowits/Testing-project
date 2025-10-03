
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:otp_autofill/otp_autofill.dart';
import '../screens/main_navigation.dart';
import '../screens/register_screen.dart';

class OtpLoginController extends GetxController {
  /// Whether we're on the OTP step or the phone step
  var showOtpView = false.obs;

  /// Phone number typed by user
  var phoneNumber = ''.obs;

  /// OTP entered by user
  var otpCode = ''.obs;

  /// Loading states
  var isLoadingSendOtp = false.obs;
  var isLoadingVerifyOtp = false.obs;

  /// Controllers
  TextEditingController phoneTextField = TextEditingController();
  late OTPInteractor _otpInteractor;
  OTPTextEditController? otpController;

  @override
  void onInit() {
    super.onInit();
    _otpInteractor = OTPInteractor();
    _initOTPController();
  }

  void _initOTPController() {
    try {
      otpController = OTPTextEditController(
        codeLength: 6,
        onCodeReceive: (code) {
          otpCode.value = code;
          // Auto verify when OTP is received
          if (code.length == 6) {
            verifyOtp();
          }
        },
      )..startListenUserConsent(
          (code) {
            final exp = RegExp(r'(\d{6})');
            return exp.stringMatch(code ?? '') ?? '';
          },
        );
    } catch (e) {
      print("OTP Controller initialization error: $e");
      // Continue without autofill if there's an error
    }
  }

  @override
  void onClose() {
    otpController?.stopListen();
    phoneTextField.dispose();
    super.onClose();
  }


  /// Handle send OTP button
  void sendOtp() async {
    if (phoneTextField.text.trim().isEmpty) {
      Get.snackbar('Error', 'Please enter your phone number');
      return;
    }

    if (phoneTextField.text.trim().length < 10) {
      Get.snackbar('Error', 'Please enter a valid phone number');
      return;
    }

    isLoadingSendOtp.value = true;

    try {
      final url = Uri.parse("https://app.berkowits.com/cma/api/login?phone=${phoneTextField.text}&actionType=loginbyotp");
      print("Request URL: $url");

      final response = await get(url);
      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);

        if (jsonResponse['success'] == 1) {
          phoneNumber.value = phoneTextField.text;
          showOtpView.value = true;

          // Start listening for SMS OTP
          _otpInteractor.getAppSignature().then((value) {
            print("App Signature: $value");
          });

          Get.snackbar(
            'Success',
            'OTP has been sent to your phone number',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.green.withOpacity(0.8),
            colorText: Colors.white,
          );
        } else {
          Get.snackbar(
            'Error',
            jsonResponse['message'] ?? 'Phone number not found. Please register first.',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.red.withOpacity(0.8),
            colorText: Colors.white,
          );
        }
      } else {
        Get.snackbar(
          'Error',
          'Failed to send OTP. Please try again.',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print("Send OTP error: ${e.toString()}");
      Get.snackbar(
        'Error',
        'Network error. Please check your connection and try again.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      isLoadingSendOtp.value = false;
    }
  }

  /// Handle OTP verification button
  void verifyOtp() async {
    if (otpCode.value.length != 6) {
      Get.snackbar('Error', 'Please enter a valid 6-digit OTP');
      return;
    }

    isLoadingVerifyOtp.value = true;

    try {
      final url = "https://app.berkowits.com/cma/api/login?otp=${otpCode.value}&phone=${phoneTextField.text}&login_type=1&token=asdfasdfasdf&actionType=verifyotp";
      print("Verify OTP URL: $url");

      final response = await post(Uri.parse(url));
      print("Verify Response Status Code: ${response.statusCode}");
      print("Verify Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);

        if (jsonResponse['success'] == 1) {
          // Store user data if available
          if (jsonResponse['data'] != null) {
            // You can store user data here for future use
            print("User Data: ${jsonResponse['data']}");
          }

          Get.snackbar(
            'Success',
            'Login successful!',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.green.withOpacity(0.8),
            colorText: Colors.white,
          );

          // Navigate to MainNavigation
          Get.to(RegisterScreen());
          //Get.offAll(() => const MainNavigation());
        } else {
          Get.snackbar(
            'Error',
            jsonResponse['message'] ?? 'Invalid OTP. Please try again.',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.red.withOpacity(0.8),
            colorText: Colors.white,
          );
        }
      } else {
        Get.snackbar(
          'Error',
          'Failed to verify OTP. Please try again.',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print("Verify OTP error: ${e.toString()}");
      Get.snackbar(
        'Error',
        'Network error. Please check your connection and try again.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      isLoadingVerifyOtp.value = false;
    }
  }

  /// Handle resend OTP
  void resendOtp() {
    if (phoneNumber.value.isEmpty) {
      Get.snackbar('Error', 'Phone number not found. Please go back and enter again.');
      return;
    }

    // Call the same sendOtp API for resend
    sendOtp();
  }

  /// Set OTP from external source (like autofill or manual input)
  void setOtp(String otp) {
    otpCode.value = otp;
    // otpController.set(otp); // This method doesn't exist, we'll handle it differently
  }

  /// Go back to phone view
  void backToPhone() {
    showOtpView.value = false;
    otpCode.value = '';
    // otpController.clear(); // We'll handle clearing differently
  } 


}
