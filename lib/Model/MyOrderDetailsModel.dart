class MyOrderDetailsModel {
  Massage? massage;
  int? state;
  String? data;

  MyOrderDetailsModel({this.massage, this.state, this.data});

  MyOrderDetailsModel.fromJson(Map<String, dynamic> json) {
    massage =
    json['massage'] != null ? new Massage.fromJson(json['massage']) : null;
    state = json['state'];
    data = json['data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.massage != null) {
      data['massage'] = this.massage!.toJson();
    }
    data['state'] = this.state;
    data['data'] = this.data;
    return data;
  }
}

class Massage {
  Order? order;
  Transportcost? transportcost;

  Massage({this.order, this.transportcost});

  Massage.fromJson(Map<String, dynamic> json) {
    order = json['order'] != null ? new Order.fromJson(json['order']) : null;
    transportcost = json['transportcost'] != null
        ? new Transportcost.fromJson(json['transportcost'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.order != null) {
      data['order'] = this.order!.toJson();
    }
    if (this.transportcost != null) {
      data['transportcost'] = this.transportcost!.toJson();
    }
    return data;
  }
}

class Order {
  int? id;
  int? typeId;
  int? price;
  //int? statusOrder;
  String? statusOrder;
  String? statusInvoice;
  List<OrderDetalis>? orderDetalis;
  List<Offers>? offers;

  Order(
      {this.id,
        this.typeId,
        this.price,
        this.statusOrder,
        this.statusInvoice,
        this.orderDetalis,
        this.offers});

  Order.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    typeId = json['type_id'];
    price = json['price'];
   // statusOrder = json['status_order'];
    switch (json['status_order']) {
      case 0:
        statusOrder = 'غير جاهزة';
        break;
      case 1:
        statusOrder = 'جاهزة';
        break;
      case 2:
        statusOrder = 'موصلة';
        break;
      default:
        statusOrder = 'غير معروف'; // Optional: handle unknown status
    }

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
  int? categoryId;
  Product? product;

  ProductType(
      {this.id,
        this.name,
        this.price,
        this.calories,
        this.categoryId,
        this.product});

  ProductType.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    price = json['price'];
    calories = json['Calories'];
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
  int? totalRatings;
  String? createdAt;
  String? updatedAt;

  Product(
      {this.id,
        this.productPath,
        this.productInformation,
        this.totalRatings,
        this.createdAt,
        this.updatedAt});

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productPath = json['product_path'];
    productInformation = json['product_information'];
    totalRatings = json['total_ratings'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['product_path'] = this.productPath;
    data['product_information'] = this.productInformation;
    data['total_ratings'] = this.totalRatings;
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

class Transportcost {
  int? id;
  int? transportId;
  int? cityId;
  int? cost;
  String? createdAt;
  String? updatedAt;
  Transport? transport;

  Transportcost(
      {this.id,
        this.transportId,
        this.cityId,
        this.cost,
        this.createdAt,
        this.updatedAt,
        this.transport});

  Transportcost.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    transportId = json['transport_id'];
    cityId = json['city_id'];
    cost = json['cost'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    transport = json['transport'] != null
        ? new Transport.fromJson(json['transport'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['transport_id'] = this.transportId;
    data['city_id'] = this.cityId;
    data['cost'] = this.cost;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.transport != null) {
      data['transport'] = this.transport!.toJson();
    }
    return data;
  }
}

class Transport {
  int? id;
  String? transport;
  String? createdAt;
  String? updatedAt;

  Transport({this.id, this.transport, this.createdAt, this.updatedAt});

  Transport.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    transport = json['transport'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['transport'] = this.transport;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}