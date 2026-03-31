import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:petzon/basicpages/payment/paymentpage.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:get/get.dart';
import 'package:petzon/statemanagemnt/lang_contoller.dart';

class MockRazorpay extends Mock implements Razorpay {}
class MockLanguageController extends Mock implements LanguageController {}

void main() {
  late MockRazorpay mockRazorpay;
  late MockLanguageController mockLanguageController;

  setUpAll(() {
    registerFallbackValue(PaymentSuccessResponse('', '', '', {}));
    registerFallbackValue(PaymentFailureResponse(0, '', {}));
  });

  setUp(() {
    mockRazorpay = MockRazorpay();
    mockLanguageController = MockLanguageController();
    Get.put<LanguageController>(mockLanguageController);
    when(() => mockLanguageController.selectedLanguage).thenReturn('english'.obs);
    when(() => mockRazorpay.on(any(), any())).thenReturn(null);
  });

  tearDown(() {
    Get.reset();
  });

  Widget createWidgetUnderTest() {
    return GetMaterialApp(home: PaymentPage(razorpay: mockRazorpay));
  }

  testWidgets('renders PaymentPage with app bar and pay button', (
    tester,
  ) async {
    await tester.pumpWidget(createWidgetUnderTest());
    expect(find.text('Razorpay Payment'), findsOneWidget);
    expect(find.text('Pay ₹500'), findsOneWidget);
  });

  testWidgets('clicking Pay button calls razorpay.open with correct options', (
    tester,
  ) async {
    await tester.pumpWidget(createWidgetUnderTest());
    when(() => mockRazorpay.open(any())).thenReturn(null);

    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();

    verify(() => mockRazorpay.open(any())).called(1);
  });

  testWidgets(
    'shows success SnackBar when payment success event is triggered',
    (tester) async {
      await tester.pumpWidget(createWidgetUnderTest());

      final CapturedHandler handler = verify(
        () => mockRazorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, captureAny()),
      ).captured.first;

      handler(
        PaymentSuccessResponse('pay_ID123', 'order_ID456', 'sig_789', {}),
      );

      await tester.pump();
      await tester.pump(const Duration(seconds: 1)); // Wait for animation

      expect(find.text('Payment Successful: pay_ID123'), findsOneWidget);
    },
  );

  testWidgets('shows error SnackBar when payment failure event is triggered', (
    tester,
  ) async {
    await tester.pumpWidget(createWidgetUnderTest());

    final CapturedHandler handler = verify(
      () => mockRazorpay.on(Razorpay.EVENT_PAYMENT_ERROR, captureAny()),
    ).captured.first;

    handler(PaymentFailureResponse(1, 'Payment Cancelled', {}));

    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Payment Failed: Payment Cancelled'), findsOneWidget);
  });
}

typedef CapturedHandler = Function(dynamic);
