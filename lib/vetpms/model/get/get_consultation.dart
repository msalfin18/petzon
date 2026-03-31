class GetConsultationRequestModel {
  String countryCode;
  String phone;
  String email;
  String token;
  String geo;
  String fid;

  GetConsultationRequestModel({
    required this.countryCode,
    required this.phone,
    required this.email,
    required this.token,
    required this.geo,
    required this.fid,
  });

  factory GetConsultationRequestModel.fromJson(Map<String, dynamic> json) {
    return GetConsultationRequestModel(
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


class GetConsultationResponseModel {
  dynamic status;
  String message;
  int currentPage;
  int nextPage;
  String total;
  List<ConsultationData> data;

  GetConsultationResponseModel({
    required this.status,
    required this.message,
    required this.currentPage,
    required this.nextPage,
    required this.total,
    required this.data,
  });

  factory GetConsultationResponseModel.fromJson(Map<String, dynamic> json) {
    return GetConsultationResponseModel(
      status: json['status'],
      message: json['message'],
      currentPage: json['currentPage'],
      nextPage: json['nextPage'],
      total: json['total'],
      data: List<ConsultationData>.from(
        json['data'].map((x) => ConsultationData.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'currentPage': currentPage,
      'nextPage': nextPage,
      'total': total,
      'data': data.map((x) => x.toJson()).toList(),
    };
  }
}



class ConsultationData {
  String encounterId;
  String appointmentId;
  String patientName;
  String patientId;
  String? vetId; // ⚠️ nullable
  String? vetName; // ⚠️ nullable
  String date;
  String day;
  String type;
  String medicalRecordNo;
  String invoiceStatus;
  String invoiceNumber;
  String invoiceDate;
  String paymentStatus;
  String dischargeDate;

  ConsultationData({
    required this.encounterId,
    required this.appointmentId,
    required this.patientName,
    required this.patientId,
    required this.vetId,
    required this.vetName,
    required this.date,
    required this.day,
    required this.type,
    required this.medicalRecordNo,
    required this.invoiceStatus,
    required this.invoiceNumber,
    required this.invoiceDate,
    required this.paymentStatus,
    required this.dischargeDate,
  });

  factory ConsultationData.fromJson(Map<String, dynamic> json) {
    return ConsultationData(
      encounterId: json['encounter_id']?.toString() ?? '',
      appointmentId: json['appointment_id']?.toString() ?? '',
      patientName: json['patient_name']?.toString() ?? '',
      patientId: json['patient_id']?.toString() ?? '',
      vetId: json['vet_id']?.toString(), 
      vetName: json['vet_name']?.toString(), 
      date: json['date']?.toString() ?? '',
      day: json['day']?.toString() ?? '',
      type: json['type']?.toString() ?? '',
      medicalRecordNo: json['medical_record_no']?.toString() ?? '',
      invoiceStatus: json['invoice_status']?.toString() ?? '',
      invoiceNumber: json['invoice_number']?.toString() ?? '',
      invoiceDate: json['invoice_date']?.toString() ?? '',
      paymentStatus: json['payment_status']?.toString() ?? '',
      dischargeDate: json['discharge_date']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'encounter_id': encounterId,
      'appointment_id': appointmentId,
      'patient_name': patientName,
      'patient_id': patientId,
      'vet_id': vetId,
      'vet_name': vetName,
      'date': date,
      'day': day,
      'type': type,
      'medical_record_no': medicalRecordNo,
      'invoice_status': invoiceStatus,
      'invoice_number': invoiceNumber,
      'invoice_date': invoiceDate,
      'payment_status': paymentStatus,
      'discharge_date': dischargeDate,
    };
  }
}

