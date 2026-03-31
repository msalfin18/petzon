class SlotBookingRequestModel {
  String countryCode;
  String phone;
  String email;
  String fid;
  String allBranchStatus;
  String vet;
  String date;
  String token;
  String geo;

  String ownerName;
  String pet;
  String startTime;
  String endTime;
  String type;
  String services;

  SlotBookingRequestModel({
    required this.countryCode,
    required this.phone,
    required this.email,
    required this.fid,
    required this.allBranchStatus,
    required this.vet,
    required this.date,
    required this.token,
    required this.geo,
    required this.ownerName,
    required this.pet,
    required this.startTime,
    required this.endTime,
    required this.type,
    required this.services,
  });

  factory SlotBookingRequestModel.fromJson(Map<String, dynamic> json) {
    return SlotBookingRequestModel(
      countryCode: json['country_code'],
      phone: json['phone'],
      email: json['email'],
      fid: json['fid'],
      allBranchStatus: json['all_branch_status'],
      vet: json['vet'],
      date: json['date'],
      token: json['token'],
      geo: json['geo'],
      ownerName: json['owner_name'],
      pet: json['pet'],
      startTime: json['start_time'],
      endTime: json['end_time'],
      type: json['type'],
      services: json['services'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'country_code': countryCode,
      'phone': phone,
      'email': email,
      'fid': fid,
      'all_branch_status': allBranchStatus,
      'vet': vet,
      'date': date,
      'token': token,
      'geo': geo,
      'owner_name': ownerName,
      'pet': pet,
      'start_time': startTime,
      'end_time': endTime,
      'type': type,
      'services': services,
    };
  }
}



//------------------------------- response ------------------------------------------------------------------



class SlotBookingResponseModel {
  String status;
  String message;
  int appointmentId;

  SlotBookingResponseModel({
    required this.status,
    required this.message,
    required this.appointmentId,
  });

  factory SlotBookingResponseModel.fromJson(Map<String, dynamic> json) {
    return SlotBookingResponseModel(
      status: json['status'],
      message: json['message'],
      appointmentId: json['appointment_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'appointment_id': appointmentId,
    };
  }
}

