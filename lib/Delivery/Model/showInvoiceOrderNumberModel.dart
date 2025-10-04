class ShowInvoiceOrderNumberModel {
  NameAddress? nameAddress;
  Order? order;
  //Transport? transport;

  ShowInvoiceOrderNumberModel({this.nameAddress, this.order
  //  , this.transport
  });

  ShowInvoiceOrderNumberModel.fromJson(Map<String, dynamic> json) {
    nameAddress = json['name_address'] != null
        ? new NameAddress.fromJson(json['name_address'])
        : null;
    order = json['order'] != null ? new Order.fromJson(json['order']) : null;
    // transport = json['transport'] != null
    //     ? new Transport.fromJson(json['transport'])
    //     : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.nameAddress != null) {
      data['name_address'] = this.nameAddress!.toJson();
    }
    if (this.order != null) {
      data['order'] = this.order!.toJson();
    }
    // if (this.transport != null) {
    //   data['transport'] = this.transport!.toJson();
    // }
    return data;
  }
}

class NameAddress {
  int? id;
  int? addressId;
  int? userId;
  Address? address;
  User? user;

  NameAddress({this.id, this.addressId, this.userId, this.address, this.user});

  NameAddress.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    addressId = json['address_id'];
    userId = json['user_id'];
    address =
    json['address'] != null ? new Address.fromJson(json['address']) : null;
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['address_id'] = this.addressId;
    data['user_id'] = this.userId;
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class Address {
  String? s1;
  String? s2;
  String? s3;
  String? s4;
  String? s5;
  int? countryid;
  int? lastid;

  Address(
      {this.s1,
        this.s2,
        this.s3,
        this.s4,
        this.s5,
        this.countryid,
        this.lastid});

  Address.fromJson(Map<String, dynamic> json) {
    s1 = json['1'];
    s2 = json['2'];
    s3 = json['3'];
    s4 = json['4'];
    s5 = json['5'];
    countryid = json['countryid'];
    lastid = json['lastid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['1'] = this.s1;
    data['2'] = this.s2;
    data['3'] = this.s3;
    data['4'] = this.s4;
    data['5'] = this.s5;
    data['countryid'] = this.countryid;
    data['lastid'] = this.lastid;
    return data;
  }
}

class User {
  int? id;
  String? name;
  String? phone;

  User({this.id, this.name, this.phone});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['phone'] = this.phone;
    return data;
  }
}

class Order {
  int? id;
  int? typeId;
  int? price;
  int? statusOrder;
  String? statusInvoice;
  List<OrderDetalis>? orderDetalis;
  List<Offers>? offers;
  Notes? notes;

  Order(
      {this.id,
        this.typeId,
        this.price,
        this.statusOrder,
        this.statusInvoice,
        this.orderDetalis,
        this.offers,
        this.notes});

  Order.fromJson(Map<String, dynamic> json) {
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
    if (json['offers'] != null) {
      offers = <Offers>[];
      json['offers'].forEach((v) {
        offers!.add(new Offers.fromJson(v));
      });
    }
    notes = json['notes'] != null ? new Notes.fromJson(json['notes']) : null;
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
    if (this.offers != null) {
      data['offers'] = this.offers!.map((v) => v.toJson()).toList();
    }
    if (this.notes != null) {
      data['notes'] = this.notes!.toJson();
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
//
// class Transport {
//   Transportcost? transportcost;
//
//   Transport({this.transportcost});
//
//   Transport.fromJson(Map<String, dynamic> json) {
//     transportcost = json['transportcost'] != null
//         ? new Transportcost.fromJson(json['transportcost'])
//         : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.transportcost != null) {
//       data['transportcost'] = this.transportcost!.toJson();
//     }
//     return data;
//   }
// }
//
// class Transportcost {
//   int? id;
//   int? transportId;
//   int? cityId;
//   int? cost;
//   String? createdAt;
//   String? updatedAt;
//   Transport? transport;
//
//   Transportcost(
//       {this.id,
//         this.transportId,
//         this.cityId,
//         this.cost,
//         this.createdAt,
//         this.updatedAt,
//         this.transport});
//
//   Transportcost.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     transportId = json['transport_id'];
//     cityId = json['city_id'];
//     cost = json['cost'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     transport = json['transport'] != null
//         ? new Transport.fromJson(json['transport'])
//         : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['transport_id'] = this.transportId;
//     data['city_id'] = this.cityId;
//     data['cost'] = this.cost;
//     data['created_at'] = this.createdAt;
//     data['updated_at'] = this.updatedAt;
//     if (this.transport != null) {
//       data['transport'] = this.transport!.toJson();
//     }
//     return data;
//   }
// }
//
// class Transport {
//   int? id;
//   String? transport;
//   String? createdAt;
//   String? updatedAt;
//
//   Transport({this.id, this.transport, this.createdAt, this.updatedAt});
//
//   Transport.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     transport = json['transport'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['transport'] = this.transport;
//     data['created_at'] = this.createdAt;
//     data['updated_at'] = this.updatedAt;
//     return data;
//   }
// }