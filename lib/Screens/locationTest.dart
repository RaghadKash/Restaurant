import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher_string.dart';

class Locationtest extends StatelessWidget {

  String ?lat;
  String ? long;
  Future<void> openGoogleMaps(String latt,String longg) async {
    String googleURL= 'https://www.google.com/maps/search/?api=1&query=$latt,$longg';
    await canLaunchUrlString(googleURL)?await launchUrlString(googleURL):
    throw 'could not launch $googleURL';
  }
  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;
    Position position;


    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {

      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {

        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    position= await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high)
    ;


    List<Placemark> placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    print(placemarks[0].subLocality);



    return  await Geolocator.getCurrentPosition();
  }


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 80,),
        TextButton(onPressed: (){
    _determinePosition().then((value) async {
    lat = '${value.latitude}';
    long = '${value.longitude}';
    print("my current position xxxxxxxxx $lat and $long");
    // var address = await Geocoder.local.findAddressesFromCoordinates(coordinates);
    // print(address.city);
    });
        },child: Text("position")),
        SizedBox(height: 40,),

        TextButton(onPressed: (){
          openGoogleMaps(lat!,long!);
        }, child: Text('google maps'))
      ],
    );
  }
}
