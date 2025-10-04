class ShowAddressModel {
  String? s1;
  String? s2;
  String? s3;
  String? s4;
  String? s5;
  int? countryid;
  int? lastid;

  ShowAddressModel(
      {this.s1,
        this.s2,
        this.s3,
        this.s4,
        this.s5,
        this.countryid,
        this.lastid});

  ShowAddressModel.fromJson(Map<String, dynamic> json) {
    s1 = json['1'];
    s2 = json['2'];
    s3 = json['3'];
    s4 = json['4'];
    s5 = json['5'];
    countryid = json['countryid'];
    lastid = json['lastid'];
  }
  static List<ShowAddressModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => ShowAddressModel.fromJson(json)).toList();
  }

}