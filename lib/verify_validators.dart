import 'package:petzon/utils/validations/textfield_validations.dart';

void main() {
  print('Testing validatePhoneWithCountryCode...');

  final testCases = [
    {'country': '+91', 'phone': '9876543210', 'expected': null},
    {'country': '+91', 'phone': '', 'expected': "Phone number can't be blank"},
    {
      'country': '+91',
      'phone': '12345',
      'expected': 'Invalid phone number length',
    },
    {
      'country': '+91',
      'phone': '1234567890123456',
      'expected': 'Invalid phone number length',
    },
    {
      'country': '+91',
      'phone': 'abc1234567',
      'expected': 'Only numbers are allowed',
    },
    {'country': '+1', 'phone': '2025550123', 'expected': null},
  ];

  int passed = 0;
  for (var testCase in testCases) {
    final result = Validators.validatePhoneWithCountryCode(
      testCase['country'] as String?,
      testCase['phone'] as String?,
    );
    if (result == testCase['expected']) {
      print(
        'PASS: phone="${testCase['phone']}", expected="${testCase['expected']}"',
      );
      passed++;
    } else {
      print(
        'FAIL: phone="${testCase['phone']}", expected="${testCase['expected']}", got="$result"',
      );
    }
  }

  print('\nResults: $passed/${testCases.length} passed');
  if (passed == testCases.length) {
    print('All tests passed!');
  } else {
    print('Some tests failed.');
  }
}
