class ShowDeliveryOrderModel {
  int? id;
  int? waiterId;
  int? orderId;
  int? jobs;
  String? createdAt;
  String? updatedAt;
  Address? address;
  Order? order;

  ShowDeliveryOrderModel(
      {this.id,
        this.waiterId,
        this.orderId,
        this.jobs,
        this.createdAt,
        this.updatedAt,
        this.address,
        this.order});

  ShowDeliveryOrderModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    waiterId = json['waiter_id'];
    orderId = json['order_id'];
    jobs = json['jobs'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    address =
    json['address'] != null ? new Address.fromJson(json['address']) : null;
    order = json['order'] != null ? new Order.fromJson(json['order']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['waiter_id'] = this.waiterId;
    data['order_id'] = this.orderId;
    data['jobs'] = this.jobs;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    if (this.order != null) {
      data['order'] = this.order!.toJson();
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

class Order {
  int? id;
  int? typeId;
  int? price;
  int? statusOrder;
  String? statusInvoice;
  OrderExternal? orderExternal;

  Order(
      {this.id,
        this.typeId,
        this.price,
        this.statusOrder,
        this.statusInvoice,
        this.orderExternal});

  Order.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    typeId = json['type_id'];
    price = json['price'];
    statusOrder = json['status_order'];
    statusInvoice = json['status_invoice'];
    orderExternal = json['order_external'] != null
        ? new OrderExternal.fromJson(json['order_external'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['type_id'] = this.typeId;
    data['price'] = this.price;
    data['status_order'] = this.statusOrder;
    data['status_invoice'] = this.statusInvoice;
    if (this.orderExternal != null) {
      data['order_external'] = this.orderExternal!.toJson();
    }
    return data;
  }
}

class OrderExternal {
  int? id;
  int? userAddressId;
  int? orderId;
  int? trnsporationCostsId;
  UserAddress? userAddress;

  OrderExternal(
      {this.id,
        this.userAddressId,
        this.orderId,
        this.trnsporationCostsId,
        this.userAddress});

  OrderExternal.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userAddressId = json['user_address_id'];
    orderId = json['order_id'];
    trnsporationCostsId = json['trnsporation_costs_id'];
    userAddress = json['user_address'] != null
        ? new UserAddress.fromJson(json['user_address'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_address_id'] = this.userAddressId;
    data['order_id'] = this.orderId;
    data['trnsporation_costs_id'] = this.trnsporationCostsId;
    if (this.userAddress != null) {
      data['user_address'] = this.userAddress!.toJson();
    }
    return data;
  }
}

class UserAddress {
  int? id;
  int? addressId;
  int? userId;
  User? user;

  UserAddress({this.id, this.addressId, this.userId, this.user});

  UserAddress.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    addressId = json['address_id'];
    userId = json['user_id'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['address_id'] = this.addressId;
    data['user_id'] = this.userId;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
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