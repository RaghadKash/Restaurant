class ShowAvailableOfferModel {
  List<Massage>? massage;
  int? state;
  String? data;

  ShowAvailableOfferModel({this.massage, this.state, this.data});

  ShowAvailableOfferModel.fromJson(Map<String, dynamic> json) {
    if (json['massage'] != null) {
      massage = <Massage>[];
      json['massage'].forEach((v) {
        massage!.add(new Massage.fromJson(v));
      });
    }
    state = json['state'];
    data = json['data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.massage != null) {
      data['massage'] = this.massage!.map((v) => v.toJson()).toList();
    }
    data['state'] = this.state;
    data['data'] = this.data;
    return data;
  }
}

class Massage {
  int? id;
  String? name;
  int? totalPrice;

  Massage({this.id, this.name, this.totalPrice});

  Massage.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    totalPrice = json['total_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['total_price'] = this.totalPrice;
    return data;
  }
}