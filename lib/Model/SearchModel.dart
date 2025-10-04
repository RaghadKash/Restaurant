class SearchProductModel {
  int? id;
  String? name;
  int? price;
  int? calories;
  int? status;
  String? totalRatings;
  int? categoryId;
  Product? product;

  SearchProductModel(
      {this.id,
        this.name,
        this.price,
        this.calories,
        this.status,
        this.totalRatings,
        this.categoryId,
        this.product});

  SearchProductModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    price = json['price'];
    calories = json['Calories'];
    status = json['status'];
    totalRatings = json['total_ratings'];
    categoryId = json['category_id'];
    product =
    json['product'] != null ? new Product.fromJson(json['product']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['price'] = this.price;
    data['Calories'] = this.calories;
    data['status'] = this.status;
    data['total_ratings'] = this.totalRatings;
    data['category_id'] = this.categoryId;
    if (this.product != null) {
      data['product'] = this.product!.toJson();
    }
    return data;
  }
}

class Product {
  int? id;
  String? productPath;
  String? productInformation;
  String? createdAt;
  String? updatedAt;

  Product(
      {this.id,
        this.productPath,
        this.productInformation,
        this.createdAt,
        this.updatedAt});

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productPath = json['product_path'];
    productInformation = json['product_information'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['product_path'] = this.productPath;
    data['product_information'] = this.productInformation;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}