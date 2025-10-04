import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled5/Bloc/cubit/CategoryCubit.dart';
import 'package:untitled5/Bloc/cubit/ReservationCubit.dart';
import 'package:untitled5/Bloc/states/CategoryStates.dart';
import 'package:untitled5/SharedThing/shared.dart';
import 'DetailsOfWiterOrder.dart';
import 'OrderWaiter.dart';
import 'ReservationWaiter.dart';

class HomeWaiter extends StatefulWidget {
  @override
  State<HomeWaiter> createState() => _HomeWaiterState();
}

class _HomeWaiterState extends State<HomeWaiter> with SingleTickerProviderStateMixin {
  late TabController _tabController;
 // bool _isSwitchOn = false; // Add a boolean variable to track the switch state


  getInit()async{
    RemoteMessage? initialMessage=await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage?.data['notificationtype'] != null) {
      var data = json.decode(initialMessage?.data['notificationtype']);

      if (data['orderType'] == 'waiter') {
        ReservationCubit.get(context).postShowWaiter();
        ReservationCubit.get(context).postShowInvoiceOrderTableModel(tableID:data['OrderId']);
        navigateTo(context, Detailsofwiterorder());


      }
    }
  }
  @override

  void initState() {
    getInit();
    //when app is opened
    FirebaseMessaging.onMessage.listen((message){

      if (message.data['notificationtype'] != null) {
        print(message.data);

        var data = json.decode(message.data['notificationtype']);

        if (data['orderType'] == 'waiter') {
      showToast(context, "هناك طلبية تحتاج توصيل ", MyYello);
      ReservationCubit.get(context).postShowInvoiceOrderTableModel(tableID:data['OrderId']);

      ReservationCubit.get(context).postShowWaiter();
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

        if (data['orderType'] == 'waiter') {
          ReservationCubit.get(context).postShowWaiter();
          // ReservationCubit.get(context).postDataToken();
ReservationCubit.get(context).postShowInvoiceOrderTableModel(tableID:data['OrderId']);
          navigateTo(context, Detailsofwiterorder());

        }
      }
      print(message.data);
    }).onError((error){
      print("error");
    });
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CategoryCubit, CategoryStates>(
      listener: (context, state) {

      },
      builder: (context, state) => Scaffold(
        backgroundColor: Color(0xFF212121),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: MyDarkBlack,
          actions: [

            Switch(
              value: CategoryCubit.get(context).switchtoggle,
              onChanged: (value) {
                setState(() {
                  ReservationCubit.get(context).postChangeActivity();
                  ReservationCubit.get(context).postDataToken();
                 // ReservationCubit.get(context).postShowWaiter();
                  //navigateTo(context,Orderwaiter());
                  if (CategoryCubit.get(context).switchtoggle==false) {
                    showToast(context, "تم تسجيل الحضور بنجاح", Colors.green);
                  }
                  CategoryCubit.get(context).toggleSwitch(value) ;
                });
              },
              activeColor: Color(0xFFFFC107),
            ),
          ],
        ),
        body: DefaultTabController(
          length: 2,
          child: Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    TabBar(
                      controller: _tabController,
                      indicatorColor: Color(0xFFFFC107),
                      unselectedLabelColor: Colors.white60,
                      labelColor: Color(0xFFFFC107),
                      labelStyle: TextStyle(fontSize: 18),
                      labelPadding: EdgeInsets.symmetric(horizontal: 10),
                      tabs: [
                        Tab(text: 'الطلبات'),
                        Tab(text: 'الحجوزات'),
                      ],
                      onTap: (index) {
                         ReservationCubit.get(context).postShowWaiter();
                         ReservationCubit.get(context).postDataToken();

                      },
                    ),
                    if (CategoryCubit.get(context).switchtoggle) // Conditionally display the TabBarView based on the switch state
                      Flexible(
                        flex: 1,
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            Orderwaiter(),
                            ShowAllReservation()
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            backgroundColor: Color(0xffF0EFF5).withOpacity(0.1),
          ),
        ),
      ),
    );
  }
}
