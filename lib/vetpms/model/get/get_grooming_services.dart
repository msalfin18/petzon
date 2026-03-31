class GetGroomServicesRequestModel {
  String countryCode;
  String phone;
  String email;
  String fid;
  String token;
  String geo;

  GetGroomServicesRequestModel({
    required this.countryCode,
    required this.phone,
    required this.email,
    required this.fid,
    required this.token,
    required this.geo,
  });

  factory GetGroomServicesRequestModel.fromJson(Map<String, dynamic> json) {
    return GetGroomServicesRequestModel(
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
      'country_code': countryCode,
      'phone': phone,
      'email': email,
      'fid': fid,
      'token': token,
      'geo': geo,
    };
  }
}



//------------------------------- response ------------------------------------------------------------------


class GetGroomServicesResponseModel {
  String status;
  int count;
  List<GroomServiceData> data;

  GetGroomServicesResponseModel({
    required this.status,
    required this.count,
    required this.data,
  });

  factory GetGroomServicesResponseModel.fromJson(Map<String, dynamic> json) {
    return GetGroomServicesResponseModel(
      status: json['status'],
      count: json['count'],
      data: List<GroomServiceData>.from(
        json['data'].map((x) => GroomServiceData.fromJson(x)),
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

class GroomServiceData {
  String id;
  String name;
  String price;

  GroomServiceData({
    required this.id,
    required this.name,
    required this.price,
  });

  factory GroomServiceData.fromJson(Map<String, dynamic> json) {
    return GroomServiceData(
      id: json['id'],
      name: json['name'],
      price: json['price'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
    };
  }

}

