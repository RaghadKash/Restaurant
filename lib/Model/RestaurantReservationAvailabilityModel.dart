class RestaurantReservationAvailabilityModel{
  String? massage;
  int? state;
  int? data;

  RestaurantReservationAvailabilityModel({this.massage, this.state, this.data});

  RestaurantReservationAvailabilityModel.fromJson(Map<String, dynamic> json) {
    massage = json['massage'];
    state = json['state'];
    data = json['data'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['massage'] = this.massage;
    data['state'] = this.state;
    data['data'] = this.data;
    return data;
  }
}