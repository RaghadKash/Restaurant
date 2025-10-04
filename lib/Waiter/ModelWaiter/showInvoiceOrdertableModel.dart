class ShowInvoiceOrderTableModel {
  String? massage;
  int? state;
  Data? data;

  ShowInvoiceOrderTableModel({this.massage, this.state, this.data});

  ShowInvoiceOrderTableModel.fromJson(Map<String, dynamic> json) {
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
  int? typeId;
  int? price;
  int? statusOrder;
  String? statusInvoice;
  List<OrderDetalis>? orderDetalis;
  Notes? notes;
  List<Offers>? offers;

  Data(
      {this.id,
        this.typeId,
        this.price,
        this.statusOrder,
        this.statusInvoice,
        this.orderDetalis,
        this.notes,
        this.offers});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    typeId = json['type_id'];
    price = json['price'];
    statusOrder = json['status_order'];
    statusInvoice = json['status_invoice'];
    if (json['order_detalis'] != null) {
      orderDetalis = <OrderDetalis>[];
      json['order_detalis'].forEach((v) {
        orderDetalis!.add(new OrderDetalis.fromJson(v));
      });
    }
    notes = json['notes'] != null ? new Notes.fromJson(json['notes']) : null;
    if (json['offers'] != null) {
      offers = <Offers>[];
      json['offers'].forEach((v) {
        offers!.add(new Offers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['type_id'] = this.typeId;
    data['price'] = this.price;
    data['status_order'] = this.statusOrder;
    data['status_invoice'] = this.statusInvoice;
    if (this.orderDetalis != null) {
      data['order_detalis'] =
          this.orderDetalis!.map((v) => v.toJson()).toList();
    }
    if (this.notes != null) {
      data['notes'] = this.notes!.toJson();
    }
    if (this.offers != null) {
      data['offers'] = this.offers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class OrderDetalis {
  int? id;
  int? orderId;
  int? productId;
  int? amount;
  int? pricePreOne;
  int? totalPrice;
  ProductType? productType;

  OrderDetalis(
      {this.id,
        this.orderId,
        this.productId,
        this.amount,
        this.pricePreOne,
        this.totalPrice,
        this.productType});

  OrderDetalis.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    orderId = json['order_id'];
    productId = json['product_id'];
    amount = json['amount'];
    pricePreOne = json['price_pre_one'];
    totalPrice = json['total_price'];
    productType = json['product_type'] != null
        ? new ProductType.fromJson(json['product_type'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['order_id'] = this.orderId;
    data['product_id'] = this.productId;
    data['amount'] = this.amount;
    data['price_pre_one'] = this.pricePreOne;
    data['total_price'] = this.totalPrice;
    if (this.productType != null) {
      data['product_type'] = this.productType!.toJson();
    }
    return data;
  }
}

class ProductType {
  int? id;
  String? name;
  int? price;
  int? calories;
  String? totalRatings;
  int? categoryId;

  ProductType(
      {this.id,
        this.name,
        this.price,
        this.calories,
        this.totalRatings,
        this.categoryId});

  ProductType.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    price = json['price'];
    calories = json['Calories'];
    totalRatings = json['total_ratings'];
    categoryId = json['category_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['price'] = this.price;
    data['Calories'] = this.calories;
    data['total_ratings'] = this.totalRatings;
    data['category_id'] = this.categoryId;
    return data;
  }
}

class Notes {
  int? id;
  String? notes;
  int? orderId;
  String? createdAt;
  String? updatedAt;

  Notes({this.id, this.notes, this.orderId, this.createdAt, this.updatedAt});

  Notes.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    notes = json['notes'];
    orderId = json['order_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['notes'] = this.notes;
    data['order_id'] = this.orderId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Offers {
  int? id;
  String? name;
  int? statusOffer;
  String? startDatetime;
  String? endDatetime;
  int? totalPrice;
  Pivot? pivot;

  Offers(
      {this.id,
        this.name,
        this.statusOffer,
        this.startDatetime,
        this.endDatetime,
        this.totalPrice,
        this.pivot});

  Offers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    statusOffer = json['status_offer'];
    startDatetime = json['start_datetime'];
    endDatetime = json['end_datetime'];
    totalPrice = json['total_price'];
    pivot = json['pivot'] != null ? new Pivot.fromJson(json['pivot']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['status_offer'] = this.statusOffer;
    data['start_datetime'] = this.startDatetime;
    data['end_datetime'] = this.endDatetime;
    data['total_price'] = this.totalPrice;
    if (this.pivot != null) {
      data['pivot'] = this.pivot!.toJson();
    }
    return data;
  }
}

class Pivot {
  int? orderId;
  int? offerId;
  int? amount;

  Pivot({this.orderId, this.offerId, this.amount});

  Pivot.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    offerId = json['offer_id'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['order_id'] = this.orderId;
    data['offer_id'] = this.offerId;
    data['amount'] = this.amount;
    return data;
  }
}