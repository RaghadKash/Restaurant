

class ProductsModel {
  String? massage;
  int? state;
  List<Data>? data;

  ProductsModel({this.massage, this.state, this.data});

  ProductsModel.fromJson(Map<String, dynamic> json) {
    massage = json['massage'];
    state = json['state'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }


}

class Data {
  String? productName;
  String? productInformation;
  String? productPath;
  int? categoryId;
  String? categoryName;
  String?total_ratings;
  int?id;

  Data(
      {this.productName,
        this.productInformation,
        this.productPath,
        this.categoryId,
        this.categoryName,
      this.total_ratings,
      this.id});

  Data.fromJson(Map<String, dynamic> json) {
    productName = json['product_name'];
    productInformation = json['product_information'];
    productPath = json['product_path'];
    categoryId = json['category_id'];
    categoryName = json['category_name'];
    total_ratings=json['total_ratings'];
    id=json['id'];
  }
}