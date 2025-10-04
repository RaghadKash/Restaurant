class ChangePriceByTypeModel {
  String? massage;
  int? state;
  Data? data;

  ChangePriceByTypeModel({this.massage, this.state, this.data});

  ChangePriceByTypeModel.fromJson(Map<String, dynamic> json) {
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
  String? name;
  int? price;
  int? calories;
  int? productId;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
        this.name,
        this.price,
        this.calories,
        this.productId,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    price = json['price'];
    calories = json['Calories'];
    productId = json['product_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['price'] = this.price;
    data['Calories'] = this.calories;
    data['product_id'] = this.productId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}