import 'dart:convert';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class ApiController extends GetxController {
  final box = GetStorage();

  var isLoading = false.obs;
  var responseData = Rxn<dynamic>();
  var errorMessage = ''.obs;

  String? get token => box.read('token');

  Map<String, String> get headers => {
    "Content-Type": "application/json",
    if (token != null) "Authorization": "Bearer $token",
  };

  Future<dynamic> request({
    required String api,
    required String method,
    Map<String, dynamic>? body,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      http.Response response;

      if (method == "POST") {
        response = await http.post(
          Uri.parse(api),
          headers: headers,
          body: jsonEncode(body),
        );
      } else if (method == "PUT") {
        response = await http.put(
          Uri.parse(api),
          headers: headers,
          body: jsonEncode(body),
        );
      } else {
        throw Exception("Invalid method");
      }

      debugPrint("Status: ${response.statusCode}");
      debugPrint("Response: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        responseData.value = data;
        return data;
      } else {
        errorMessage.value =
            "Server Error: ${response.statusCode} ${response.body}";
        return null;
      }
    } catch (e) {
      errorMessage.value = "Network Error";
      return null;
    } finally {
      isLoading.value = false;
    }
  }
}
// class PostController extends GetxController {
//   final box = GetStorage();

//   var isLoading = false.obs;
//   var responseData = Rxn<dynamic>();
//   var errorMessage = ''.obs;

//   Future<dynamic> postFunction({
//     required Map<String, dynamic> model,
//     required String api,
//     required String funtion,
//   }) async {
//     isLoading.value = true;
//     errorMessage.value = '';

//     final response = await http.post(Uri.parse(api), body: model);

//     isLoading.value = false;

//     if (response.statusCode == 200) {
//       debugPrint(response.body);
//       final data = jsonDecode(response.body);
//       responseData.value = data;
//       return data;
//     } else {
//       errorMessage.value = "Something went wrong";
//       return null;
//     }
//   }
// }
