class DetailsProductModel {
  String? massage;
  int? state;
  Data? data;
  DetailsProductModel({this.massage, this.state, this.data});
  DetailsProductModel.fromJson(Map<String, dynamic> json) {
    massage = json['massage'];
    state = json['state'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }
}
class Data {
  String? productName;
  //String? name;
  int? id;
  int? price;
  int? calories;
  String? productInformation;
  String? productPath;
  int? categoryId;
  String? categoryName;

  Data(
      {this.productName,
        this.id,
        this.price,
        this.calories,
        this.productInformation,
        this.productPath,
        this.categoryId,
        this.categoryName});

  Data.fromJson(Map<String, dynamic> json) {
    productName = json['product_name'];
    id = json['id'];
    price = json['price'];
    calories = json['Calories'];
    productInformation = json['product_information'];
    productPath = json['product_path'];
    categoryId = json['category_id'];
    categoryName = json['category_name'];
  }
}
