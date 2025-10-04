class ShowUserReservationModel {
  List<Massage>? massage;
  int? state;
  String? data;

  ShowUserReservationModel({this.massage, this.state, this.data});

  ShowUserReservationModel.fromJson(Map<String, dynamic> json) {
    if (json['massage'] != null) {
      massage = <Massage>[];
      json['massage'].forEach((v) {
        massage!.add(new Massage.fromJson(v));
      });
    }
    state = json['state'];
    data = json['data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.massage != null) {
      data['massage'] = this.massage!.map((v) => v.toJson()).toList();
    }
    data['state'] = this.state;
    data['data'] = this.data;
    return data;
  }
}

class Massage {
  int? id;
  String? date;
  int? persons;
  int? tableStatus;
  int? timeId;
  int? userId;
  String? createdAt;
  String? updatedAt;
  List<Type>? type;
  Time? time;

  Massage(
      {this.id,
        this.date,
        this.persons,
        this.tableStatus,
        this.timeId,
        this.userId,
        this.createdAt,
        this.updatedAt,
        this.time,
        this.type});

  Massage.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    date = json['Date'];
    persons = json['persons'];
    tableStatus = json['table_status'];
    timeId = json['time_id'];
    time = json['time'] != null ? new Time.fromJson(json['time']) : null;
    userId = json['user_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['type'] != null) {
      type = <Type>[];
      json['type'].forEach((v) {
        type!.add(new Type.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['Date'] = this.date;
    data['persons'] = this.persons;
    data['table_status'] = this.tableStatus;
    data['time_id'] = this.timeId;
    data['user_id'] = this.userId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.time != null) {
      data['time'] = this.time!.toJson();
    }
    if (this.type != null) {
      data['type'] = this.type!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Time {
  int? id;
  int? time;
  int? avilable;
  String? createdAt;
  String? updatedAt;

  Time({this.id, this.time, this.avilable, this.createdAt, this.updatedAt});

  Time.fromJson(Map<String, dynamic> json) {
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
}
class Type {
  int? id;
  int? sizeId;
  int? tableId;
  int? reservationId;
  String? createdAt;
  String? updatedAt;

  Type(
      {this.id,
        this.sizeId,
        this.tableId,
        this.reservationId,
        this.createdAt,
        this.updatedAt});

  Type.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sizeId = json['size_id'];
    tableId = json['table_id'];
    reservationId = json['reservation_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['size_id'] = this.sizeId;
    data['table_id'] = this.tableId;
    data['reservation_id'] = this.reservationId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}