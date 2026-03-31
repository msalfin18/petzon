import 'dart:convert';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:petzon/basicpages/onbard/controller/post/models/error.dart';
import 'package:petzon/basicpages/onbard/controller/post/models/login.dart';
import 'package:petzon/basicpages/onbard/controller/post/models/verifyotp.dart';
import 'package:petzon/urls&keys/auth.dart';
import 'package:petzon/urls&keys/keys.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;

  Map<String, String> headers = {
  "Content-Type": "application/json",
  "AccessKey": "${ApiKey().accessKey}",
  "SecretKey": "${ApiKey().secretKey}",
};


Future<dynamic> authfuntion(dynamic requestModel, String functionName) async {

  isLoading.value = true;

  String url = "";

  if (functionName == "sendotp") {
    url = sentOTP;
  } else if (functionName == "verifyotp") {
    url = verifyOTP;
  }

  try {


print('+++++++++++++++++++++++++++++++++++++++++++++++');
    print(requestModel.ccode);

    var request = http.MultipartRequest("POST", Uri.parse(url));

    request.headers.addAll({
      "AccessKey": ApiKey().accessKey,
      "SecretKey": ApiKey().secretKey,
    });

    Map<String, dynamic> body = requestModel.toJson();

    print(body);

    body.forEach((key, value) {
      request.fields[key] = value.toString();
    });

  

    var response = await request.send();
      print(']]]]]]]]]]]]]]]]]]]');
    var responseData = await response.stream.bytesToString();
    final data = jsonDecode(responseData);
    print(data);

    if (response.statusCode == 200) {
  if (data["status"] == "success") {

  if (functionName == "sendotp") {
    return LoginResponseModel.fromJson(data);

  } else if (functionName == "verifyotp") {

    final response = VerifyOtpResponseModel.fromJson(data);
    print('-----------------------------------------------------');
    print(response.username);
    print('-----------------------------------------------------');

    print(response.cc);
    print('-----------------------------------------------------');

    print(response.currency);
    print(response.deviceid);
    print(response.email);
    print(response.mobile);
    print(response.name);
    print(response.newUser);
    print(response.rootDomain);
    print(response.token);
    print(response.userId);

    final storage = GetStorage();

    await storage.write('token', response.token);
    await storage.write('mobile', response.mobile);
    await storage.write('cc', response.cc);
    await storage.write('device_id', response.deviceid);
    await storage.write('user_id', response.userId);
    await storage.write('name', response.name);
    await storage.write('email', response.email);
    await storage.write('username', response.username);
    await storage.write('currency', response.currency);
    await storage.write('root_domain', response.rootDomain);
    await storage.write('new_user', response.newUser);

    return response;
  }
} else {
        return ErrorModel.fromJson(data);
      }
    } else {
      return ErrorModel.fromJson(data);
    }

  } catch (e) {
    return ErrorModel(
      status: "error",
      message: "Something went wrong",
      error: e.toString(),
    );
  } finally {
    isLoading.value = false;
  }
}}