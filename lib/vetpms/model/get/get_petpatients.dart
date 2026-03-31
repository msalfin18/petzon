class GetPetPatientsRequestModel {
  String countryCode;
  String phone;
  String email;
  String fid;
  String allBranchStatus;
  String token;
  String geo;

  GetPetPatientsRequestModel({
    required this.countryCode,
    required this.phone,
    required this.email,
    required this.fid,
    required this.allBranchStatus,
    required this.token,
    required this.geo,
  });

  factory GetPetPatientsRequestModel.fromJson(Map<String, dynamic> json) {
    return GetPetPatientsRequestModel(
      countryCode: json['country_code'],
      phone: json['phone'],
      email: json['email'],
      fid: json['fid'],
      allBranchStatus: json['all_branch_status'],
      token: json['token'],
      geo: json['geo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'country_code': countryCode,
      'phone': phone,
      'email': email,
      'fid': fid,
      'all_branch_status': allBranchStatus,
      'token': token,
      'geo': geo,
    };
  }
}



//--------------------------------------------- response ------------------------------------



class GetPetPatientsResponseModel {
  String status;
  int count;
  List<PetPatientData> data;

  GetPetPatientsResponseModel({
    required this.status,
    required this.count,
    required this.data,
  });

  factory GetPetPatientsResponseModel.fromJson(Map<String, dynamic> json) {
    return GetPetPatientsResponseModel(
      status: json['status'],
      count: json['count'],
      data: List<PetPatientData>.from(
        json['data'].map((x) => PetPatientData.fromJson(x)),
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


class PetPatientData {
  String id;
  String patientId;
  String globalPatientId;
  String patientName;
  String patientDateOfBirth;
  String primaryColor;
  String secondaryColor;
  String species;
  String? breed; // ⚠️ nullable
  String gender;
  String image;
  String liveStatus;
  int otherBranchStatus; // ⚠️ int
  String otherBranchName;

  PetPatientData({
    required this.id,
    required this.patientId,
    required this.globalPatientId,
    required this.patientName,
    required this.patientDateOfBirth,
    required this.primaryColor,
    required this.secondaryColor,
    required this.species,
    required this.breed,
    required this.gender,
    required this.image,
    required this.liveStatus,
    required this.otherBranchStatus,
    required this.otherBranchName,
  });

  factory PetPatientData.fromJson(Map<String, dynamic> json) {
    return PetPatientData(
      id: json['id'],
      patientId: json['patientId'],
      globalPatientId: json['globalPatientId'],
      patientName: json['patientName'],
      patientDateOfBirth: json['patientDateOfBirth'],
      primaryColor: json['primaryColor'] ?? '',
      secondaryColor: json['secondaryColor'] ?? '',
      species: json['species'],
      breed: json['breed'], // can be null
      gender: json['gender'],
      image: json['image'] ?? '',
      liveStatus: json['liveStatus'],
      otherBranchStatus: json['other_branch_status'],
      otherBranchName: json['other_branch_name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patientId': patientId,
      'globalPatientId': globalPatientId,
      'patientName': patientName,
      'patientDateOfBirth': patientDateOfBirth,
      'primaryColor': primaryColor,
      'secondaryColor': secondaryColor,
      'species': species,
      'breed': breed,
      'gender': gender,
      'image': image,
      'liveStatus': liveStatus,
      'other_branch_status': otherBranchStatus,
      'other_branch_name': otherBranchName,
    };
  }
}

