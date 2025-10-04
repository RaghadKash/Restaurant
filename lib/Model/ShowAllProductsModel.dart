class ShowAllProductsModel {
  String? massage;
  int? state;
  List<Data>? data;

  ShowAllProductsModel({this.massage, this.state, this.data});

  ShowAllProductsModel.fromJson(Map<String, dynamic> json) {
    massage = json['massage'];
    state = json['state'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['massage'] = this.massage;
    data['state'] = this.state;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? productName;
  int? price;
  int? calories;
  String? productInformation;
  String? productPath;
  int? categoryId;
  String? categoryName;
  int? id;

  Data(
      {this.productName,
        this.price,
        this.calories,
        this.productInformation,
        this.productPath,
        this.categoryId,
        this.categoryName,
        this.id});

  Data.fromJson(Map<String, dynamic> json) {
    productName = json['product_name'];
    price = json['price'];
    calories = json['Calories'];
    productInformation = json['product_information'];
    productPath = json['product_path'];
    categoryId = json['category_id'];
    categoryName = json['category_name'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['product_name'] = this.productName;
    data['price'] = this.price;
    data['Calories'] = this.calories;
    data['product_information'] = this.productInformation;
    data['product_path'] = this.productPath;
    data['category_id'] = this.categoryId;
    data['category_name'] = this.categoryName;
    data['id'] = this.id;
    return data;
  }
}