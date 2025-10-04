import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:untitled5/Bloc/cubit/CategoryCubit.dart';
import 'package:untitled5/Bloc/cubit/ReservationCubit.dart';
import 'package:untitled5/Bloc/states/CategoryStates.dart';
import 'package:untitled5/Screens/RatingScreen.dart';
import 'package:untitled5/Screens/homeScreen.dart';
import 'package:untitled5/Screens/CommentRow.dart';
import 'package:untitled5/SharedThing/shared.dart';

import '../Model/detailsProductModel.dart';
import '../SharedThing/cachHelper.dart';
import 'Cart.dart';

class detailsFood extends StatefulWidget {
  @override
  State<detailsFood> createState() => _detailsFoodState();
}

class _detailsFoodState extends State<detailsFood> {
  int totalPrice = 0;
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CategoryCubit, CategoryStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Color(0xffF0EFF5).withOpacity(0.1),
            body: Padding(
              padding: const EdgeInsets.all(12.0),
              child: ConditionalBuilder(
                condition: CategoryCubit.get(context)
                            .detailsProductModel
                            ?.data !=
                        null &&
                    CategoryCubit.get(context).showAllCommentsModel?.massage ==
                        "show succ",
                builder: (context) {
                  return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [

                        Row(
                          children: [
                            IconButton(
                                onPressed: () {
                                  CategoryCubit.get(context)
                                      .postShowProducts(id: 1);
                                  navigateTo(context, HomeScreen());
                                },
                                icon: Icon(
                                  Icons.arrow_back,
                                  color: Colors.white,
                                  size: 30,
                                )),
                            Spacer(),
                            IconButton(
                                onPressed: () {
                                  if (CacheHelper.get(key: "tokenUser") ==
                                      null) {
                                    popUpForLogin(context);
                                  } else {
                                    navigateTo(
                                        context,
                                        CartScreen(
                                            cartItems:
                                                CategoryCubit.get(context)
                                                    .cartItems,
                                            cartOfferItems:
                                                CategoryCubit.get(context)
                                                    .cartOfferItems));
                                  }
                                },
                                icon: Icon(
                                  Icons.shopping_cart,
                                  color: Colors.white,
                                  size: 30,
                                )),
                            Shimmer.fromColors(
                                baseColor: MyWhite,
                                highlightColor: MyYello,
                                child: IconButton(
                                    onPressed: () {
                                      if (CacheHelper.get(key: "tokenUser") ==
                                          null) {
                                        popUpForLogin(context);
                                      } else {
                                        navigateTo(context, Rating());
                                      }
                                    },
                                    icon: Icon(Icons.star_rate, size: 30))),
                          ],
                        ),
                        SizedBox(
                          height: 40,
                        ),
                        ClipOval(
                          child: Image.network(
                            "$IpPhoto${CategoryCubit.get(context).detailsProductModel!.data!.productPath}",
                            width: 200,
                            height: 200,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Text(
                          "${CategoryCubit.get(context).detailsProductModel!.data!.productName}",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 25,
                              fontFamily: "LibreBaskerville"),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            "${CategoryCubit.get(context).detailsProductModel!.data!.productInformation}",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 15,
                            ),
                            textDirection: TextDirection.rtl,
                          ),
                        ),
                        //CommentTest(),
                        SizedBox(
                          height: 50,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Container(
                                padding: EdgeInsets.all(8.0),
                                width: 90,
                                height: 70,
                                decoration: BoxDecoration(
                                  color: MyWhite,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      "السعر",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    Text(
                                      "${CategoryCubit.get(context).detailsProductModel?.data?.price}", // Replace with your initial price value
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Spacer(),
                              CommentTest(),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 50,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "السعر الكلي : ",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                    fontFamily: "LibreBaskerville"),
                              ),
                              Text(
                                " $totalPrice  sp",
                                style: TextStyle(
                                    color: Color(0xFFFFC107),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                    fontFamily: "LibreBaskerville"),
                              ),
                              Spacer(),
                              Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(5)),
                                child: Center(
                                  child: IconButton(
                                    alignment: Alignment.center,
                                    icon: Icon(
                                      Icons.remove,
                                      color: Color(0xFFFFC107),
                                      size: 20,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        if (counter > 0) {
                                          totalPrice -=
                                              CategoryCubit.get(context)
                                                      .detailsProductModel
                                                      ?.data!
                                                      .price! ??
                                                  0;

                                          counter--;
                                        }
                                      });
                                    },
                                  ),
                                ),
                              ),
                              Text(
                                "  $counter  ",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Color(0xFFFFC107),
                                ),
                              ),
                              Container(
                                //alignment: Alignment.center,
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(5)),
                                child: Center(
                                  child: ConditionalBuilder(
                                    condition: CategoryCubit.get(context)
                                            .detailsProductModel
                                            ?.data!
                                            .price !=
                                        null,
                                    builder: (context) {
                                      return IconButton(
                                          alignment: Alignment.center,
                                          icon: Icon(
                                            Icons.add,
                                            color: Color(0xFFFFC107),
                                            size: 20,
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              totalPrice +=
                                                  CategoryCubit.get(context)
                                                          .detailsProductModel
                                                          ?.data!
                                                          .price! ??
                                                      0;
                                              counter++;
                                            });
                                          });
                                    },
                                    fallback: null,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 50,
                        ),
                        defaultButtom(
                            text: 'اضافة الى السلة',
                            fun: () {
                              if (CacheHelper.get(key: "tokenUser") == null) {
                                popUpForLogin(context);}
                              // } else
                              //   if(
                              // ReservationCubit.get(context).checkSetingModel?.status==400
                              // ){
                              //     showToast(context,"المطعم مغلق حاليا",Colors.grey);
                              //   }
                                else {
                                  print('1');
                                  if( CategoryCubit.get(context).checkSetingModel?.status!=400){
                                    print('2');
                                if (counter > 0) {
                                  for (int i = 0; i < counter; i++) {
                                    DetailsProductModel product =
                                        DetailsProductModel(
                                      data: Data(
                                        productName:
                                            CategoryCubit.get(context)
                                                .detailsProductModel!
                                                .data!
                                                .productName,
                                        price: CategoryCubit.get(context)
                                            .detailsProductModel!
                                            .data!
                                            .price,
                                        productPath:
                                            "${CategoryCubit.get(context).detailsProductModel!.data!.productPath}",
                                      ),
                                    );
                                    CategoryCubit.get(context)
                                        .addToCart(product);
                                  }
                                  navigateTo(
                                      context,
                                      CartScreen(
                                          cartItems:
                                              CategoryCubit.get(context)
                                                  .cartItems,
                                          cartOfferItems:
                                              CategoryCubit.get(context)
                                                  .cartOfferItems));
                                }}
                                  else{
                                    showToast(context,"المطعم مغلق حاليا",Colors.red);
                                  }
                              }
                            }),
                      ]);
                },
                fallback: (context) {
                  return MyLoading();
                },
              ),
            ),
          );
        });
  }
}
