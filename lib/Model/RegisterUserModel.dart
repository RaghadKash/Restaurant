class RegisterUserModel {
  int? massage;
  int? state;
  String? data;

  RegisterUserModel({this.massage, this.state, this.data});

  RegisterUserModel.fromJson(Map<String, dynamic> json) {
    massage = json['massage'];
    state = json['state'];
    data = json['data'];
  }


}