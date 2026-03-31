import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:petzon/firebase/phone_otp_verification.dart';
import 'package:petzon/basicpages/bottombar/bottom_bar.dart';
import 'package:petzon/utils/snackbar/snack.dart';

class PhoneAuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var isLoading = false.obs;
  var isOtpSentSuccess = ''.obs;
  var verificationId = ''.obs;
  var phoneNumber = ''.obs;
  int? _resendToken;
  var errorE = ''.obs;

  var isverifySuccess = ''.obs;
  var isresendSuccess = ''.obs;

  Future<void> verifyPhoneNumber(String phone) async {
    phoneNumber.value = phone;
    print('fire-------------------------------------');
    print(phone);
    try {
      isLoading.value = true;

      await _auth.verifyPhoneNumber(
        phoneNumber: phone,

        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.signInWithCredential(credential);
          isLoading.value = false;
          isOtpSentSuccess.value = 'true';
          Snack().showOtpSuccessSnackbar("Success", "Authenticated successfully");
        },

        verificationFailed: (FirebaseAuthException e) {
          print(e);
          isLoading.value = false;
          isOtpSentSuccess.value = 'false';
          Snack().showFailedSnackbar("Error", e.message ?? "Verification failed");
        },

        codeSent: (String verId, int? resendToken) {
          verificationId.value = verId;
          _resendToken = resendToken;
          isOtpSentSuccess.value = 'true';
          isLoading.value = false;

          // Get.to(
          //   () => PhoneOTPVerification(
          //     verificationId: verId,
          //     phoneNumber: phoneNumber.value,
          //   ),
          // );
        },

        codeAutoRetrievalTimeout: (String verId) {
          verificationId.value = verId;
          isLoading.value = false;
        },
      );
    } catch (e) {
      isLoading.value = false;
      errorE.value = e.toString();
      isOtpSentSuccess.value = 'false';
      Snack().showFailedSnackbar("Error", "Something went wrong");
    }
  }

  Future<void> resendPhoneNumber(String phoneNumber) async {
    try {
      isLoading.value = true;

      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        forceResendingToken: _resendToken,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await _auth.signInWithCredential(credential);
          isLoading.value = false;
          isresendSuccess.value = 'true';
          Snack().showOtpSuccessSnackbar("Success", "Authenticated successfully");
        },
        verificationFailed: (FirebaseAuthException e) {
          isLoading.value = false;
          isresendSuccess.value = 'false';
          // Snack().showFailedSnackbar("Error", e.message ?? "Verification failed");
        },
        codeSent: (String verId, int? resendToken) {
          verificationId.value = verId;
          _resendToken = resendToken;
          isLoading.value = false;
          isresendSuccess.value = 'true';
          // Snack().showOtpSuccessSnackbar("Success", "Code resent successfully");
        },
        codeAutoRetrievalTimeout: (String verId) {
          verificationId.value = verId;
          isLoading.value = false;
        },
      );
    } catch (e) {
      isLoading.value = false;
      isresendSuccess.value = 'false';
      Snack().showFailedSnackbar("Error", "Failed to resend code");
    }
  }

  Future<void> signInWithOTP(String smsCode) async {
    try {
      isLoading.value = true;

      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId.value,
        smsCode: smsCode,
      );

      print(credential.accessToken);

      await _auth.signInWithCredential(credential);

      isverifySuccess.value = 'true';

      // Snack().showOtpSuccessSnackbar("Success", "Authenticated successfully");

      // Navigate to home page after login
      // Get.offAll(() => const HomebottomBar());
    } catch (e) {
      print(e);
      isverifySuccess.value = 'false';
      Snack().showFailedSnackbar("Invalid OTP", "${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }
}
