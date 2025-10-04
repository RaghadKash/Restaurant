// class MyOrdersModel {
//   List<Massage>? massage;
//   int? state;
//   String? data;
//
//   MyOrdersModel({this.massage, this.state, this.data});
//
//   MyOrdersModel.fromJson(Map<String, dynamic> json) {
//     if (json['massage'] != null) {
//       massage = <Massage>[];
//       json['massage'].forEach((v) {
//         massage!.add(new Massage.fromJson(v));
//       });
//     }
//     state = json['state'];
//     data = json['data'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.massage != null) {
//       data['massage'] = this.massage!.map((v) => v.toJson()).toList();
//     }
//     data['state'] = this.state;
//     data['data'] = this.data;
//     return data;
//   }
// }
//
// class Massage {
//   int? id;
//   int? typeId;
//   int? price;
//   String? statusInvoice;
//
//   Massage({this.id, this.typeId, this.price, this.statusInvoice});
//
//   Massage.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     typeId = json['type_id'];
//     price = json['price'];
//     statusInvoice = json['status_invoice'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['type_id'] = this.typeId;
//     data['price'] = this.price;
//     data['status_invoice'] = this.statusInvoice;
//     return data;
//   }
// }
class MyOrdersModel {
  List<Massage>? massage;
  int? state;
  String? data;

  MyOrdersModel({this.massage, this.state, this.data});

  MyOrdersModel.fromJson(Map<String, dynamic> json) {
    if (json['massage'] != null) {
      massage = <Massage>[];
      json['massage'].forEach((v) {
        massage!.add(Massage.fromJson(v));
      });
    }
    state = json['state'];
    data = json['data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (massage != null) {
      data['massage'] = massage!.map((v) => v.toJson()).toList();
    }
    data['state'] = state;
    data['data'] = this.data;
    return data;
  }
}

class Massage {
  int? id;
  int? typeId;
  int? price;
  String? statusInvoice;

  Massage({this.id, this.typeId, this.price, this.statusInvoice});

  Massage.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    typeId = json['type_id'];
    price = json['price'];
    statusInvoice = json['status_invoice'] == '0' ? 'غير مدفوعة' : 'مدفوعة';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type_id'] = typeId;
    data['price'] = price;
    data['status_invoice'] = statusInvoice;
    return data;
  }
}
