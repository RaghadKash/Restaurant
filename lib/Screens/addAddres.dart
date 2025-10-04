
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:untitled5/Bloc/cubit/CategoryCubit.dart';
import 'package:untitled5/Bloc/states/CategoryStates.dart';
import 'package:untitled5/Screens/ShowLocation.dart';
import '../SharedThing/shared.dart';

class AddAdress extends StatefulWidget {
  AddAdress({Key? key}) : super(key: key);

  @override
  State<AddAdress> createState() => _AddAdressState();
}

class _AddAdressState extends State<AddAdress> {
  final TextEditingController cityController = TextEditingController();
  String? selectedTown;
  final List<String> damascusTowns = [
    'الميدان',
    'المرجة',
    'الصالحية',
    'الجسر الأبيض',
    'المزرعة',
    'القابون',
    'المزة',
    'الشاغور',
    'التجارة',
    'العباسيين',
    'ركن الدين',
    'برزة',
    'جوبر',
    'العدوي',
    'كفرسوسة',
    'المهاجرين',
    'المهاجرين العليا',
    'المهاجرين السفلى',
    'ساروجة',
    'القصاع',
    'باب توما',
    'باب شرقي',
    'الزبلطاني',
    'الشيخ محي الدين',
    'الشيخ خالد',
    'دمر',
    'دمر البلد',
    'قدسيا',
    'أبو رمانة',
    'المزرعة',
    'مشروع دمر',
    'أوتوستراد المزة',
    'أوتوستراد المزة جبل',
    'باب سريجة',
    'القنوات',
    'الميدان الوسطاني',
    'الميدان التحتاني',
    'القدم',
    'العسالي',
    'نهر عيشة',
    'عين كرش',
    'المنطقة الصناعية',
    'الحريقة',
    'السويقة',
    'بستان الدور',
    'بستان القصر',
    'المهاجرين الجديدة',
    'القصور',
    'ركن الدين الجديدة',
    'ركن الدين القديمة',
    'الشيخ سعد',
    'المزة 86',
    'مزة جبل',
    'الرازي',
    'الشريبيشات',
    'مزة فيلات',
    'مزة فيلات غربية',
    'حي الورود',
    'حي الطيران',
    'مشروع الفاروق',
    'مشروع الأوقاف',
    'مشروع الزاهرة',
    'الزاهرة',
    'الزاهرة القديمة',
    'الزاهرة الجديدة',
    'الزاهرة شرقية',
    'الزاهرة غربية',
    'الشيخ ظاهر',
    'المزرعة',
    'مشروع الجزيرة',
    'حي الورود',
    'جادات الميدان',
    'السبع بحرات',
    'التكية السليمانية',
    'الحميدية',
    'سوق الصاغة',
    'سوق الطويل',
    'السويقة',
    'سوق مدحت باشا',
    'الشام الجديدة',
    'الروضة',
    'السومرية',
    'الشيخ سعد',
    'الشيخ طه',
    'الشريبيشات',
    'البرامكة',
    'المزيرعة',
    'العدوي',
    'القابون',
    'جوبر',
    'عين ترما',
    'القدم',
    'اليرموك',
    'التضامن',
    'الحجر الأسود',
    'مخيم فلسطين',
    'الميدان الأوسط',
    'الميدان الشمالي',
    'الميدان التحتاني',
    'الميدان الجديد',
    'الكسوة',
    'سبينة',
    'جرمانا',
    'صحنايا',
    'داريا'
  ];

  @override
  var formKey = GlobalKey<FormState>();



  final streetController = TextEditingController();

  final floorController = TextEditingController();

  final buildingController = TextEditingController();

  final detailsController = TextEditingController();

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;
    Position position;


    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {

      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {

        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    position= await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high)
    ;


    List<Placemark> placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );
    if (placemarks.isNotEmpty) {
      print(placemarks[0].subLocality);
      print(placemarks[0].street);
      print(placemarks[0].country);
      print(placemarks[0].locality);
      print(placemarks[0].subAdministrativeArea);

      cityController.text = placemarks[0].subLocality ?? 'Unknown location';
    } else {
      cityController.text = 'Unknown location';
    }
    //print(placemarks[0].subLocality);



    return  await Geolocator.getCurrentPosition();
  }

  void _showTownDropdown(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          color: MyWhite,
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                ':اختر المنطقة',
                style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: selectedTown,
                items: damascusTowns.map((String town) {
                  return DropdownMenuItem<String>(
                    alignment: AlignmentDirectional.topEnd,
                    value: town,
                   child: Text(
                    town,

                    style: TextStyle(color: Colors.black, fontSize: 18,),
                  ),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    selectedTown = newValue;
                    cityController.text = newValue!;
                  });
                  Navigator.of(context).pop();
                },
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 3, color: Color(0xFFFFC107)),
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFFFFC107), width: 2.0),
                  ),
                ),
                dropdownColor: Colors.white,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget build(BuildContext context) {
    double w = MediaQuery
        .of(context)
        .size
        .width;
    double h = MediaQuery
        .of(context)
        .size
        .height;

    return BlocConsumer<CategoryCubit, CategoryStates>(
        listener: (context, state) {
if(state is SuccessAddAddressState)
  {
    showToast(context, "تمت اضافة العنوان بنجاح", Colors.green);
    navigateTo(context, ShowLocation());
  }
else if(state is ErrorAddAddressState)
  {
    showToast(context, "لا يوجد توصيل لهذه المنطقة الرجاء ادخال منطقة اخرى", Colors.red);
  }
        }
        ,
        builder: (context, state) {
           return Form(
                key: formKey,
                child: Scaffold(
                  backgroundColor:MyDarkBlack,
                  body: SingleChildScrollView(
                    child: Column(
                        children: [
                          Stack(
                            children: [
                              ClipPath(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color:  Color(0xFFFFC107).withOpacity(0.45),


                                  ),

                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width,
                                  height: 280,),
                                clipper: CustomClipPath(),

                              ),
                              ClipPath(
                                child: Container(
                                 child: Image(
                    image: AssetImage('assets/images/damaddress.png'),
                    fit: BoxFit.cover,
                  ),

                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width,
                                  height: 260,),
                                clipper: CustomClipPath(),

                              ),

                            ],

                          ),
                          SingleChildScrollView(
                            child: Container(
                              color: MyDarkBlack,
                            //  height: double.infinity,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                //  Text("اضافة عنوان",style: TextStyle(color: MyWhite,fontSize: 30),),
                                   SizedBox(height: 20,),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                                    child: TextFormField(
                                      cursorColor: Colors.yellow,
                                      controller: cityController,
                                      keyboardType: TextInputType.text,
                                      style: TextStyle(color: Colors.white),
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return 'اسم المنطقة لا يجب ان يكون فارغة';
                                        }
                                        return null;
                                      },
                                      decoration: InputDecoration(
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(width: 3, color: Color(0xFFFFC107)),
                                          borderRadius: BorderRadius.circular(20.0),
                                        ),
                                        prefixIcon: Icon(
                                          Icons.location_city_sharp,
                                          color: Colors.white,
                                        ),
                                        labelText: 'اسم المنطقة',
                                        labelStyle: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18.0,
                                          fontFamily: "LibreBaskerville",
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(color: Color(0xFFFFC107), width: 2.0),
                                        ),
                                      ),
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return AlertDialog(
                                              title: Text('اختر الموقع',textDirection: TextDirection.rtl,style: TextStyle(color: MyDarkBlack,fontWeight: FontWeight.bold,fontSize: 25,)),
                                              content: Text('هل تريد استخدام الموقع الحالي؟',textDirection: TextDirection.rtl,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 15)),
                                              actions: [

                                                TextButton(
                                                  child: Text('استخدام الموقع الحالي', style: TextStyle(color: MyYello,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 15,),),
                                                  onPressed: () {

                                                    Navigator.of(context).pop();
                                                    _determinePosition();
                                                  },
                                                ),
                                                TextButton(
                                                  child: Text('ادخال يدوي', style: TextStyle(color: Colors.grey,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 15,),),
                                                  onPressed: () {
                                                    Navigator.of(context).pop();
                                                    _showTownDropdown(context);

                                                  },
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                  SizedBox(height: 10,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 20.0,right: 20.0),
                                    child: TextFormField(
                                      cursorColor: MyYello,
                                      //obscureText: AuthCubit.get(context).obscure,
                                      controller: streetController,
                                      keyboardType: TextInputType.text,
                                      style: TextStyle(color: Colors.white),
                                      //obscureText: AuthCubit.get(context).ispassword,

                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return 'اسم الشارع لا يجب ان يكون فارغة';
                                        }
                                      },

                                      decoration: InputDecoration(

                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                              width: 3,
                                              color:
                                              Color(0xFFFFC107)),
                                          borderRadius: BorderRadius.circular(20.0),
                                        ),

                                        prefixIcon: Icon(
                                          Icons.add_road,
                                          color: Colors.white,
                                        ),
                                        labelText: 'اسم الشارع',
                                        labelStyle: TextStyle(
                                          color: Colors.white, fontSize: 18.0,fontFamily: "LibreBaskerville",
                                        ),
                                        focusColor: Colors.black,
                                        counterStyle: TextStyle(),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: Color(0xFFFFC107), width: 2.0),
                                        ),
                                      ),


                                    ),
                                  ),
                                  SizedBox(height: 10,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 20.0,right: 20.0),
                                    child: TextFormField(
                                      cursorColor: MyYello,

                                      controller: buildingController,
                                      keyboardType: TextInputType.number,
                                      style: TextStyle(color: Colors.white),

                                      // validator: (value) {
                                      //   if (value!.isEmpty) {
                                      //     return 'رقم البناء لا يجب ان تكون فارغة';
                                      //   }
                                      // },

                                      decoration: InputDecoration(

                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                              width: 3,
                                              color:
                                              Color(0xFFFFC107)),
                                          borderRadius: BorderRadius.circular(20.0),
                                        ),

                                        prefixIcon: Icon(
                                          Icons.add_home_work_outlined,
                                          color: Colors.white,
                                        ),
                                        labelText: 'رقم البناء',
                                        labelStyle: TextStyle(
                                          color: Colors.white, fontSize: 18.0,fontFamily: "LibreBaskerville",
                                        ),
                                        focusColor: Colors.black,
                                        counterStyle: TextStyle(),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: Color(0xFFFFC107), width: 2.0),
                                        ),
                                      ),

                                      // keyboardType: TextInputType.phone,
                                    ),
                                  ),
                                  SizedBox(height: 10,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 20.0,right: 20.0),
                                    child: TextFormField(
                                      cursorColor: MyYello,
                                      //obscureText: AuthCubit.get(context).obscure,
                                      controller: floorController,
                                      keyboardType: TextInputType.text,
                                      style: TextStyle(color: Colors.white),
                                      decoration: InputDecoration(
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                              width: 3,
                                              color:
                                              Color(0xFFFFC107)),
                                          borderRadius: BorderRadius.circular(20.0),
                                        ),

                                        prefixIcon: Icon(
                                          Icons.format_list_numbered_outlined,
                                          color: Colors.white,
                                        ),
                                        labelText: 'رقم الطابق',
                                        labelStyle: TextStyle(
                                          color: Colors.white, fontSize: 18.0,fontFamily: "LibreBaskerville",
                                        ),
                                        focusColor: Colors.black,
                                        counterStyle: TextStyle(),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: Color(0xFFFFC107), width: 2.0),
                                        ),
                                      ),

                                      // keyboardType: TextInputType.phone,
                                    ),
                                  ),
                                  SizedBox(height: 10,),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 20.0,right: 20.0),
                                    child: TextFormField(
                                      cursorColor: MyYello,

                                      controller: detailsController,
                                      keyboardType: TextInputType.visiblePassword,
                                      style: TextStyle(color: Colors.white),
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return 'التفاصيل لا يجب ان تكون فارغة';
                                        }
                                      },

                                      decoration: InputDecoration(

                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                              width: 3,
                                              color:
                                              Color(0xFFFFC107)),

                                          borderRadius: BorderRadius.circular(20.0),
                                        ),

                                        prefixIcon: Icon(
                                          Icons.details,
                                          color: Colors.white,
                                        ),
                                        labelText: 'تفاصيل اضافية',
                                        labelStyle: TextStyle(
                                          color: Colors.white, fontSize: 18.0,
                                        ),

                                        focusColor: Colors.black,
                                        counterStyle: TextStyle(),
                                        focusedBorder: OutlineInputBorder(

                                          borderSide: BorderSide(
                                              color: Color(0xFFFFC107), width: 2.0),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 30,),

                                  Padding(
                                    padding: const EdgeInsets.only(left: 20.0,right: 20),
                                    child: defaultButtom(
                                        text: 'اضافة عنوان',
                                        fun: () {

                                          if (formKey.currentState!.validate()) {
                                            print( "xxxx${buildingController.text}");
                            CategoryCubit.get(context).addAddress(city: cityController.text, street: streetController.text, building: buildingController.text, floor: floorController.text, details: detailsController.text);

                                            CategoryCubit.get(context).showAddresses(); }
                                        }),
                                  ),


                                ],
                              ),
                            ),
                          ),
                        ]
                    ),
                  ),
                ));});
  }
}
class CustomClipPath extends CustomClipper<Path> {
  var cornerRadius = 200.0;

  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(0, 0);
    path.lineTo(0, size.height - cornerRadius);
    path.quadraticBezierTo(0, size.height, cornerRadius, size.height);
    path.lineTo(size.width - cornerRadius, size.height);
    path.quadraticBezierTo(size.width, size.height, size.width, size.height - cornerRadius);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}