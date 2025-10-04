import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:untitled5/Screens/ShowDetailsOfOffer.dart';

import '../Bloc/cubit/CategoryCubit.dart';
import '../Bloc/states/CategoryStates.dart';
import '../SharedThing/shared.dart';
import 'homeScreen.dart';

class ShowAvailableOfferScreen extends StatelessWidget {
  const ShowAvailableOfferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future<void> _refreshData() async {

      CategoryCubit.get(context).postShowAvailableOffer();

    }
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
                                onPressed: () { CategoryCubit.get(context).postShowProducts(id: 1);
                                navigateTo(context,HomeScreen());},
                                icon: Icon(Icons.arrow_back,
                                    color: MyWhite, size: 30),
                              ),
                              Spacer(),
                              Shimmer.fromColors(
                                baseColor: Colors.white,
                                highlightColor: Color(0xFFFFC107),
                                child: IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.local_offer_rounded,
                                      color: MyWhite, size: 30),
                                ),
                              ),
                              Text(
                                "العروض المتاحة",
                                style: TextStyle(

                                  color: MyWhite,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          ConditionalBuilder(
                            condition: CategoryCubit.get(context).showAvailableOfferModel?.massage!=null,
                            builder: (context){
                              return  Expanded(
                              child: RefreshIndicator(
                                onRefresh: _refreshData,
                                child: ListView.separated(
                                    itemBuilder: (context, index) =>
                                        itemOffer(context, index),
                                    separatorBuilder: (context, index) {
                                      return SizedBox(height: 15);
                                    },
                                    itemCount: CategoryCubit.get(context).showAvailableOfferModel!.massage!.length),
                              ),
                            );},
                            fallback: (context) {
                              return MyLoading();
                            },


                          )
                        ])))));
  }
  Widget itemOffer(context, index){
    return InkWell(
      onTap: (){
         CategoryCubit.get(context).postShowOfferDetails(id: CategoryCubit.get(context).showAvailableOfferModel!.massage![index].id??0);
        navigateTo(context, ShowDetailsOfOffer());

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
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            Shimmer.fromColors(
                              baseColor: Colors.black,
                              highlightColor: Color(0xFFFFC107),
                              child: Text(
                                "${CategoryCubit.get(context).showAvailableOfferModel!.massage![index].name}        '",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 25,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [


                            Text(
                              "${CategoryCubit.get(context).showAvailableOfferModel!.massage![index].totalPrice} ",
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [


                            Text(
                              "11/7 6:30 AM",
                              style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),),
                            Text(
                              ":ينتهي العرض ",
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
