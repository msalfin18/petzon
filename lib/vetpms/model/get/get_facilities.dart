class GetBasicFacilityRequestModel {
  String countryCode;
  String phone;
  String email;
  String token;
  String geo;

  GetBasicFacilityRequestModel({
    required this.countryCode,
    required this.phone,
    required this.email,
    required this.token,
    required this.geo,
  });

  factory GetBasicFacilityRequestModel.fromJson(Map<String, dynamic> json) {
    return GetBasicFacilityRequestModel(
      countryCode: json['country_code'] ?? "",
      phone: json['phone'] ?? "",
      email: json['email'] ?? "",
      token: json['token'] ?? "",
      geo: json['geo'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "country_code": countryCode.trim(),
      "phone": phone.trim(),
      "email": email.trim(),
      "token": token.trim(),
      "geo": geo.trim(), 
    };
  }
}


class GetFacilityResponseModel {
  String? status;
  int? count;
  List<FacilityModel>? data;

  GetFacilityResponseModel({
    this.status,
    this.count,
    this.data,
  });

  GetFacilityResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    count = json['count'];

    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data!.add(FacilityModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "count": count,
      "data": data?.map((e) => e.toJson()).toList(),
    };
  }
}

class FacilityModel {
  String? fid;
  String? facilityName;
  String? address;

  FacilityModel({
    this.fid,
    this.facilityName,
    this.address,
  });

  FacilityModel.fromJson(Map<String, dynamic> json) {
    fid = json['fid'];
    facilityName = json['facility_name'];
    address = json['address'];
  }

  Map<String, dynamic> toJson() {
    return {
      "fid": fid,
      "facility_name": facilityName,
      "address": address,
    };
  }
}

