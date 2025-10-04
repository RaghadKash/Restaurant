class ShowOfferDetails {
  int? idOffer;
  String? nameOffer;
  int? statusOffer;
  String? startDatetime;
  String? endDatetime;
  int? totalPrice;
  List<OrderItem>? orderItem;

  ShowOfferDetails(
      {this.idOffer,
        this.nameOffer,
        this.statusOffer,
        this.startDatetime,
        this.endDatetime,
        this.totalPrice,
        this.orderItem});

  ShowOfferDetails.fromJson(Map<String, dynamic> json) {
    idOffer = json['id_offer'];
    nameOffer = json['name_offer'];
    statusOffer = json['status_offer'];
    startDatetime = json['start_datetime'];
    endDatetime = json['end_datetime'];
    totalPrice = json['total_price'];
    if (json['order_item'] != null) {
      orderItem = <OrderItem>[];
      json['order_item'].forEach((v) {
        orderItem!.add(new OrderItem.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id_offer'] = this.idOffer;
    data['name_offer'] = this.nameOffer;
    data['status_offer'] = this.statusOffer;
    data['start_datetime'] = this.startDatetime;
    data['end_datetime'] = this.endDatetime;
    data['total_price'] = this.totalPrice;
    if (this.orderItem != null) {
      data['order_item'] = this.orderItem!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class OrderItem {
  int? id;
  int? amount;
  String? name;
  int? calories;
  String? photo;

  OrderItem({this.id, this.amount, this.name, this.calories, this.photo});

  OrderItem.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    amount = json['amount'];
    name = json['name'];
    calories = json['Calories'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['amount'] = this.amount;
    data['name'] = this.name;
    data['Calories'] = this.calories;
    data['photo'] = this.photo;
    return data;
  }
}