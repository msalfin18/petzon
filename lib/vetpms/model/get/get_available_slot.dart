class GetAvailableSlotRequestModel {
  String countryCode;
  String phone;
  String email;
  String fid;
  String allBranchStatus;
  String vet;
  String date;
  String token;
  String geo;

  GetAvailableSlotRequestModel({
    required this.countryCode,
    required this.phone,
    required this.email,
    required this.fid,
    required this.allBranchStatus,
    required this.vet,
    required this.date,
    required this.token,
    required this.geo,
  });

  factory GetAvailableSlotRequestModel.fromJson(Map<String, dynamic> json) {
    return GetAvailableSlotRequestModel(
      countryCode: json['country_code'],
      phone: json['phone'],
      email: json['email'],
      fid: json['fid'],
      allBranchStatus: json['all_branch_status'],
      vet: json['vet'],
      date: json['date'],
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
      'vet': vet,
      'date': date,
      'token': token,
      'geo': geo,
    };
  }
}



//--------------------------------------------- response ------------------------------------


class GetAvailableSlotResponseModel {
  String status;
  int count;
  List<SlotData> data;

  GetAvailableSlotResponseModel({
    required this.status,
    required this.count,
    required this.data,
  });

  factory GetAvailableSlotResponseModel.fromJson(Map<String, dynamic> json) {
    return GetAvailableSlotResponseModel(
      status: json['status'],
      count: json['count'],
      data: List<SlotData>.from(
        json['data'].map((x) => SlotData.fromJson(x)),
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


class SlotData {
  String start;
  String end;

  SlotData({
    required this.start,
    required this.end,
  });

  factory SlotData.fromJson(Map<String, dynamic> json) {
    return SlotData(
      start: json['start'],
      end: json['end'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'start': start,
      'end': end,
    };
  }

  // 🔥 Extra: formatted time (for UI)
  String get formattedSlot {
    return "${_formatTime(start)} - ${_formatTime(end)}";
  }

  String _formatTime(String time) {
    final parts = time.split(":");
    int hour = int.parse(parts[0]);
    String minute = parts[1];

    String period = hour >= 12 ? "PM" : "AM";
    hour = hour % 12;
    if (hour == 0) hour = 12;

    return "$hour:$minute $period";
  }
}


