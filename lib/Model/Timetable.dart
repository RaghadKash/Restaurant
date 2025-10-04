class TableModel {
  Massage? massage;
  int? state;
  String? data;

  TableModel({this.massage, this.state, this.data});

  TableModel.fromJson(Map<String, dynamic> json) {
    massage =
    json['massage'] != null ? new Massage.fromJson(json['massage']) : null;
    state = json['state'];
    data = json['data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.massage != null) {
      data['massage'] = this.massage!.toJson();
    }
    data['state'] = this.state;
    data['data'] = this.data;
    return data;
  }
}

class Massage {
  String? message;
  Data? data;

  Massage({this.message, this.data});

  Massage.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? reservationId;
  int? sizeId;
  int? tableId;
  String? updatedAt;
  String? createdAt;
  int? id;

  Data(
      {this.reservationId,
        this.sizeId,
        this.tableId,
        this.updatedAt,
        this.createdAt,
        this.id});

  Data.fromJson(Map<String, dynamic> json) {
    reservationId = json['reservation_id'];
    sizeId = json['size_id'];
    tableId = json['table_id'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reservation_id'] = this.reservationId;
    data['size_id'] = this.sizeId;
    data['table_id'] = this.tableId;
    data['updated_at'] = this.updatedAt;
    data['created_at'] = this.createdAt;
    data['id'] = this.id;
    return data;
  }
}