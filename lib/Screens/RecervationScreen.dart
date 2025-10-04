import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../Bloc/cubit/CategoryCubit.dart';
import '../Bloc/states/CategoryStates.dart';
import '../Model/Reservation.dart';
import '../SharedThing/shared.dart';
import 'homeScreen.dart';

class recervationScreen extends StatefulWidget {
  int x = 0;
  // int inTable = 1;
  // int outTable= 2;

  recervationScreen({super.key});
  @override
  State<recervationScreen> createState() => _recervationScreenState();
}

class _recervationScreenState extends State<recervationScreen> {
  final chairController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  DateTime selectedDate = DateTime.now();
  final Map<String, int> items = {
    'القسم الداخلي': 1,
    'القسم الخارجي': 2,
  };

  String? _selectedItem;
  int? _selectedItemValue;

  // تاريخ مختار افتراضي
  TextEditingController dateController = TextEditingController();
  // متحكم لحقل النص
  @override
  void dispose() {
    dateController.dispose();
    super.dispose();
  }

  void selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2025, 12, 31),
      // نستخدم Theme مباشرةً لتغيير الألوان
      builder: (context, child) {
        return Theme(
          data: ThemeData(
            colorScheme: ColorScheme.light(
              primary: Color(0xFFFFC107), // لون العنصر الرئيسي (AppBar وOK button)
              onPrimary: Colors.black, // لون النص على العنصر الرئيسي
              onSurface: Colors.black, // لون النص على الخلفية
            ),
            dialogBackgroundColor: Colors.white, // خلفية الـ DatePicker
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null && pickedDate != selectedDate) {
      setState(() {
        selectedDate = pickedDate;
        dateController.text = DateFormat('yyyy-MM-dd').format(selectedDate);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;
    var cubit = CategoryCubit.get(context);
    return BlocConsumer<CategoryCubit, CategoryStates>(
        listener: (context, state) {
          // ConditionalBuilder(
          //   condition:state is SuccessRecervationState ,
          //   builder:(context)=>reservation(cubit.res,context) ,
          //   fallback: ,
          // )
          bool hasShownInitialMessage = false;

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
                                print(
                                    'تم تأكيد الحجز للساعة: ${reservation.time}');
                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: Text('تأكيد الحجز'),
                                    content: Text('تم اختيار الحجز\n'
                                        ' في التاريخ  ${DateFormat('yyyy-MM-dd').format(selectedDate)}'
                                        '\n'
                                        ' الساعة ${reservation.time}\n'
                                        ' و عدد الكراسي ${chairController.text}'),
                                    actions: [
                                      defaultButtom(
                                          text: 'تاكيد الحجز ',
                                          fun: () {
                                            CategoryCubit.get(context)
                                                .postDatatoken(
                                                    chairController:
                                                        chairController.text,
                                                    date: selectedDate,
                                                    selectedItemValue:
                                                        _selectedItemValue ?? 0,
                                                    timeId: reservation.time);
                                            //   CategoryCubit.get(context).postDatawhithouttoken(
                                            //     chairController: chairController.text,
                                            //     date: selectedDate,
                                            //     selectedItemValue: _selectedItemValue ?? 0
                                            // );
                                          })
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
          if (state is SuccessTimeRecervationState) {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text('تم الحجز بنجاح'),
                //cubit.tableModel?.massage?.data?.id
                content: Text(
                    'تم حجز الطاولة بنجاح. رقم الحجز: ${state.tableModel.massage?.data?.reservationId}'),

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
        builder: (context, state) => Form(
              key: formKey,
              child: Scaffold(
                  backgroundColor: Color(0xFF212121),
                  body: SingleChildScrollView(
                    // color: MyWhite,
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Stack(children: [
                            const Image(
                              image: AssetImage('assets/images/TT.jpg'),
                            ),
                            // Positioned(
                            //   top: 40, // Adjust this value to move the icon lower
                            //   left: 10, // Adjust this value as needed
                            //   child: Container(
                            //     width: 50, // Adjust the size as needed
                            //     height: 50, // Adjust the size as needed
                            //     decoration: BoxDecoration(
                            //       color: Colors.yellow, // Circle color
                            //       shape: BoxShape.circle,
                            //     ),
                            //     child: IconButton(
                            //       onPressed: () {
                            //         navigateTo(context, LocationTable());
                            //       },
                            //       icon: Icon(Icons.arrow_back, color: Colors.black, size: 30),
                            //     ),
                            //   ),
                            // ),
                          ]),

                          // SizedBox(height: 20,),
                          Padding(
                            padding: const EdgeInsets.only(top: 45.0),
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: Colors
                                    .white, // اللون الأبيض لخلفية الـ Container
                                borderRadius:
                                    BorderRadius.circular(16.0), // تعديل الحدود
                                border: Border.all(
                                    color: Color(0xFFFFC107),
                                    width: 3.0), // إضافة إطار
                              ),
                              child: SizedBox(
                                width: 370,
                                height: 60,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12.0),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      hint: Text(
                                        'اختر مكان الطاولة',
                                        style: TextStyle(color: Colors.black),
                                      ),
                                      value: _selectedItem,
                                      onChanged: (String? newValue) {
                                        setState(() {
                                          _selectedItem = newValue;
                                          _selectedItemValue = items[newValue]!;
                                          print(
                                              "raghhhhhhhhhhhhhad${_selectedItemValue}");
                                        });
                                      },
                                      items: items.keys
                                          .map<DropdownMenuItem<String>>(
                                              (String value) {
                                        return DropdownMenuItem<String>(
                                          value: value,
                                          child: Text(value),
                                        );
                                      }).toList(),
                                      // isExpanded: true, // ليأخذ العرض الكامل للـ Container
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 20.0, right: 20, top: 20),
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: MyWhite,
                                borderRadius: BorderRadius.circular(
                                    16.0), // يمكنك تعديل الحدود هنا إذا لزم الأمر
                              ), // اللون الأبيض للـ Container فقط
                              child: defaultTextFormField(
                                controller: chairController,
                                type: TextInputType.phone,
                                validate: (value) {
                                  if (value!.isEmpty) {
                                    return 'عدد الكراسي لا يجب ان يكون فارغ';
                                  }
                                  int? number = int.tryParse(value);
                                  if (number! > 8) {
                                    return 'لا يمكن الحجز لاكثر من 8 اشخاص ';
                                  }
                                  // يمكنك إضافة شروط أخرى هنا إذا لزم الأمر
                                },
                                label: 'عدد الكراسي ',
                                labelStyle: const TextStyle(
                                  fontFamily: "LibreBaskerville",
                                  fontWeight: FontWeight.bold,
                                ),
                                icon: Icons.chair,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                GestureDetector(
                                  onTap: () {
                                    selectDate(context);
                                  },
                                  child: AbsorbPointer(
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        color: MyWhite,
                                        borderRadius: BorderRadius.circular(
                                            16.0), // يمكنك تعديل الحدود هنا إذا لزم الأمر
                                      ), // اللون الأبيض للـ Container فقط
                                      child: defaultTextFormField(
                                        type: TextInputType.phone,
                                        controller: dateController,
                                        validate: (value) {
                                          if (value!.isEmpty) {
                                            return 'التاريخ لا يجب ان يكون فارغ';
                                          }
                                          // يمكنك إضافة شروط أخرى هنا إذا لزم الأمر
                                        },
                                        label: 'ادخل التاريخ  ',
                                        labelStyle: const TextStyle(
                                          fontFamily: "LibreBaskerville",
                                          fontWeight: FontWeight.bold,
                                        ),
                                        icon: Icons.date_range,
                                      ),
                                      // decoration: InputDecoration(
                                      //   labelText: 'اختر تاريخ',
                                      //   border: OutlineInputBorder(),
                                      // ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 20.0, right: 20, top: 20),
                            child: defaultButtom(
                                text: 'استكمال معلومات الحجز',
                                fun: () {
                                  if (formKey.currentState!.validate()) {
                                    CategoryCubit.get(context)
                                        .postDatawhithouttoken(
                                            chairController:
                                                chairController.text,
                                            date: selectedDate,
                                            selectedItemValue:
                                                _selectedItemValue ?? 0);
                                  }
                                  // showDialog(
                                  //   context: context,
                                  //   builder: (context) {
                                  //     return AlertDialog(
                                  //      title: Text('اختر الساعة',
                                  //          //textDirection: TextDirection.rtl,style: TextStyle(color: MyDarkBlack,fontWeight: FontWeight.bold,fontSize: 25,)
                                  //      ),
                                  //     content: Text('هل تحتاج الى خدمة توصيل؟',
                                  //       //  textDirection: TextDirection.rtl,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 15)
                                  //     ),
                                  //     actions: [Column(
                                  //       children: [
                                  //         Expanded(
                                  //           child: ListView.builder(
                                  //             itemCount: cubit.reservations.length,
                                  //             itemBuilder: (context, index) {
                                  //               final reservation = cubit.reservations[index];
                                  //               return ListTile(
                                  //                 title: Text('ID: ${reservation.id}'),
                                  //                 subtitle: Column(
                                  //                   crossAxisAlignment: CrossAxisAlignment.start,
                                  //                   children: [
                                  //                     Text('Time: ${reservation.time}'),
                                  //                     // Text('Available: ${reservation.avilable}'),
                                  //                     // Text('Created At: ${reservation.createdAt}'),
                                  //                     // Text('Updated At: ${reservation.updatedAt}'),
                                  //                   ],
                                  //                 ),
                                  //               );
                                  //             },
                                  //           ),
                                  //         ),
                                  //       ],
                                  //     ),]
                                  //     );
                                  //   });
                                  //
                                  // CategoryCubit.get(context).postDatawhithouttoken(
                                  // chairController: 0, date: '');
                                  // tokenn = ShopCubit.get(context).loginModel?.data?.token??'';
                                }),
                          ),
                        ]),
                  )),
            ));
  }
}
