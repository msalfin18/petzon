class ConsultationDetailedRequestModel {
  String countryCode;
  String phone;
  String email;
  String token;
  String geo;
  String fid;
  String encounterId;

  ConsultationDetailedRequestModel({
    required this.countryCode,
    required this.phone,
    required this.email,
    required this.token,
    required this.geo,
    required this.fid,
    required this.encounterId,
  });

  factory ConsultationDetailedRequestModel.fromJson(Map<String, dynamic> json) {
    return ConsultationDetailedRequestModel(
      countryCode: json['country_code'],
      phone: json['phone'],
      email: json['email'],
      token: json['token'],
      geo: json['geo'],
      fid: json['fid'],
      encounterId: json['encounter_id'],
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
      'encounter_id': encounterId,
    };
  }
}


//--------------------------------------------- response ------------------------------------


class ConsultationDetailedResponseModel {
  int status;
  String message;
  List<ConsultationDetailData> data;

  ConsultationDetailedResponseModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory ConsultationDetailedResponseModel.fromJson(Map<String, dynamic> json) {
    return ConsultationDetailedResponseModel(
      status: json['status'],
      message: json['message'],
      data: List<ConsultationDetailData>.from(
        json['data'].map((x) => ConsultationDetailData.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data.map((x) => x.toJson()).toList(),
    };
  }
}


class ConsultationDetailData {
  String encounterId;
  String appointmentId;
  String patientName;
  String patientId;
  String vetId;
  String vetName;
  String date;
  String day;
  String type;
  String medicalRecordNo;
  String invoiceStatus;
  String invoiceNumber;
  String invoiceDate;
  String paymentStatus;
  String dischargeDate;

  String? labReportLink;
  String? prescriptionLink;
  String? caseSummaryLink;
  String? invoiceLink;

  List<FormData> forms;
  String dailyPatientRecord;

  ConsultationDetailData({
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
    required this.labReportLink,
    required this.prescriptionLink,
    required this.caseSummaryLink,
    required this.invoiceLink,
    required this.forms,
    required this.dailyPatientRecord,
  });

  factory ConsultationDetailData.fromJson(Map<String, dynamic> json) {
    return ConsultationDetailData(
      encounterId: json['encounter_id'],
      appointmentId: json['appointment_id'],
      patientName: json['patient_name'],
      patientId: json['patient_id'],
      vetId: json['vet_id'],
      vetName: json['vet_name'],
      date: json['date'],
      day: json['day'],
      type: json['type'],
      medicalRecordNo: json['medical_record_no'],
      invoiceStatus: json['invoice_status'],
      invoiceNumber: json['invoice_number'],
      invoiceDate: json['invoice_date'],
      paymentStatus: json['payment_status'] ?? '',
      dischargeDate: json['discharge_date'],

      labReportLink: json['lab_report_link'],
      prescriptionLink: json['prescription_link'],
      caseSummaryLink: json['case_summary_link'],
      invoiceLink: json['invoice_link'],

      forms: List<FormData>.from(
        json['forms'].map((x) => FormData.fromJson(x)),
      ),

      dailyPatientRecord: json['daily_patient_record'],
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
      'lab_report_link': labReportLink,
      'prescription_link': prescriptionLink,
      'case_summary_link': caseSummaryLink,
      'invoice_link': invoiceLink,
      'forms': forms.map((x) => x.toJson()).toList(),
      'daily_patient_record': dailyPatientRecord,
    };
  }
}


class FormData {
  String formId;
  String formName;
  String formLink;

  FormData({
    required this.formId,
    required this.formName,
    required this.formLink,
  });

  factory FormData.fromJson(Map<String, dynamic> json) {
    return FormData(
      formId: json['form_id'],
      formName: json['form_name'],
      formLink: json['form_link'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'form_id': formId,
      'form_name': formName,
      'form_link': formLink,
    };
  }
}


