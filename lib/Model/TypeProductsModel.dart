// class TypeProductsModel {
//   String? massage;
//   int? state;
//   List<Data>? data;
//
//   TypeProductsModel({this.massage, this.state, this.data});
//
//   TypeProductsModel.fromJson(Map<String, dynamic> json) {
//     massage = json['massage'];
//     state = json['state'];
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(new Data.fromJson(v));
//       });
//     }
//   }
//
//
// }
//
// class Data {
//   int? id;
//   String? name;
//   int? price;
//   int? calories;
//   int? productId;
//   String? createdAt;
//   String? updatedAt;
//
//   Data(
//       {this.id,
//         this.name,
//         this.price,
//         this.calories,
//         this.productId,
//         this.createdAt,
//         this.updatedAt});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//     price = json['price'];
//     calories = json['Calories'];
//     productId = json['product_id'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//   }
//
//
// }