class GetAllVetsRequestModel {
  String countryCode;
  String phone;
  String email;
  String fid;
  String geo;
  String type;
  String token;

  GetAllVetsRequestModel({
    required this.countryCode,
    required this.phone,
    required this.email,
    required this.fid,
    required this.geo,
    required this.type,
    required this.token,
  });

  factory GetAllVetsRequestModel.fromJson(Map<String, dynamic> json) {
    return GetAllVetsRequestModel(
      countryCode: json['country_code'],
      phone: json['phone'],
      email: json['email'],
      fid: json['fid'],
      geo: json['geo'],
      type: json['type'],
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'country_code': countryCode,
      'phone': phone,
      'email': email,
      'fid': fid,
      'geo': geo,
      'type': type,
      'token': token,
    };
  }
}


//--------------------------------------------- response ------------------------------------


class GetAllVetsResponseModel {
  String status;
  int count;
  List<AllVetData> data;

  GetAllVetsResponseModel({
    required this.status,
    required this.count,
    required this.data,
  });

  factory GetAllVetsResponseModel.fromJson(Map<String, dynamic> json) {
    return GetAllVetsResponseModel(
      status: json['status'],
      count: json['count'],
      data: List<AllVetData>.from(
        json['data'].map((x) => AllVetData.fromJson(x)),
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


class AllVetData {
  String id;
  String name;
  String designation;
  String profilePic;
  String bio;
  String licenceNo;
  String qualification;
  String profilePicture;

  AllVetData({
    required this.id,
    required this.name,
    required this.designation,
    required this.profilePic,
    required this.bio,
    required this.licenceNo,
    required this.qualification,
    required this.profilePicture,
  });

  factory AllVetData.fromJson(Map<String, dynamic> json) {
    return AllVetData(
      id: json['id'],
      name: json['name'],
      designation: json['designation'] ?? '',
      profilePic: json['profile_pic'] ?? '',
      bio: json['bio'] ?? '',
      licenceNo: json['licence_no'] ?? '',
      qualification: json['qualification'] ?? '',
      profilePicture: json['profile_picture'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'designation': designation,
      'profile_pic': profilePic,
      'bio': bio,
      'licence_no': licenceNo,
      'qualification': qualification,
      'profile_picture': profilePicture,
    };
  }
}

  