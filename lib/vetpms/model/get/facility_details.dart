class GetFacilityDetailedRequestModel {
  String countryCode;
  String phone;
  String email;
  String fid;
  String token;
  String geo;

  GetFacilityDetailedRequestModel({
    required this.countryCode,
    required this.phone,
    required this.email,
    required this.fid,
    required this.token,
    required this.geo,
  });

  factory GetFacilityDetailedRequestModel.fromJson(Map<String, dynamic> json) {
    return GetFacilityDetailedRequestModel(
      countryCode: json['country_code'],
      phone: json['phone'],
      email: json['email'],
      fid: json['fid'],
      token: json['token'],
      geo: json['geo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "country_code": countryCode.trim(),
      "phone": phone.trim(),
      "email": email.trim(),
      "fid": fid.trim(),
      "token": token.trim(),
      "geo": geo.trim(),
    };
  }
}


//--------------------------------------------- response ------------------------------------

class GetFacilityDetailedResponseModel {
  String status;
  int count;
  FacilityData data;

  GetFacilityDetailedResponseModel({
    required this.status,
    required this.count,
    required this.data,
  });

  factory GetFacilityDetailedResponseModel.fromJson(Map<String, dynamic> json) {
    return GetFacilityDetailedResponseModel(
      status: json['status'],
      count: json['count'],
      data: FacilityData.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'count': count,
      'data': data.toJson(),
    };
  }
}


class FacilityData {
  String fid;
  String facilityName;
  String timeZone;
  String phone;
  String currency;
  String address;
  String city;
  String state;
  String latitude;
  String longitude;
  String description;
  String email;
  String regNo;
  String vatRegName;
  String vatNo;
  String logo;
  WorkingHours workingHours;

  FacilityData({
    required this.fid,
    required this.facilityName,
    required this.timeZone,
    required this.phone,
    required this.currency,
    required this.address,
    required this.city,
    required this.state,
    required this.latitude,
    required this.longitude,
    required this.description,
    required this.email,
    required this.regNo,
    required this.vatRegName,
    required this.vatNo,
    required this.logo,
    required this.workingHours,
  });

  factory FacilityData.fromJson(Map<String, dynamic> json) {
    return FacilityData(
      fid: json['fid'],
      facilityName: json['facility_name'],
      timeZone: json['time_zone'],
      phone: json['phone'],
      currency: json['currency'],
      address: json['address'],
      city: json['city'],
      state: json['state'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      description: json['description'],
      email: json['email'],
      regNo: json['reg_no'],
      vatRegName: json['vat_reg_name'],
      vatNo: json['vat_no'],
      logo: json['logo'],
      workingHours: WorkingHours.fromJson(json['working_hours']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fid': fid,
      'facility_name': facilityName,
      'time_zone': timeZone,
      'phone': phone,
      'currency': currency,
      'address': address,
      'city': city,
      'state': state,
      'latitude': latitude,
      'longitude': longitude,
      'description': description,
      'email': email,
      'reg_no': regNo,
      'vat_reg_name': vatRegName,
      'vat_no': vatNo,
      'logo': logo,
      'working_hours': workingHours.toJson(),
    };
  }
}

class WorkingHours {
  String sunStart;
  String sunEnd;
  String monStart;
  String monEnd;
  String tueStart;
  String tueEnd;
  String wedStart;
  String wedEnd;
  String thuStart;
  String thuEnd;
  String friStart;
  String friEnd;
  String satStart;
  String satEnd;

  WorkingHours({
    required this.sunStart,
    required this.sunEnd,
    required this.monStart,
    required this.monEnd,
    required this.tueStart,
    required this.tueEnd,
    required this.wedStart,
    required this.wedEnd,
    required this.thuStart,
    required this.thuEnd,
    required this.friStart,
    required this.friEnd,
    required this.satStart,
    required this.satEnd,
  });

  factory WorkingHours.fromJson(Map<String, dynamic> json) {
    return WorkingHours(
      sunStart: json['sun_start'],
      sunEnd: json['sun_end'],
      monStart: json['mon_start'],
      monEnd: json['mon_end'],
      tueStart: json['tue_start'],
      tueEnd: json['tue_end'],
      wedStart: json['wed_start'],
      wedEnd: json['wed_end'],
      thuStart: json['thu_start'],
      thuEnd: json['thu_end'],
      friStart: json['fri_start'],
      friEnd: json['fri_end'],
      satStart: json['sat_start'],
      satEnd: json['sat_end'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sun_start': sunStart,
      'sun_end': sunEnd,
      'mon_start': monStart,
      'mon_end': monEnd,
      'tue_start': tueStart,
      'tue_end': tueEnd,
      'wed_start': wedStart,
      'wed_end': wedEnd,
      'thu_start': thuStart,
      'thu_end': thuEnd,
      'fri_start': friStart,
      'fri_end': friEnd,
      'sat_start': satStart,
      'sat_end': satEnd,
    };
  }
}