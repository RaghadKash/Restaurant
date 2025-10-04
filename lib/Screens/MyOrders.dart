import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:untitled5/Screens/MyOrderDetails.dart';

import '../Bloc/cubit/CategoryCubit.dart';
import '../Bloc/states/CategoryStates.dart';
import '../SharedThing/shared.dart';
import 'homeScreen.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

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
                                  CategoryCubit.get(context).postShowProducts(id: 1);
                                  navigateTo(context,HomeScreen());
                                },
                                icon: Icon(Icons.arrow_back,
                                    color: MyWhite, size: 30),
                              ),
                              Spacer(),
                              Shimmer.fromColors(
                                baseColor: Colors.white,
                                highlightColor: Color(0xFFFFC107),
                                child: IconButton(
                                  onPressed: () {},
                                  icon: Icon(Icons.fastfood_rounded,
                                      color: MyWhite, size: 30),
                                ),
                              ),
                              Text(
                                "طلباتي",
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
                            condition: CategoryCubit.get(context).myOrdersModel?.massage!=null,
                            builder: (context){return  Expanded(
                              child: ListView.separated(
                                  itemBuilder: (context, index) =>
                                      item(index, context),
                                  separatorBuilder: (context, index) {
                                    return SizedBox(height: 15);
                                  },
                                  itemCount: CategoryCubit.get(context).myOrdersModel!.massage!.length),
                            );},
                            fallback: (context) {
                              return MyLoading();
                            },


                          )
                        ])))));

  }
  Widget item(index,context){
    return InkWell(
      onTap: (){
        CategoryCubit.get(context).postShowDetailsOfMyOrder(id: CategoryCubit.get(context).myOrdersModel?.massage?[index].id??1);
        navigateTo(context, MyorderDetails());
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
                borderRadius: BorderRadius.circular(20),color:MyYello,),),

            Container(
              width: 330,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),color:MyWhite,),
              child: Padding(
                padding: const EdgeInsets.all(2.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [



                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text("السعر الاجمالي : ${CategoryCubit.get(context).myOrdersModel?.massage?[index].price}",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 15),),
                        Text("حالة الطلبية : ${CategoryCubit.get(context).myOrdersModel?.massage?[index].statusInvoice}",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 15),),
                      ],
                    )

                    ,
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
                        Text("${CategoryCubit.get(context).myOrdersModel?.massage?[index].id}",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20),)
                      ],
                    )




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
