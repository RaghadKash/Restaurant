
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:untitled5/Bloc/cubit/ReservationCubit.dart';
import 'package:untitled5/Bloc/states/ReservationState.dart';
import '../Bloc/cubit/CategoryCubit.dart';
import '../Bloc/states/CategoryStates.dart';
import '../Model/Reservation.dart';
import '../SharedThing/shared.dart';
import 'RecervationScreen.dart';
import 'homeScreen.dart';

class ShowUserReservation extends StatefulWidget {
   ShowUserReservation({super.key});

  @override
  State<ShowUserReservation> createState() => _ShowUserReservationState();
}

class _ShowUserReservationState extends State<ShowUserReservation> {
  final chairController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  DateTime selectedDate = DateTime.now();
  int? v;
  late Map<String, int> items = {
    'القسم الداخلي': 1,
    'القسم الخارجي': 2,
  };

  String? _selectedItem;

  int? _selectedItemValue;
  void selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2023, 1, 1), // بداية السنة 2023
      lastDate: DateTime(2025, 12, 31),
    );

    if (pickedDate != null && pickedDate != selectedDate) {
      setState(() {
        selectedDate = pickedDate;
        dateController.text = DateFormat('yyyy-MM-dd').format(selectedDate);
      });
    }
  }


  // تاريخ مختار افتراضي
  TextEditingController dateController = TextEditingController();


  Widget build(BuildContext context) {
    var cubit = CategoryCubit.get(context);

    return BlocConsumer<CategoryCubit, CategoryStates>(
        listener: (context, state) {
          if (state is SuccessDeleteReservationState){
            print("wwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwwww ,${state}");
            showToast(context, "تم حذف الحجز بنجاح", Colors.green);
          }
          if (state is SuccessRecervationState) {
            List<Reservation> reservations = state.reservations;
            if (cubit.res.isNotEmpty) {
              showToast(context, "تم الحجز بنجاح", Colors.green);
            }
            // if (!hasShownInitialMessage) {
            //   showToast(context, "ادخل الساعة", Colors.blue);
            //   hasShownInitialMessage = true;
            // }


            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text('الاوقات المتاحة'),
                content: Container(
                  width: double.maxFinite,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: reservations.length,
                          itemBuilder: (context, index) {
                            Reservation reservation = reservations[index];
                            return GestureDetector(
                              onTap: () {
                                print('تم تأكيد الحجز للساعة: ${reservation.time}');
                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: Text('تأكيد الحجز'),
                                    content: Text( 'تم اختيار الحجز\n'
                                        ' في التاريخ  ${ DateFormat('yyyy-MM-dd').format(selectedDate)}''\n'
                                        ' الساعة ${reservation.time}\n'
                                        ' و عدد الكراسي ${chairController.text}'
                                    ),
                                    actions: [
                                      defaultButtom(
                                          text: 'تاكيد الحجز ',
                                          fun: () {
                                            // int? c;
                                            // c = CategoryCubit
                                            //     .get(context)
                                            //     .showUserReservationModel
                                            //     ?.massage?[index].type?[0].reservationId;
print("yyyyyyyyyyyyyyyyy${reservation.time}");
print("fffffffffffffffffffffffff${v}");
                                            //ReservationCubit.get(context).postDeleteReservation(id: c);
                                            if(ReservationCubit.get(context).showAllReservationModel?.state==200)
                                              {showToast(context, "تم تعديل الحجز بنجاح", Colors.green);}
                                            //
                                            // ReservationCubit.get(context).postDataToken();
                                            // navigateTo(context,ShowUserReservation());
                                            // ReservationCubit.get(context).postEditUserReservation(
                                            //     chairController :chairController.text,
                                            //     date:selectedDate,
                                            //     selectedItemValue:_selectedItemValue??0,
                                            //     timeId:reservation.time,
                                            //   id: v,
                                            // );
                                          }
                                      )
                                    ],
                                  ),
                                );
                              },
                              child: ListTile(
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('الساعة : ${reservation.time}'),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
            //}
            // }
          }
          //else if (state is ErrorRecervationState) {
          //   showToast(context, "${CategoryCubit.get(context).tableModel?.massage}", Colors.red);
          // }
          if(state is SuccessEditUserReservationState){
            showDialog(
                context: context,
                builder: (context) => AlertDialog(
                    title: Text('تم الحجز بنجاح'),));
          }
          if (state is SuccessTimeRecervationState) {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text('تم الحجز بنجاح'),
                //cubit.tableModel?.massage?.data?.id
                content: Text('تم حجز الطاولة بنجاح. رقم الحجز: ${state.tableModel.massage?.data?.reservationId}'),

                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      navigateTo(context, HomeScreen());
                    },
                    child: Text('موافق'),
                  ),
                ],
              ),

            );
          }
          if (state is ErrorTimeRecervationState) {
            showToast(context, "لا يوجد حجز في هذا الوقت ", Colors.red);
          }

        },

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
                                  Navigator.of(context).pop();
                                  navigateTo(context, HomeScreen());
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
                                  icon: Icon(Icons.table_bar,
                                      color: MyWhite, size: 30),
                                ),
                              ),
                              Text(
                                "حجوزاتي",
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
                            condition:
                            CategoryCubit.get(context).showUserReservationModel?.massage!=null,
                            builder: (context){return  Expanded(
                              child: ListView.separated(
                                  itemBuilder: (context, index) {

                                    return
                                      item(index, context);},
                                  separatorBuilder: (context, index) {
                                    return SizedBox(height: 15);
                                  },
                                  itemCount:CategoryCubit.get(context).showUserReservationModel!.massage!.length),

                            );},
                            fallback: (context) {
                              return MyLoadingTable();
                            },


                          ),
                          Mydivider(color: Colors.grey),
                          InkWell(
                            onTap:(){
                              if(CategoryCubit.get(context).restaurantReservationAvailabilityModel?.data==1){
                              navigateTo(context, recervationScreen());
                              }
                              else{
                                showToast(context, "لا يمكنك القيام بهذه العملية الان", Colors.red);
                              }
                              },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                              Icon(Icons.add,color: MyWhite,),
                              Text("اضافة حجز جديد ",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),)
                            ],),
                          )
                        ])))));

  }

                       Widget item(index,context){

    return InkWell(
      // onTap: (){
      //   id=CategoryCubit.get(context).showUserReservationModel!.massage?[index].type![0].reservationId!;
      //   print("xxxxxxxxxxxxx$id");
      // },
      child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Stack(
            alignment: Alignment.center,
            children: [
            Container(
            width: 335,
            height: 112,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),color:MyYello,),),
      Container(
      width: 330,
      height: 107,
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
          Text("التاريخ : ${CategoryCubit.get(context).showUserReservationModel?.massage?[index].date}",
            style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 15),
          ),
          Text("عدد الكراسي : ${CategoryCubit.get(context).showUserReservationModel?.massage?[index].persons}"
            ,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 15),
          ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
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
                                    c = CategoryCubit
                                        .get(context)
                                        .showUserReservationModel
                                        ?.massage?[index].type?[0].reservationId;
                                    ReservationCubit.get(context).postDeleteReservation(id: c);
                                    if(ReservationCubit.get(context).showAllReservationModel?.state==200)
                                      {showToast(context, "تم حذف الحجز بنجاح", Colors.green);}

                                    CategoryCubit.get(context).postDataToken();
                                    navigateTo(context,ShowUserReservation());

                                  },
                        )
                                ],
                              ));

                },
                    icon: Icon(Icons.delete,color: Colors.red,)),
                // SizedBox(
                //   width: 5,
                // ),
                // IconButton(onPressed: () {
                //   //int? r ;
                //   v =CategoryCubit.get(context).showUserReservationModel?.massage?[index].type?[0].reservationId;
                //   print("nnnnnnnnnnnnnnnnnnnnn$v");
                //   // CategoryCubit.get(context).showUserReservationModel?.massage?[index].type?[0].reservationId;
                //   showDialog(
                //       context: context,
                //       builder: (context) => AlertDialog(
                //         content: Text( 'تعديل الحجز\n'),
                //         actions: [
                //           Padding(
                //             padding: const EdgeInsets.symmetric(horizontal: 12.0),
                //             child: DropdownButtonHideUnderline(
                //               child: DropdownButton<String>(
                //                 hint: Text('اختر مكان الطاولة',style: TextStyle(color: Colors.black),),
                //                 value: _selectedItem,
                //                 onChanged: (String? newValue) {
                //                   setState(() {
                //                     _selectedItem = newValue;
                //                     _selectedItemValue = items[newValue]!;
                //                     print("raghhhhhhhhhhhhhad${_selectedItemValue}");
                //                   });
                //                 },
                //                 items: items.keys.map<DropdownMenuItem<String>>((String value) {
                //                   return DropdownMenuItem<String>(
                //                     value: value,
                //                     child: Text(value),
                //                   );
                //                 }).toList(),
                //                 // isExpanded: true, // ليأخذ العرض الكامل للـ Container
                //               ),
                //             ),
                //           ),
                //           Padding(
                //             padding: const EdgeInsets.only(left: 20.0, right: 20, top: 20),
                //             child: DecoratedBox(
                //               decoration: BoxDecoration(
                //                 color: MyWhite,
                //                 borderRadius: BorderRadius.circular(5.0), // يمكنك تعديل الحدود هنا إذا لزم الأمر
                //               ),// اللون الأبيض للـ Container فقط
                //               child: defaultTextFormField(
                //                 controller: chairController,
                //                 type: TextInputType.phone,
                //                 validate: (value) {
                //                   if (value!.isEmpty) {
                //                     return 'عدد الكراسي لا يجب ان يكون فارغ';
                //                   }
                //                   int? number=int.tryParse(value);
                //                   if(number!>8){
                //                     return 'لا يمكن الحجز لاكثر من 8 اشخاص ';
                //                   }
                //                   // يمكنك إضافة شروط أخرى هنا إذا لزم الأمر
                //                 },
                //                 label: 'عدد الكراسي ',
                //                 labelStyle: const TextStyle(
                //                   fontFamily: "LibreBaskerville",
                //                   fontWeight: FontWeight.bold,
                //                 ),
                //                 icon: Icons.chair,
                //               ),
                //             ),
                //           ),
                //           Padding(
                //             padding: const EdgeInsets.all(20.0),
                //             child: Column(
                //               mainAxisAlignment: MainAxisAlignment.center,
                //               children: <Widget>[
                //                 GestureDetector(
                //                   onTap: () {
                //                     selectDate(context);
                //                   },
                //                   child: AbsorbPointer(
                //                     child: DecoratedBox(
                //                       decoration: BoxDecoration(
                //                         color: MyWhite,
                //                         borderRadius: BorderRadius.circular(5.0), // يمكنك تعديل الحدود هنا إذا لزم الأمر
                //                       ),// اللون الأبيض للـ Container فقط
                //                       child:defaultTextFormField(
                //                         type: TextInputType.phone,
                //                         controller: dateController,
                //                         validate: (value) {
                //                           if (value!.isEmpty) {
                //                             return 'عدد الكراسي لا يجب ان يكون فارغ';
                //                           }
                //                           // يمكنك إضافة شروط أخرى هنا إذا لزم الأمر
                //                         },
                //                         label: 'ادخل التاريخ  ',
                //                         labelStyle: const TextStyle(
                //                           fontFamily: "LibreBaskerville",
                //                           fontWeight: FontWeight.bold,
                //                         ),
                //                         icon: Icons.date_range,
                //                       ),
                //                       // decoration: InputDecoration(
                //                       //   labelText: 'اختر تاريخ',
                //                       //   border: OutlineInputBorder(),
                //                       // ),
                //                     ),
                //                   ),
                //                 ),
                //               ],
                //             ),
                //           ),
                //           // Padding(
                //           //   padding: const EdgeInsets.only(left: 20.0,right: 20,top: 20),
                //           //   child: defaultButtom(
                //           //       text: 'ارسال معلومات الحجز',
                //           //       fun: () {
                //           //         if (formKey.currentState!.validate()) {
                //           //           CategoryCubit.get(context).postDatawhithouttoken(
                //           //               chairController: chairController.text,
                //           //               date: selectedDate,
                //           //               selectedItemValue: _selectedItemValue ?? 0
                //           //           );
                //           //         }
                //           //       }
                //           //
                //           //   ),
                //           // ),
                //
                //           defaultButtom(
                //               text: 'استكمال الحجز  ',
                //               fun: () {
                //                 CategoryCubit.get(context).postDatawhithouttoken(
                //                     chairController: chairController.text,
                //                     date: selectedDate,
                //                     selectedItemValue: _selectedItemValue ?? 0
                //                 );
                //                 print("vvvvvvvvvvv$v");
                //                     // int? c;
                //                     // c = CategoryCubit
                //                     //     .get(context)
                //                     //     .showUserReservationModel
                //                     //     ?.massage?[index].type?[0].reservationId;
                //                     //
                //                     // ReservationCubit.get(context).postDeleteReservation(id: c);
                //                     // if(ReservationCubit.get(context).showAllReservationModel?.state==200)
                //                     //   {showToast(context, "تم تعديل الحجز بنجاح", Colors.green);}
                //                     // //
                //                     // // ReservationCubit.get(context).postDataToken();
                //                     // // navigateTo(context,ShowUserReservation());
                //                     // ReservationCubit.get(context).postEditUserReservation(
                //                     //     chairController :chairController.text,
                //                     //     date:selectedDate,
                //                     //     selectedItemValue:_selectedItemValue??0,
                //                     //     timeId:10,
                //                     //   id: c,
                //                     // );
                //                   },
                //         )
                //                 ],
                //               ));
                //
                // },
                //     icon: Icon(Icons.edit,color: Colors.blueAccent,)),
                SizedBox(
                  width: 20,
                ),
                Text("الساعة : ${CategoryCubit.get(context).showUserReservationModel?.massage?[index].time?.time}"
                ,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 15),
                        ),

              ],
            ),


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
          Text("${CategoryCubit.get(context).showUserReservationModel?.massage?[index].type?[0].reservationId}"
            ,style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20),)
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