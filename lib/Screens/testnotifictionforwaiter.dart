import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled5/Screens/RatingScreen.dart';

import '../SharedThing/shared.dart';

class testNotificationForWaiter extends StatefulWidget {
  const testNotificationForWaiter({super.key});

  @override
  State<testNotificationForWaiter> createState() => _testNotificationForWaiterState();
}

class _testNotificationForWaiterState extends State<testNotificationForWaiter> {
  getInit()async{
    RemoteMessage? initialMessage=await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage?.data['notificationtype'] != null) {
      var data = json.decode(initialMessage?.data['notificationtype']);

      if (data['orderType'] == 'delivery') {
        print("hiiiiiiiiiiiiiii background");
        navigateTo(context, Rating());

      }
    }
  }
  @override

  void initState() {
    getInit();
    //when app is opened
    FirebaseMessaging.onMessage.listen((message){

      if (message.data['notificationtype'] != null) {
        var data = json.decode(message.data['notificationtype']);

        if (data['orderType'] == 'delivery') {
          print("hiiiiiiiiiiiiiii onMessage ");

        }
      }

    }).onError((error){
      print("error");
    });
    //when app in background
    FirebaseMessaging.onMessageOpenedApp.listen((message){

      print("#################################### success onMessageOpenedApp ");
      print(message.data);
      if (message.data['notificationtype'] != null) {
        var data = json.decode(message.data['notificationtype']);

        if (data['orderType'] == 'delivery') {
          print("hiiiiiiiiiiiiiii onMessageOpenedApp ");

        }
      }
      print(message.data);
    }).onError((error){
      print("error");
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(color: Colors.red,
        child: Text("test",style: TextStyle(color: Colors.yellow),),)
      ],
    );
  }
}
