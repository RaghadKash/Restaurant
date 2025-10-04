
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

import '../../Bloc/cubit/CategoryCubit.dart';
import '../../Bloc/cubit/ReservationCubit.dart';
import '../../Bloc/states/ReservationState.dart';
import '../../SharedThing/shared.dart';
import 'HomeWaiter.dart';



class ShowAllReservation extends StatelessWidget {
  const ShowAllReservation({super.key});

  @override
  Widget build(BuildContext context) {
    Future<void> _refreshData() async {
ReservationCubit.get(context).postDataToken();

      // ReservationCubit.get(context).postShowWaiter();

    }
    return BlocConsumer<ReservationCubit, ReservationState>(
        listener: (context, state) {},
        builder: (context, state) => RefreshIndicator(
          onRefresh: _refreshData,
          child: Scaffold(
              backgroundColor: Color(0xFF212121),
              body: SafeArea(
                  child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Row(
                            //   mainAxisAlignment: MainAxisAlignment.start,
                            //   children: [
                            //     IconButton(
                            //       onPressed: () {
                            //         Navigator.of(context).pop();
                            //         navigateTo(context,HomeWaiter());
                            //       },
                            //       icon: Icon(Icons.arrow_back,
                            //           color: MyWhite, size: 30),
                            //     ),
                            //     Spacer(),
                            //     Shimmer.fromColors(
                            //       baseColor: Colors.white,
                            //       highlightColor: Color(0xFFFFC107),
                            //       child: IconButton(
                            //         onPressed: () {},
                            //         icon: Icon(Icons.table_bar,
                            //             color: MyWhite, size: 30),
                            //       ),
                            //     ),
                            //     Text(
                            //       "جميع الحجوزات ",
                            //       style: TextStyle(
                            //
                            //         color: MyWhite,
                            //         fontSize: 32,
                            //         fontWeight: FontWeight.bold,
                            //       ),
                            //     ),
                            //   ],
                            // ),
                            // SizedBox(
                            //   height: 30,
                            // ),
                            ConditionalBuilder(
                              condition:
                              ReservationCubit.get(context).showAllReservationModel?.massage!.isNotEmpty??true,
                              builder: (context){return  Expanded(
                                child: ListView.separated(
                                    itemBuilder: (context, index) =>
                                        item(index, context),
                                    separatorBuilder: (context, index) {
                                      return SizedBox(height: 15);
                                    },
                                    itemCount:ReservationCubit.get(context).showAllReservationModel!.massage!.length),

                              );},
                              fallback: (context) {
                                return Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Center(child: Text("لا يوجد حجوزات",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color:Colors.white),)),
                                  ],
                                );
                              },


                            ),
                            // Mydivider(color: Colors.grey),
                            // InkWell(
                            //   onTap:(){navigateTo(context, recervationScreen());},
                            //   child: Row(
                            //     mainAxisAlignment: MainAxisAlignment.end,
                            //     children: [
                            //       Icon(Icons.add,color: MyWhite,),
                            //       Text("اضافة حجز جديد ",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),)
                            //     ],),
                            // )
                          ])))),
        ));

  }
  Widget item(index,context){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 335,
            height: 125,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),color:MyYello,),),
          Container(
            width: 330,
            height: 120,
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
                      Text("التاريخ : ${ReservationCubit.get(context).showAllReservationModel?.massage?[index].date}",
                        style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 15),
                      ),
                      Text("عدد الكراسي : ${ReservationCubit.get(context).showAllReservationModel?.massage?[index].persons}"
                        ,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 15),
                      ),
                      Text("الساعة : ${ReservationCubit.get(context).showAllReservationModel?.massage?[index].time?.time}"
                        ,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 15),
                      ),
                      Text(" ${ReservationCubit.get(context).showAllReservationModel?.massage?[index].user?.name} : الحجز باسم "
                        ,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 15),
                      ),
                    ],
                  )

                  ,
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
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
                          Text("${ReservationCubit.get(context).showAllReservationModel?.massage?[index].type?[0].reservationId}"
                            ,style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20),)
                        ],
                      ),
                      SizedBox(height: 10,),
                      IconButton(onPressed: () {
                        // CategoryCubit.get(context).showUserReservationModel?.massage?[index].type?[0].reservationId;
                        showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              // title: Text('تأكيد الحذف'),
                              content: Text( 'سيتم حذف الحجز\n'),
                              actions: [
                                defaultButtom(
                                  text: 'تاكيد الحذف ',
                                  fun: () {
                                    int? c;
                                    c = ReservationCubit.get(context).showAllReservationModel?.massage?[index].type?[0].reservationId;
                                    ReservationCubit.get(context).postDeleteReservation(id: c);
                                    if(ReservationCubit.get(context).showAllReservationModel?.state==200)
                                    {showToast(context, "تم حذف الحجز بنجاح", Colors.green);
                                   // ReservationCubit.get(context).postShowWaiter();
                                   // navigateTo(context, ShowAllReservation());
                                    }



                                  },
                                )
                              ],
                            ));

                      },
                          icon: Icon(Icons.delete,color: Colors.red,)),
                    ],
                  )




                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}