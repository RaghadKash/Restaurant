class ChangeActivityModel {
  int? id;
  bool? active;
  int? userId;
  String? createdAt;
  String? updatedAt;

  ChangeActivityModel(
      {this.id, this.active, this.userId, this.createdAt, this.updatedAt});

  ChangeActivityModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    active = json['active'];
    userId = json['user_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['active'] = this.active;
    data['user_id'] = this.userId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}