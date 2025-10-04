import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:untitled5/Bloc/cubit/ReservationCubit.dart';
import 'package:untitled5/Bloc/states/ReservationState.dart';
import 'package:untitled5/Waiter/Screens/HomeWaiter.dart';
import '../../../SharedThing/shared.dart';

class Detailsofwiterorder extends StatelessWidget {
  const Detailsofwiterorder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReservationCubit, ReservationState>(
      listener: (context, state) {},
      builder: (context, state) => Scaffold(
        backgroundColor: Color(0xFF212121),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () {
                        // CategoryCubit.get(context).postShowMyOrders();
                         navigateTo(context, HomeWaiter());
                      },
                      icon: Icon(Icons.arrow_back, color: MyWhite, size: 30),
                    ),
                    Spacer(),
                    Shimmer.fromColors(
                      baseColor: Colors.white,
                      highlightColor: Color(0xFFFFC107),
                      child: Text(
                        " ${ReservationCubit.get(context).showInvoiceOrderTableModel?.data?.orderDetalis?[0].orderId}",
                        style: TextStyle(
                          color: MyWhite,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      " تفاصيل الطلبية رقم",
                      style: TextStyle(
                        color: MyWhite,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                ConditionalBuilder(
                  condition: ReservationCubit.get(context).showInvoiceOrderTableModel?.data!=null,
                  builder: (context) {
                    return Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(Icons.check_circle, color: MyYello),
                              Text(
                                "المنتجات المطلوبة",
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: MyWhite,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          Expanded(
                            child: ListView.separated(
                              itemBuilder: (context, index) => item(context, index),
                              separatorBuilder: (context, index) {
                                return SizedBox(height: 15);
                              },
                              itemCount:ReservationCubit.get(context).showInvoiceOrderTableModel!.data!.orderDetalis!.length,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(Icons.check_circle, color: MyYello),
                              Text(
                                "العروض المطلوبة",
                                textDirection: TextDirection.rtl,
                                style: TextStyle(
                                  color: MyWhite,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Expanded(
                            child: ListView.separated(
                              itemBuilder: (context, index) => itemoffer(context, index),
                              separatorBuilder: (context, index) {
                                return SizedBox(height: 15);
                              },
                              itemCount:ReservationCubit.get(context).showInvoiceOrderTableModel!.data!.offers!.length,
                            ),),
                          SizedBox(height: 10),
                          Mydivider(color: Colors.grey),
                          Container(
                            height: 60,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  "  ${ReservationCubit.get(context).showInvoiceOrderTableModel?.data?.price} ",
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                    color: MyYello,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "السعر الاجمالي للطلبية: ",
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                    color: MyWhite,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  fallback: (context) {
                    return MyLoading();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget item(BuildContext context, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 335,
            height: 105,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Color(0xFFFFC107),
            ),
          ),
          Container(
            width: 330,
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: MyWhite,
            ),
            child: Padding(
              padding: const EdgeInsets.all(2.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage('assets/images/img.png'),
                    radius: 40,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        " ${ReservationCubit.get(context).showInvoiceOrderTableModel?.data?.orderDetalis?[0].productType?.name}",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      Text(
                        " ${ReservationCubit.get(context).showInvoiceOrderTableModel?.data?.orderDetalis?[0].pricePreOne}",
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    " ${ReservationCubit.get(context).showInvoiceOrderTableModel?.data?.orderDetalis?[0].amount}x",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget itemoffer(BuildContext context, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 335,
            height: 105,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Color(0xFFFFC107),
            ),
          ),
          Container(
            width: 330,
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: MyWhite,
            ),
            child: Padding(
              padding: const EdgeInsets.all(2.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage('assets/images/offer.jpg'),
                    radius: 40,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "${ReservationCubit.get(context).showInvoiceOrderTableModel!.data!.offers?[index].name}",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      Text(
                        "${ReservationCubit.get(context).showInvoiceOrderTableModel!.data!.offers?[index].totalPrice}",
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    " ${ReservationCubit.get(context).showInvoiceOrderTableModel?.data?.orderDetalis?[0].amount}x",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),

                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 15,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2), // تقليل الحواف
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(10), // تقليل نصف القطر للزاوية
                  bottomLeft: Radius.circular(10),
                ),
                color: Colors.red,
              ),
              child: Text(
                "عرض",
                style: TextStyle(color: Colors.white, fontSize: 12), // تقليل حجم النص
              ),
            ),
          ),
        ],
      ),
    );
  }
}
