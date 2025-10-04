class SendPhoneForForgotPasswordModel {
  Massage? massage;
  int? state;
  String? data;

  SendPhoneForForgotPasswordModel({this.massage, this.state, this.data});

  SendPhoneForForgotPasswordModel.fromJson(Map<String, dynamic> json) {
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
  String? phone;

  Massage({this.phone});

  Massage.fromJson(Map<String, dynamic> json) {
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['phone'] = this.phone;
    return data;
  }
}