class StatusOrderModel {
  String? massage;
  int? state;
  Data? data;

  StatusOrderModel({this.massage, this.state, this.data});

  StatusOrderModel.fromJson(Map<String, dynamic> json) {
    massage = json['massage'];
    state = json['state'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['massage'] = this.massage;
    data['state'] = this.state;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  int? typeId;
  int? price;
  int? statusOrder;
  String? statusInvoice;

  Data(
      {this.id, this.typeId, this.price, this.statusOrder, this.statusInvoice});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    typeId = json['type_id'];
    price = json['price'];
    statusOrder = json['status_order'];
    statusInvoice = json['status_invoice'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['type_id'] = this.typeId;
    data['price'] = this.price;
    data['status_order'] = this.statusOrder;
    data['status_invoice'] = this.statusInvoice;
    return data;
  }
}