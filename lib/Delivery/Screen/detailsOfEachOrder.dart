import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher_string.dart';
import '../../Bloc/cubit/ReservationCubit.dart';
import '../../Bloc/states/ReservationState.dart';
import '../../SharedThing/shared.dart';

import '../Model/showInvoiceOrderNumberModel.dart';
import 'OrdersToDelivery.dart';

class DetailsOfEachOrdersToDelivery extends StatelessWidget {
  const DetailsOfEachOrdersToDelivery({super.key});

  @override

  Widget build(BuildContext context) {
    String buildAddressText(Address? address) {
      if (address == null) return '';

      List<String> parts = [];

      if (address.s5 != null && address.s5!.isNotEmpty) parts.add(address.s5!);
      if (address.s4 != null && address.s4!.isNotEmpty) parts.add(address.s4!);
      if (address.s3 != null && address.s3!.isNotEmpty) parts.add(address.s3!);
      if (address.s2 != null && address.s2!.isNotEmpty) parts.add(address.s2!);
      if (address.s1 != null && address.s1!.isNotEmpty) parts.add(address.s1!);

      return parts.join(', ');
    }


    Future<void> openGoogleMaps(String address) async {
      String googleURL = 'https://www.google.com/maps/search/?api=1&query=$address';
      //String googleURL = 'https://www.google.com/maps/place/دمشق الصالحية الجسر الابيض';
      if (await canLaunchUrlString(googleURL)) {
        await launchUrlString(googleURL);
      } else {
        throw 'Could not launch $googleURL';
      }
    }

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
                     ReservationCubit.get(context).postShowDelivery();
                        navigateTo(context, OrdersToDelivery());
                      },
                      icon: Icon(Icons.arrow_back, color: MyWhite, size: 30),
                    ),
                    Spacer(),
                    Shimmer.fromColors(
                      baseColor: Colors.white,
                      highlightColor: Color(0xFFFFC107),
                      child: Text(
                        "  ${ReservationCubit.get(context).showInvoiceOrderNumberModel?.order!.orderDetalis![0].orderId}",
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
                  condition: ReservationCubit.get(context).showInvoiceOrderNumberModel?.order!=null,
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
                              itemCount: ReservationCubit.get(context).showInvoiceOrderNumberModel!.order!.orderDetalis!.length,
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
                          SizedBox(height: 10,),
                          Expanded(
                            child: ListView.separated(
                              itemBuilder: (context, index) => itemOffer(context, index),
                              separatorBuilder: (context, index) {
                                return SizedBox(height: 15);
                              },
                              itemCount:ReservationCubit.get(context).showInvoiceOrderNumberModel!.order!.offers!.length,
                            ),
                          ),
                          SizedBox(height: 10),
                          Container(
                            height: 65,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                IconButton(onPressed: (){
                                  //////////////////////تجريب
                                  print(",دمشق, ${buildAddressText(ReservationCubit.get(context).showInvoiceOrderNumberModel!.nameAddress!.address)} ");
                                  openGoogleMaps("  ,دمشق,${buildAddressText(ReservationCubit.get(context).showInvoiceOrderNumberModel!.nameAddress!.address)}");},
                                    icon:Icon(Icons.location_on,color: Colors.red,size: 30,)),
                                Expanded(
                                  child: Text(
                                    buildAddressText(ReservationCubit.get(context).showInvoiceOrderNumberModel!.nameAddress!.address),
                                    maxLines: 2,
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      color: Colors.white,
                                      overflow: TextOverflow.ellipsis,
                                      fontSize: 20,
                                    ),
                                  ),
                                ),


                                // Text(
                                //   "مكان التوصيل: ",
                                //   textDirection: TextDirection.rtl,
                                //   style: TextStyle(
                                //     color: MyWhite,
                                //     fontSize: 20,
                                //     fontWeight: FontWeight.bold,
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                          Mydivider(color: Colors.grey),
                          Container(
                            height: 60,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  " ${ReservationCubit.get(context).showInvoiceOrderNumberModel?.order?.price} ",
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
                        "${ReservationCubit.get(context).showInvoiceOrderNumberModel!.order!.orderDetalis?[index].productType!.name}",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        "${ReservationCubit.get(context).showInvoiceOrderNumberModel!.order!.orderDetalis?[index].pricePreOne}",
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
                    "x${ReservationCubit.get(context).showInvoiceOrderNumberModel!.order!.orderDetalis?[index].amount}",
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
  // Widget itemoffer(BuildContext context, int index) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 10),
  //     child: Stack(
  //       alignment: Alignment.center,
  //       children: [
  //         Container(
  //           width: 335,
  //           height: 105,
  //           decoration: BoxDecoration(
  //             borderRadius: BorderRadius.circular(20),
  //             color: Color(0xFFFFC107),
  //           ),
  //         ),
  //         Container(
  //           width: 330,
  //           height: 100,
  //           decoration: BoxDecoration(
  //             borderRadius: BorderRadius.circular(20),
  //             color: MyWhite,
  //           ),
  //           child: Padding(
  //             padding: const EdgeInsets.all(2.0),
  //             child: Row(
  //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //               children: [
  //                 CircleAvatar(
  //                   backgroundImage: AssetImage('assets/images/img.png'),
  //                   radius: 40,
  //                 ),
  //                 Column(
  //                   mainAxisAlignment: MainAxisAlignment.center,
  //                   children: [
  //                     Text(
  //                       "${ReservationCubit.get(context).showInvoiceOrderNumberModel!.order!.offers?[index].name}",
  //                       style: TextStyle(
  //                         color: Colors.black,
  //                         fontWeight: FontWeight.bold,
  //                         fontSize: 22,
  //                       ),
  //                     ),
  //                     Text(
  //                       "${ReservationCubit.get(context).showInvoiceOrderNumberModel!.order!.offers?[index].totalPrice}",
  //                       textDirection: TextDirection.rtl,
  //                       style: TextStyle(
  //                         color: Colors.grey,
  //                         fontWeight: FontWeight.bold,
  //                         fontSize: 15,
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
  Widget itemOffer(context, index){
    return InkWell(
      onTap: (){
        // navigateTo(context, ShowDetailsOfOffer());
      },
      child: Padding(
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
                          "${ReservationCubit.get(context).showInvoiceOrderNumberModel!.order!.offers?[index].name} ",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 25,
                          ),
                        ),
                        Text(
                          "${ReservationCubit.get(context).showInvoiceOrderNumberModel!.order!.offers?[index].totalPrice}",
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),

                    Text("x${ReservationCubit.get(context).showInvoiceOrderNumberModel!.order!.offers?[index].pivot!.amount}",
                      style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),),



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
      ),
    );
  }
}
