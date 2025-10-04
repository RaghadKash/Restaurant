import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_fatoorah/my_fatoorah.dart';
import 'package:shimmer/shimmer.dart';
import 'package:untitled5/Model/RestaurantPaymentAvailabilityModel.dart';
import 'package:untitled5/SharedThing/shared.dart';

import '../Bloc/cubit/CategoryCubit.dart';
import '../Bloc/states/CategoryStates.dart';
import 'homeScreen.dart';

class MyFatoorahScreen extends StatelessWidget {
  const MyFatoorahScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    //  appBar: AppBar(),
      body: BlocConsumer<CategoryCubit, CategoryStates>(
        listener: (context, state) {

        },
        builder: (context, state) => Container(
          width: double.infinity,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.grey, Colors.black],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Image.asset(
                  'assets/images/payment.png',
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),SizedBox(height: 30,),
              Text(
                'اختر طريقة الدفع :',
                textDirection: TextDirection.rtl,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,color: Colors.white),
              ),
              SizedBox(height: 40),
              Row(
                children: [
                  InkWell(
                    onTap: (){
                      CategoryCubit.get(context)
                          .postShowProducts(id: 1);
                      navigateTo(context, HomeScreen());
                    },
                    child: Container(

                      width: 150,
                      height: 70,
                      decoration: BoxDecoration(
                          color: MyYello,
                          borderRadius: BorderRadius.circular(5),

                      ),
                     alignment: Alignment.center,

                     child:  Shimmer.fromColors(   baseColor: Colors.black,
                          highlightColor: Color(0xFFFFC107),
                          child: Text('الدفع كاش', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,color: Colors.white),)),
                    ),
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () async {

                        print("CategoryCubit.get(context).amountOfPayment${CategoryCubit.get(context).amountOfPayment}");
                       if(CategoryCubit.get(context).restaurantPaymentAvailabilityModel?.status==1){
                        var response = await MyFatoorah.startPayment(
                          context: context,
                          request: MyfatoorahRequest.test(
                            currencyIso: Country.SaudiArabia,
                            successUrl: 'https://pic.onlinewebfonts.com/thumbnails/icons_406926.svg',
                            errorUrl: 'https://mystickermania.com/cdn/stickers/into-the-web/error-black-background-512x512.png',
                            invoiceAmount: CategoryCubit.get(context).amountOfPayment,
                           // invoiceAmount: 100,
                            language: ApiLanguage.English,
                            token:
                            'rLtt6JWvbUHDDhsZnfpAhpYk4dxYDQkbcPTyGaKp2TYqQgG7FGZ5Th_WD53Oq8Ebz6A53njUoo1w3pjU1D4vs_ZMqFiz_j0urb_BH9Oq9VZoKFoJEDAbRZepGcQanImyYrry7Kt6MnMdgfG5jn4HngWoRdKduNNyP4kzcp3mRv7x00ahkm9LAK7ZRieg7k1PDAnBIOG3EyVSJ5kK4WLMvYr7sCwHbHcu4A5WwelxYK0GMJy37bNAarSJDFQsJ2ZvJjvMDmfWwDVFEVe_5tOomfVNt6bOg9mexbGjMrnHBnKnZR1vQbBtQieDlQepzTZMuQrSuKn-t5XZM7V6fCW7oP-uXGX-sMOajeX65JOf6XVpk29DP6ro8WTAflCDANC193yof8-f5_EYY-3hXhJj7RBXmizDpneEQDSaSz5sFk0sV5qPcARJ9zGG73vuGFyenjPPmtDtXtpx35A-BVcOSBYVIWe9kndG3nclfefjKEuZ3m4jL9Gg1h2JBvmXSMYiZtp9MR5I6pvbvylU_PP5xJFSjVTIz7IQSjcVGO41npnwIxRXNRxFOdIUHn0tjQ-7LwvEcTXyPsHXcMD8WtgBh-wxR8aKX7WPSsT1O8d8reb2aR7K3rkV3K82K_0OgawImEpwSvp9MNKynEAJQS6ZHe_J_l77652xwPNxMRTMASk1ZsJL',
                          ),
                        );
                        log(response.paymentId.toString());
                        if(response.isError)
                          {
                            showToast(context, "حدث خطأ في عملية الدفع الرجاء المحاولة مرة اخرى", Colors.red);

                          }
                        else if(response.isSuccess){
showToast(context, "تم الدفع بنجاح", Colors.green);
print('xxxxxxxxxxxxxxxxxxxxxxxxxxx${CategoryCubit.get(context).externalOrderModel?.id}');
                              CategoryCubit.get(context).payment(orderId:CategoryCubit.get(context).externalOrderModel?.id??1 );
                              CategoryCubit.get(context)
                                  .postShowProducts(id: 1);
                              navigateTo(context, HomeScreen());
                        }}
                       else
                         {
                           showToast(context, "هذه الخدمة غير متاحة الان", Colors.red);
                         }

                    },
                    child: Container(
                      width: 150,
                      height: 70,
                      decoration: BoxDecoration(
                        color: MyYello,
                        borderRadius: BorderRadius.circular(5),

                      ),
                      alignment: Alignment.center,
                      child:  Shimmer.fromColors(   baseColor: Colors.black,
                          highlightColor: Color(0xFFFFC107),
                          child: Text('الدفع الالكتروني', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.white),)),
                    ),
                  ),

                ],
              ),


            ],
          ),
        ),
      ),
    );
  }
}
