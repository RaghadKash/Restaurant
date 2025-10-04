import 'dart:convert';

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Bloc/cubit/CategoryCubit.dart';
import '../../Bloc/cubit/ReservationCubit.dart';
import '../../Bloc/states/CategoryStates.dart';
import '../../Bloc/states/ReservationState.dart';
import '../../Screens/RatingScreen.dart';
import '../../SharedThing/shared.dart';

import 'detailsOfEachOrder.dart';

class OrdersToDelivery extends StatefulWidget {
  const OrdersToDelivery({super.key});

  @override
  State<OrdersToDelivery> createState() => _OrdersToDeliveryState();
}

class _OrdersToDeliveryState extends State<OrdersToDelivery> {
  // bool _isSwitchOn = false;
  List<int> items = List.generate(4, (index) => index); // List of items

  getInit()async{
    RemoteMessage? initialMessage=await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage?.data['notificationtype'] != null) {
      var data = json.decode(initialMessage?.data['notificationtype']);

      if (data['orderType'] == 'delivery') {
        ReservationCubit.get(context).postDetailsOfDeliveryOrder(order_id:data['OrderId']);
        navigateTo(context, DetailsOfEachOrdersToDelivery());

      }
    }
  }
  @override

  void initState() {
    getInit();
    //when app is opened
    FirebaseMessaging.onMessage.listen((message){
      print(message.data);
      if (message.data['notificationtype'] != null) {
        var data = json.decode(message.data['notificationtype']);

        if (data['orderType'] == 'delivery') {
          ReservationCubit.get(context).postDetailsOfDeliveryOrder(order_id:data['OrderId']);
          showToast(context, "هناك طلبية تحتاج توصيل ", MyYello);
          navigateTo(context, DetailsOfEachOrdersToDelivery());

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
          ReservationCubit.get(context).postDetailsOfDeliveryOrder(order_id:data['OrderId']);
          navigateTo(context, DetailsOfEachOrdersToDelivery());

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

    var cubit = ReservationCubit.get(context);
    return BlocConsumer<ReservationCubit, ReservationState>(
      listener: (context, state) {},
      builder: (context, state) => Scaffold(
        backgroundColor: Color(0xFF212121),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
            //  crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Switch(
                      value: CategoryCubit.get(context).switchtoggle,
                      onChanged: (value) {
                        setState(() {
                          if (CategoryCubit.get(context).switchtoggle==false) {
                            showToast(context, "تم تسجيل الحضور بنجاح", Colors.green);
                          }
                          CategoryCubit.get(context).toggleSwitch(value);

                          ReservationCubit.get(context).postChangeActivity();
                          ReservationCubit.get(context).postShowDelivery();
                        });
                      },
                      activeColor: Color(0xFFFFC107),
                    ),
                  ],
                ),
                Mydivider(color: MyWhite),
                SizedBox(
                  height: 30,
                ),
                ConditionalBuilder(
                  condition: ReservationCubit.get(context).showdelivery.isNotEmpty,
                  builder: (context) {
                    return Expanded(
                      child:(CategoryCubit.get(context).switchtoggle) ?ListView.separated(
                        itemBuilder: (context, index) => item(context, index ),
                        separatorBuilder: (context, index) {
                          return SizedBox(height: 15);
                        },
                        itemCount: cubit.showdelivery.length,
                      ):Container(),
                    );
                  },
                  fallback: (context) {
                  return SizedBox();
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget item(  BuildContext context,int index,) {

    return InkWell(
      onTap: (){
        int? c;
        c=ReservationCubit.get(context).showdelivery[index].order?.orderExternal?.orderId;
        ReservationCubit.get(context).postDetailsOfDeliveryOrder(order_id:c);
        navigateTo(context, DetailsOfEachOrdersToDelivery());
      },

      //child: Dismissible(
      // key: ValueKey(item),
      // direction: DismissDirection.endToStart,
      // onDismissed: (direction) {
      //   setState(() {
      //     items.removeAt(index);
      //   });
      //   ScaffoldMessenger.of(context).showSnackBar(
      //     SnackBar(content: Text('Item dismissed')),
      //   );
      // },
      // background: Container(
      //   color: Colors.red,
      //   alignment: Alignment.centerRight,
      //   padding: EdgeInsets.symmetric(horizontal: 20),
      //   child: Icon(Icons.delete, color: Colors.white),
      // ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text("raghaaaaaaaaaaaaaaaaaaad"),
            Container(
              width: 335,
              height: 113,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: MyYello,
              ),
            ),
            Container(
              width: 330,
              height: 105,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: MyWhite,

              ),
              child: Padding(
                padding: const EdgeInsets.all(2.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      width: 200,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [

                          Text(
                            "السعر الاجمالي : ${ReservationCubit.get(context).showdelivery[index].order?.price}",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(height: 2,),
                          Text(
                            " ${ReservationCubit.get(context).showdelivery[index].order?.orderExternal?.userAddress?.user?.name} :اسم الزبون ",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(height: 2,),

                          Text(
                            "رقم الزبون  : ${ReservationCubit.get(context).showdelivery[index].order?.orderExternal?.userAddress?.user?.phone}",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          // IconButton(onPressed: () {
                          //   showDialog(
                          //       context: context,
                          //       builder: (context) => AlertDialog(
                          //         // title: Text('تأكيد الحذف'),
                          //         content: Text( 'سيتم حذف الطلب\n'),
                          //         actions: [
                          //           defaultButtom(
                          //             text: 'تاكيد توصيل الطلب  ',
                          //             fun: () {
                          //               int? c;
                          //               c = ReservationCubit
                          //                   .get(context)
                          //                   .showdelivery[index].orderId;
                          //               ReservationCubit.get(context).postStatusOrder(id: c);
                          //               if(ReservationCubit.get(context).statusOrderModel?.state==200)
                          //               {showToast(context, "تم توصيل الطلب بنجاح", Colors.green);}
                          //               navigateTo(context,HomeDelivery());
                          //
                          //             },
                          //           )
                          //         ],
                          //       ));
                          //
                          // },
                          //     icon: Icon(Icons.delete_forever_outlined,color: Colors.red,)),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        SizedBox(height: 3,),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            CircleAvatar(
                              backgroundColor: MyYello,
                              radius: 25,
                            ),
                            CircleAvatar(
                              backgroundColor: MyDarkBlack,
                              radius: 20,
                            ),
                            Text(
                              "${ReservationCubit.get(context).showdelivery[index].order?.orderExternal?.orderId}",
                              // (index + 1).toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                        IconButton(onPressed: () {
                          showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                // title: Text('تأكيد الحذف'),
                                content: Text( 'سيتم حذف الطلب\n'),
                                actions: [
                                  defaultButtom(
                                    text: 'تاكيد توصيل الطلب  ',
                                    fun: () {
                                      int? c;
                                      c = ReservationCubit
                                          .get(context)
                                          .showdelivery[index].orderId;
                                      print("ccccccccccccccccccccccccc$c");
                                      ReservationCubit.get(context).postStatusOrder(id: c);
                                      if(ReservationCubit.get(context).statusOrderModel?.state==200)
                                      {showToast(context, "تم توصيل الطلب بنجاح", Colors.green);}
                                   ReservationCubit.get(context).postShowDelivery();

                                    },
                                  )
                                ],
                              ));

                        },
                            icon: Icon(Icons.delete_forever_outlined,color: Colors.red,)),
                      ],
                    ),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
