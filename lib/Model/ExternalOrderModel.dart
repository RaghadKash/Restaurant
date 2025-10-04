class ExternalOrderModel {
  int? id;
  String? message;

  ExternalOrderModel({this.id, this.message});

  ExternalOrderModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['message'] = this.message;
    return data;
  }
}