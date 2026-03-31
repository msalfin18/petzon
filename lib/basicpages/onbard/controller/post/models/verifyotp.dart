class VerifyOtpRequestModel {
  String? mobile;
  String? ccode;
  String? deviceId;
  String? otp;
  String? geo;

  VerifyOtpRequestModel({
    this.mobile,
    this.ccode,
    this.deviceId,
    this.otp,
    this.geo,
  });

  VerifyOtpRequestModel.fromJson(Map<String, dynamic> json) {
    mobile = json['mobile'];
    ccode = json['ccode'];
    deviceId = json['device_id'];
    otp = json['otp'];
    geo = json['geo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['mobile'] = mobile;
    data['ccode'] = ccode;
    data['device_id'] = deviceId;
    data['otp'] = otp;
    data['geo'] = geo;
    return data;
  }
}




class VerifyOtpResponseModel {
  String? status;
  String? token;
  String? mobile;
  String? cc;
  String? deviceid;
  int? userId;
  String? name;
  String? email;
  String? username;
  String? currency;
  String? rootDomain;
  int? newUser;

  VerifyOtpResponseModel({
    this.status,
    this.token,
    this.mobile,
    this.cc,
    this.deviceid,
    this.userId,
    this.name,
    this.email,
    this.username,
    this.currency,
    this.rootDomain,
    this.newUser,
  });

  VerifyOtpResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    token = json['token'];
    mobile = json['mobile'];
    cc = json['cc'];
    deviceid = json['deviceid'];
    userId = json['user_id'];
    name = json['name'];
    email = json['email'];
    username = json['username'];
    currency = json['currency'];
    rootDomain = json['root_domain'];
    newUser = json['new_user'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['status'] = status;
    data['token'] = token;
    data['mobile'] = mobile;
    data['cc'] = cc;
    data['deviceid'] = deviceid;
    data['user_id'] = userId;
    data['name'] = name;
    data['email'] = email;
    data['username'] = username;
    data['currency'] = currency;
    data['root_domain'] = rootDomain;
    data['new_user'] = newUser;
    return data;
  }
}