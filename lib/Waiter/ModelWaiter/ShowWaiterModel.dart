
class ShowWaiterModel {
  int? id;
  int? waiterId;
  int? orderId;
  int? jobs;
  String? createdAt;
  String? updatedAt;
  Order? order;

  ShowWaiterModel(
      {this.id,
        this.waiterId,
        this.orderId,
        this.jobs,
        this.createdAt,
        this.updatedAt,
        this.order});

  ShowWaiterModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    waiterId = json['waiter_id'];
    orderId = json['order_id'];
    jobs = json['jobs'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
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
    if (this.order != null) {
      data['order'] = this.order!.toJson();
    }
    return data;
  }
}

class Order {
  int? id;
  int? typeId;
  int? price;
  int? statusOrder;
  String? statusInvoice;
  Table? table;

  Order(
      {this.id,
        this.typeId,
        this.price,
        this.statusOrder,
        this.statusInvoice,
        this.table});

  Order.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    typeId = json['type_id'];
    price = json['price'];
    statusOrder = json['status_order'];
    statusInvoice = json['status_invoice'];
    table = json['table'] != null ? new Table.fromJson(json['table']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['type_id'] = this.typeId;
    data['price'] = this.price;
    data['status_order'] = this.statusOrder;
    data['status_invoice'] = this.statusInvoice;
    if (this.table != null) {
      data['table'] = this.table!.toJson();
    }
    return data;
  }
}

class Table {
  int? id;
  int? orderId;
  int? tableId;
  String? createdAt;
  String? updatedAt;

  Table({this.id, this.orderId, this.tableId, this.createdAt, this.updatedAt});

  Table.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    orderId = json['order_id'];
    tableId = json['table_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['order_id'] = this.orderId;
    data['table_id'] = this.tableId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}