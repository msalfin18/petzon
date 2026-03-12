// import 'dart:convert';
// import 'dart:developer';
// import 'package:petzon/utils/app_notications/app_toast.dart';
// import 'package:petzon/utils/theme/app_colors.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:razorpay_flutter/razorpay_flutter.dart';

// class PaymentController extends GetxController {
//   late Razorpay razorpay;
//   final isLoading = false.obs;

//   final GetStorage storage = GetStorage();

//   /// These must be set before calling createOrderId()
//   final planId = 0.obs;
//   final planType = ''.obs;
//   final receiverId = 0.obs;

//   @override
//   void onInit() {
//     super.onInit();

//     razorpay = Razorpay();
//     razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
//     razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
//     razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
//   }

//   @override
//   void onClose() {
//     razorpay.clear();
//     super.onClose();
//   }

//   // --------------------------------------------------
//   // STEP 1 → CREATE ORDER (BACKEND DECIDES AMOUNT)
//   // --------------------------------------------------
//   Future<void> createOrderId() async {
//     isLoading.value = true;

//     try {
//       final response = await AppRepository().post(
//         endPoint: AppUrls.createOrderId,
//         reqData: jsonEncode({"price_id": planId.value}),
//       );

//       final res = OrderIdResponseModel.fromJson(response);

//       if (res.result == true && res.orderId != null) {
//         _openCheckout(
//           amount: res.orderId!.amount!,
//           orderId: res.orderId!.id!,
//           rzpKey: res.rzpKeyId!,
//           description: planType.value,
//         );
//       } else {
//         AppToast.show(
//           type: ToastType.error,
//           res.message ?? "Unable to initiate payment",
//         );
//       }
//     } catch (e, s) {
//       log("Create Order Error", error: e, stackTrace: s);
//       AppToast.show(type: ToastType.error, e.toString());
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   // --------------------------------------------------
//   // STEP 2 → OPEN RAZORPAY CHECKOUT
//   // --------------------------------------------------
//   void _openCheckout({
//     required int amount,
//     required String orderId,
//     required String rzpKey,
//     required String description,
//   }) {
//     final String contact = _getSanitizedMobile();
//     final String email = storage.read('email') ?? '';
//     final options = {
//       'key': rzpKey,
//       'order_id': orderId,
//       'amount': amount,
//       'currency': 'INR',
//       'name': 'Athmasakhi',
//       'description': description,
//       'retry': {'enabled': true, 'max_count': 1},
//       'modal': {'confirm_close': true},
//       'prefill': {
//         if (contact.isNotEmpty) 'contact': contact,
//         if (email.isNotEmpty) 'email': email,
//       },
//       'theme': {'color': '#${AppColors.accentLight}'},
//     };

//     try {
//       razorpay.open(options);
//     } catch (e) {
//       log("Razorpay Open Error", error: e);
//       AppToast.show(type: ToastType.error, "Unable to open payment gateway");
//     }
//   }

//   // --------------------------------------------------
//   // PAYMENT SUCCESS CALLBACK
//   // --------------------------------------------------
//   Future<void> _handlePaymentSuccess(PaymentSuccessResponse response) async {
//     try {
//       final data = PaymentSuccessResponseModel.fromJson(response.data!);

//       final bool isVerified = await _verifyPayment(
//         orderId: data.razorpayOrderId,
//         paymentId: data.razorpayPaymentId,
//         signatureId: data.razorpaySignature,
//       );

//       if (isVerified) {
//         Get.find<SubscriptionPlansController>().fetchSubscriptionPlans();

//         Get.offAllNamed(Routes.bottomNav);
//       } else {
//         AppToast.show(type: ToastType.error, "Payment verification failed");
//       }
//     } catch (e, s) {
//       log("Payment Success Handler Error", error: e, stackTrace: s);
//       AppToast.show(type: ToastType.error, "Payment verification error");
//     }
//   }

//   // --------------------------------------------------
//   // PAYMENT FAILED CALLBACK
//   // --------------------------------------------------
//   void _handlePaymentError(PaymentFailureResponse response) {
//     log("Payment Failed: ${response.message}");
//     AppToast.show(type: ToastType.error, "Payment failed");
//   }

//   // --------------------------------------------------
//   // EXTERNAL WALLET CALLBACK
//   // --------------------------------------------------
//   void _handleExternalWallet(ExternalWalletResponse response) {
//     AppToast.show(
//       type: ToastType.information,
//       response.walletName ?? "External wallet selected",
//     );
//   }

//   // --------------------------------------------------
//   // STEP 3 → VERIFY PAYMENT (NO AMOUNT FROM FRONTEND)
//   // --------------------------------------------------
//   Future<bool> _verifyPayment({
//     required String? orderId,
//     required String? paymentId,
//     required String? signatureId,
//   }) async {
//     isLoading.value = true;

//     try {
//       final payload = {
//         "plan_type": planType.value,
//         "plan_id": planId.value,
//         "razorpay_order_id": orderId,
//         "razorpay_payment_id": paymentId,
//         "razorpay_signature": signatureId,
//         "payment_status": "Paid",
//         if (receiverId.value != 0) "receiver_id": receiverId.value,
//       };

//       final response = await AppRepository().post(
//         endPoint: AppUrls.verifyPayment,
//         reqData: jsonEncode(payload),
//       );

//       return response["result"] == true;
//     } catch (e, s) {
//       log("Verify Payment Error", error: e, stackTrace: s);
//       return false;
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   // --------------------------------------------------
//   // UTIL → SANITIZE MOBILE NUMBER
//   // --------------------------------------------------
//   String _getSanitizedMobile() {
//     String mobile = storage.read('mobile_full') ?? '';
//     mobile = mobile.replaceAll(RegExp(r'\D'), '');

//     if (mobile.length > 10) {
//       mobile = mobile.substring(mobile.length - 10);
//     }

//     return mobile.length == 10 ? mobile : '';
//   }
// }
