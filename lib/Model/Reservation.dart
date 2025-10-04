

class Reservation {
  int? id;
  int? time;
  int? avilable;
  String? createdAt;
  String? updatedAt;

  Reservation(
      { this.id, this.time, this.avilable, this.createdAt, this.updatedAt});

  Reservation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    time = json['time'];
    avilable = json['avilable'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['time'] = this.time;
    data['avilable'] = this.avilable;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
  // static List<Reservation> parseReservations(String responseBody) {
  //   final parsed = jsonDecode(responseBody).cast<Map<String, dynamic>>();
  //   return parsed.map<Reservation>((json) => Reservation.fromJson(json)).toList();
  // }
}