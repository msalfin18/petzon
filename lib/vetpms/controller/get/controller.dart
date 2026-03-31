import 'dart:convert';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:petzon/basicpages/onbard/controller/post/models/error.dart';
import 'package:petzon/basicpages/onbard/controller/post/models/login.dart';
import 'package:petzon/basicpages/onbard/controller/post/models/verifyotp.dart';
import 'package:petzon/urls&keys/auth.dart';
import 'package:petzon/urls&keys/keys.dart';
import 'package:petzon/urls&keys/vetpms.dart';
import 'package:petzon/vetpms/model/get/allvets.dart';
import 'package:petzon/vetpms/model/get/consultation_detailed.dart';
import 'package:petzon/vetpms/model/get/facility_details.dart';
import 'package:petzon/vetpms/model/get/get_available_slot.dart';
import 'package:petzon/vetpms/model/get/get_bookings.dart';
import 'package:petzon/vetpms/model/get/get_consultation.dart';
import 'package:petzon/vetpms/model/get/get_facilities.dart';
import 'package:petzon/vetpms/model/get/get_grooming_services.dart';
import 'package:petzon/vetpms/model/get/get_petpatients.dart';
import 'package:petzon/vetpms/model/post/appointment_booking.dart';

// const String getFacilities = "get_facilities.php";
// const String getServices = "get_services.php";
// const String getFacilityDetails = "get_facility_details.php";
// const String getPatientsByOwner = "getpatientsbyowner.php";
// const String availableSlots = "available_slots.php";
// const String getAllVets = "get_all_vets.php";
// const String groomingServices = "grooming_services.php";


class VetPMSController extends GetxController {
  var isLoading = false.obs;
  var isConsultationLoading = false.obs;
  var isConsultationDetailedLoading = false.obs;
  
  // Add individual loading states for better control
  var isFacilityLoading = false.obs;
  var isAppointmentsLoading = false.obs;

  List<FacilityModel> facilityList = [];
  List<FacilityData> facilityDetailedList = [];
  List<ConsultationData> consultationList = [];
  List<ConsultationDetailData> consultationDetailedList = [];
  List<AllVetData> allVetsList = [];
  List<PetPatientData> petPatientsList = [];
  List<SlotData> availableSlotList = [];
  List<GroomServiceData> groomingServicesList = [];
  List<SlotBookingResponseModel > bookAppointmentResponseList = [];
  List<AppointmentData> appointmentList = [];

  Future<dynamic> vetpmsAPIfunction(
      dynamic requestModel, String functionName) async {
    
    // Set loading states
    if (functionName == "getConsultation") {
      isConsultationLoading.value = true;
    } else if (functionName == "getConsultationDetails") {
      isConsultationDetailedLoading.value = true;
    } else if (functionName == "getFacilityDetails") {
      isFacilityLoading.value = true;
    } else if (functionName == "get_appointments") {
      isAppointmentsLoading.value = true;
    } else {
      isLoading.value = true;
    }

    String url = "";

    print('-----------------------------------------------------');
    print(functionName);

    // URL mapping
    Map<String, String> urlMap = {
      "getFacilities": getFacilities,
      "get_services": getServices,
      "getFacilityDetails": getFacilityDetails,
      "getPatientsByOwner": getPatientsByOwner,
      "availableSlots": availableSlots,
      "getAvailableSlot": availableSlots,
      "getAllVets": getAllVets,
      "groomingServices": groomingServices,
      "getConsultation": getConsultation,
      "getConsultationDetails": getConsultationDetails,
      "getPetPatients": getPetPatients,
      "slotBooking": bookAppointment,
      'get_appointments': listAppointments,
    };
    
    url = urlMap[functionName] ?? "";
    print(url);

    var headers = {
      'AccessKey': '56GHBDVJ769JNBCDER6788LMNBGHJJ56H54BDGLKIUH748H3DFDBNLOPUHB',
      'SecretKey': '9f4c1a8b7e2d3c4f9a8b6d5e4f3c2b1a7d8c9e0f1a2b3c4d5e6f7a8b9c0d1e2'
    };

    try {
      print('1');
      var request = http.MultipartRequest("POST", Uri.parse(url));
      print(ApiKey().accessKey);
      print(ApiKey().secretKey);

      request.headers.addAll(headers);

      Map<String, dynamic> body = requestModel.toJson();
      print("Request: $body");

      body.forEach((key, value) {
        request.fields[key] = value.toString();
      });

      var response = await request.send();
      var responseData = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        final data = jsonDecode(responseData);
        print("Response: $data");

        if (data["status"] == "success" || data["status"] == 1 || data["status"] == "1" || data["message"] == "success") {
          switch (functionName) {
            case "getFacilities":
              if (data['data'] != null) {
                facilityList = (data['data'] as List)
                    .map((e) => FacilityModel.fromJson(e))
                    .toList();
              }
              return GetFacilityResponseModel.fromJson(data);

            case "getFacilityDetails":
              if (data['data'] != null) {
                print("object");
                if (data['data'] is List) {
                  facilityDetailedList = (data['data'] as List)
                      .map((e) => FacilityData.fromJson(e))
                      .toList();
                } else {
                  facilityDetailedList = [FacilityData.fromJson(data['data'])];
                }
              }
              return GetFacilityDetailedResponseModel.fromJson(data);

            case "getConsultation":
              if (data['data'] != null) {
                consultationList = (data['data'] as List)
                    .map((e) => ConsultationData.fromJson(e))
                    .toList();
              }
              return GetConsultationResponseModel.fromJson(data);

            case "getConsultationDetails":
              if (data['data'] != null) {
                consultationDetailedList = (data['data'] as List)
                    .map((e) => ConsultationDetailData.fromJson(e))
                    .toList();
              }
              return ConsultationDetailedResponseModel.fromJson(data);

            case "getAllVets":
              if (data['data'] != null) {
                allVetsList = (data['data'] as List)
                    .map((e) => AllVetData.fromJson(e))
                    .toList();
              }
              return GetAllVetsResponseModel.fromJson(data);

            case "getPetPatients":
              if (data['data'] != null) {
                petPatientsList = (data['data'] as List)
                    .map((e) => PetPatientData.fromJson(e))
                    .toList();
              }
              return GetPetPatientsResponseModel.fromJson(data);

            case "getAvailableSlot":
              if (data['data'] != null) {
                availableSlotList = (data['data'] as List)
                    .map((e) => SlotData.fromJson(e))
                    .toList();

              }
              return GetAvailableSlotResponseModel.fromJson(data);

            case "groomingServices":
              if ( data['data'] != null) {
                groomingServicesList = (data['data'] as List)
                    .map((e) => GroomServiceData.fromJson(e))
                    .toList();

              }
              return GetAvailableSlotResponseModel.fromJson(data);

            case "get_appointments":
              if (data['data'] != null) {
                appointmentList = (data['data'] as List)
                    .map((e) => AppointmentData.fromJson(e))
                    .toList();
              } else {
                appointmentList.clear();
              }
              return GetAppointmentResponseModel.fromJson(data);

        
        case "slotBooking":
          if (data['data'] != null) {
            // If data is a list (though appointment booking likely returns a single object)
            if (data['data'] is List) {
              bookAppointmentResponseList = (data['data'] as List)
                  .map((e) => SlotBookingResponseModel.fromJson(e))
                  .toList();
            } else {
              // If data is a single object
              bookAppointmentResponseList = [SlotBookingResponseModel.fromJson(data['data'])];
            }
          } else {
            // If data doesn't have a 'data' wrapper
            bookAppointmentResponseList = [SlotBookingResponseModel.fromJson(data)];
          }
          return bookAppointmentResponseList.isNotEmpty 
            ? bookAppointmentResponseList.first 
            : ErrorModel(
                status: "error",
                message: "No data in response",
                error: "Empty response data",
              );


            default:
              return data;
          }
        } else {
          return ErrorModel.fromJson(data);
        }
      } else {
        return ErrorModel(
          status: "error",
          message: "Server Error: ${response.statusCode}",
          error: "Failed to load data. The server might be down or the endpoint is incorrect.",
        );
      }
    } catch (e) {
      return ErrorModel(
        status: "error",
        message: "Something went wrong",
        error: e.toString(),
      );
    } finally {
      // Reset loading states
      if (functionName == "getConsultation") {
        isConsultationLoading.value = false;
      } else if (functionName == "getConsultationDetails") {
        isConsultationDetailedLoading.value = false;
      } else if (functionName == "getFacilityDetails") {
        isFacilityLoading.value = false;
      } else if (functionName == "get_appointments") {
        isAppointmentsLoading.value = false;
      } else {
        isLoading.value = false;
      }
    }
  }
  
  // Helper method to clear data when needed
  void clearConsultationData() {
    consultationList.clear();
    consultationDetailedList.clear();
  }
}
  var isLoading = false.obs;
