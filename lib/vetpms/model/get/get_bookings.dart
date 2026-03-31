class GetAppointmentRequestModel {
  String countryCode;
  String phone;
  String email;
  String token;
  String geo;
  String fid;

  GetAppointmentRequestModel({
    required this.countryCode,
    required this.phone,
    required this.email,
    required this.token,
    required this.geo,
    required this.fid,
  });

  factory GetAppointmentRequestModel.fromJson(Map<String, dynamic> json) {
    return GetAppointmentRequestModel(
      countryCode: json['country_code'],
      phone: json['phone'],
      email: json['email'],
      token: json['token'],
      geo: json['geo'],
      fid: json['fid'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'country_code': countryCode,
      'phone': phone,
      'email': email,
      'token': token,
      'geo': geo,
      'fid': fid,
    };
  }
}


//--------------------------------------------- response ------------------------------------


class GetAppointmentResponseModel {
  String status;
  int count;
  List<AppointmentData> data;

  GetAppointmentResponseModel({
    required this.status,
    required this.count,
    required this.data,
  });

  factory GetAppointmentResponseModel.fromJson(Map<String, dynamic> json) {
    return GetAppointmentResponseModel(
      status: json['status'],
      count: json['count'],
      data: List<AppointmentData>.from(
        json['data'].map((x) => AppointmentData.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'count': count,
      'data': data.map((x) => x.toJson()).toList(),
    };
  }
}



class AppointmentData {
  String id;
  String start;
  String end;
  String appointmentType;
  String patientName;
  String confirmStatus;
  String status;
  String vet;
  String remarks;

  AppointmentData({
    required this.id,
    required this.start,
    required this.end,
    required this.appointmentType,
    required this.patientName,
    required this.confirmStatus,
    required this.status,
    required this.vet,
    required this.remarks,
  });

  factory AppointmentData.fromJson(Map<String, dynamic> json) {
    return AppointmentData(
      id: json['id'],
      start: json['start'],
      end: json['end'],
      appointmentType: json['appointment_type'],
      patientName: json['patient_name'],
      confirmStatus: json['confirm_status'],
      status: json['status'],
      vet: json['vet'],
      remarks: json['remarks'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'start': start,
      'end': end,
      'appointment_type': appointmentType,
      'patient_name': patientName,
      'confirm_status': confirmStatus,
      'status': status,
      'vet': vet,
      'remarks': remarks,
    };
  }
}