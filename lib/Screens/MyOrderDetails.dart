import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:untitled5/Screens/MyOrders.dart';

import '../Bloc/cubit/CategoryCubit.dart';
import '../Bloc/states/CategoryStates.dart';
import '../SharedThing/shared.dart';

class MyorderDetails extends StatelessWidget {
  const MyorderDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CategoryCubit, CategoryStates>(
      listener: (context, state) {},
      builder: (context, state) => Scaffold(
        backgroundColor: Color(0xFF212121),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () {
                        CategoryCubit.get(context).postShowMyOrders();
                        navigateTo(context, MyOrdersScreen());
                      },
                      icon: Icon(Icons.arrow_back, color: MyWhite, size: 30),
                    ),
                    Spacer(),
                    Shimmer.fromColors(
                      baseColor: Colors.white,
                      highlightColor: Color(0xFFFFC107),
                      child: Text(
                        " ${CategoryCubit.get(context).myOrderDetailsModel?.massage?.order?.id}",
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
                SizedBox(height: 10),
                ConditionalBuilder(
                  condition: CategoryCubit.get(context).myOrderDetailsModel?.massage!=null,
                  builder: (context) {
                    return Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Icon(Icons.check_circle,color: MyYello,),
                                Text(
                                  "المنتجات التي تم طلبها",
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                    color: MyWhite,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                              ],
                            ),
                            SizedBox(height: 5),
                            Container(
                              height: 230,
                              child: ListView.separated(
                                itemBuilder: (context, index) => item(context, index),
                                separatorBuilder: (context, index) {
                                  return SizedBox(height: 15);
                                },
                                itemCount: CategoryCubit.get(context).myOrderDetailsModel!.massage!.order!.orderDetalis!.length,
                              ),
                            ),
                            SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Icon(Icons.local_offer,color: MyYello,),
                                Text(
                                  "العروض التي تم طلبها",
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
                            Container(
                              height: 230,
                              child:CategoryCubit.get(context).myOrderDetailsModel!.massage!.order!.offers!.isEmpty
                                  ? Center(
                                child: Text(
                                  'لم يتم طلب اي عرض ',
                                  style: TextStyle(
                                    color: MyWhite.withOpacity(0.4),
                                    // fontWeight: FontWeight.bold,
                                    fontSize: 30,
                                  ),
                                ),
                              )
                                  : ListView.separated(
                                itemBuilder: (context, index) {return itemOffer(context, index);},
                                separatorBuilder: (context, index) {
                                  return SizedBox(height: 15);
                                },
                                itemCount: CategoryCubit.get(context).myOrderDetailsModel!.massage!.order!.offers!.length,
                              ),
                            ),
                          //  SizedBox(height: 15),
                            Mydivider(color: Colors.grey),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    " ${CategoryCubit.get(context).myOrderDetailsModel!.massage!.order?.statusOrder} ",
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      color: MyYello,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),),
                                  Text(
                                    "حالة الطلبية: ",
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
                            Mydivider(color: Colors.grey),
                           // SizedBox(height: 10),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    " ${CategoryCubit.get(context).myOrderDetailsModel!.massage!.transportcost!.transport!.transport}",
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      color: MyYello,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),),
                                  Text(
                                    "وسيلة النقل المختارة: ",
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
                            Mydivider(color: Colors.grey),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    " ${CategoryCubit.get(context).myOrderDetailsModel!.massage!.order?.price}ل.س ",
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      color: MyYello,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),),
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

                           // SizedBox(height: 20,)
                          ],
                        ),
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

  Widget item(context, index) {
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
                    backgroundImage:NetworkImage('$IpPhoto${CategoryCubit.get(context).myOrderDetailsModel!.massage!.order?.orderDetalis![index].productType!.product!.productPath}'),
                    radius: 40,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "${CategoryCubit.get(context).myOrderDetailsModel!.massage!.order?.orderDetalis![index].productType?.name}",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 20,)
                      ,
                      Text(
                        "${CategoryCubit.get(context).myOrderDetailsModel!.massage!.order?.orderDetalis![index].pricePreOne} ل.س",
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
                    "X${CategoryCubit.get(context).myOrderDetailsModel!.massage!.order?.orderDetalis![index].amount}",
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
  Widget itemOffer(context, index){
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
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [

                          Text(
                            "${CategoryCubit.get(context).myOrderDetailsModel!.massage!.order?.offers?[index].name}",
                            style: TextStyle(
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          Text(
                            ":اسم العرض ",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [


                          Text(
                            "${CategoryCubit.get(context).myOrderDetailsModel!.massage!.order?.offers?[index].totalPrice} ",
                            style: TextStyle(
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),),
                            Text(
                              ":سعر العرض ",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                          ),
                        ],
                      ),
                    ],
                  ),
            Text(
              "X${CategoryCubit.get(context).myOrderDetailsModel!.massage!.order?.offers![index].pivot?.amount}",
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              )),

                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 15,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2), // تقليل الحواف
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10), // تقليل نصف القطر للزاوية
                  bottomRight: Radius.circular(10),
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
