class CategoryModel {
  String? massage;
  int? state;
  List<Data>? data;

  CategoryModel({this.massage, this.state, this.data});

  CategoryModel.fromJson(Map<String, dynamic> json) {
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
  int? id;
  String? categoryName;
  int? sectionId;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
        this.categoryName,
        this.sectionId,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    categoryName = json['category_name'];
    sectionId = json['section_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }


}