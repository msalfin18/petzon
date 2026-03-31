import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:petzon/utils/snackbar/snack.dart';

class PaymentPage extends StatefulWidget {
  final Razorpay? razorpay;
  const PaymentPage({super.key, this.razorpay});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  late Razorpay _razorpay;

  @override
  void initState() {
    super.initState();
    _razorpay = widget.razorpay ?? Razorpay();

    // Event Listeners
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  @override
  void dispose() {
    _razorpay.clear(); // Removes all listeners
    super.dispose();
  }

  void _showSnackBar(String message, {Color? backgroundColor}) {
    if (backgroundColor == Colors.green) {
      Snack().showOtpSuccessSnackbar("Success", message);
    } else {
      Snack().showFailedSnackbar("Notice", message);
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    _showSnackBar(
      "Payment Successful: ${response.paymentId}",
      backgroundColor: Colors.green,
    );
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    _showSnackBar(
      "Payment Failed: ${response.message}",
      backgroundColor: Colors.red,
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    _showSnackBar("External Wallet Selected: ${response.walletName}");
  }

  // Open Razorpay
  void _openCheckout() {
    var options = {
      'key': 'rzp_test_xxxxxxxxxx', // 🔴 Replace with your test key
      'amount': 50000, // Amount in paise (50000 = ₹500)
      'name': 'Your Company Name',
      'description': 'Payment for Order',
      'prefill': {'contact': '9999999999', 'email': 'test@example.com'},
      'theme': {'color': '#3399cc'},
    };

    _razorpay.open(options);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Razorpay Payment")),
      body: Center(
        child: ElevatedButton(
          onPressed: _openCheckout,
          child: const Text("Pay ₹500"),
        ),
      ),
    );
  }
}
