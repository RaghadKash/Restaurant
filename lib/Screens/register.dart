

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:whatsapp_unilink/whatsapp_unilink.dart';

import '../Bloc/cubit/CategoryCubit.dart';
import '../SharedThing/cachHelper.dart';
import '../SharedThing/shared.dart';
import 'ConfirmCode.dart';
import '../Bloc/cubit/authCubit.dart';
import '../Bloc/states/authStates.dart';
import 'homeScreen.dart';

class RegisterScreen extends StatefulWidget {
  final String? token;

  const RegisterScreen({Key? key, this.token}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterState();
}

final passwordController = TextEditingController();
final nameController = TextEditingController();
final phoneController = TextEditingController();

class _RegisterState extends State<RegisterScreen> {
  String firstEnteredPin = '';
  int pinCodeLength = 0;
  Color colorButtom=Colors.red;
  @override
  var formKey = GlobalKey<FormState>();

  Widget build(BuildContext context) {

    final codeController = TextEditingController();




    Future<void> contactWhatsApp() async {
      final phoneNumber = '+963935224566'; // Replace with your phone number

      // Construct the WhatsApp URL without a message
      final whatsappUrl = "whatsapp://send?phone=$phoneNumber";

      if (await canLaunch(whatsappUrl)) {
        await launch(whatsappUrl);
      } else {
        debugPrint('Could not launch WhatsApp');
      }
    }

    void enterCode()
    {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(

            title: Text('الرمز',style: TextStyle(color: Colors.black26,fontWeight: FontWeight.bold,fontSize: 25),),
            content: Container(
              height: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(':ادخل رمز التحقق ',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 15,),),
                ],
              ),
            ),
            actions: [

              SizedBox(height: 20.0),
              PinCodeTextField(
              controller: codeController,
                appContext: context,
                length: 4,

                onChanged: (value) {
                   AuthCubit.get(context).updateColor(value.length);

                  // firstEnteredPin = value;
          },

                onCompleted: (value) {
                  firstEnteredPin = value;
                colorButtom= AuthCubit.get(context).updateColor(value.length);
                  // firstEnteredPin = value;
                },
                pinTheme: PinTheme(

                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(10),
                  fieldHeight: 40,
                  fieldWidth: 40,
                  activeFillColor: Colors.white,
                  activeColor: Color(0xFFFFC107),
                  inactiveColor: Colors.grey,
                  selectedColor: Color(0xFFFFC107),
                  borderWidth: 2,
                  selectedFillColor: Color(0xFFFFC107),
                  inactiveFillColor: Colors.white,

                ),
                keyboardType: TextInputType.number,
                animationType: AnimationType.fade,
                animationDuration: Duration(milliseconds: 300),

              ),
              SizedBox(height: 20,),
              Container
                (
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                    color:AuthCubit.get(context).color,
                   // colorButtom,
                   // (firstEnteredPin.length == 4)?AuthCubit.get(context).updateColor():Colors.grey.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(20),
                ),
                child: TextButton(
                  onPressed:(){
                    if(firstEnteredPin.length == 4){
                      print('1111');
                      if(AuthCubit.get(context).RegisterModel?.data == firstEnteredPin){
                        print('222');
                        AuthCubit.get(context).postRegisterUser();
                        showToast(context, 'تم تسجيل الدخول بنجاح', Colors.green);
                        //  CacheHelper.saveData(key: "tokenUser", value: AuthCubit.get(context).registerUserModel?.data);
                        //   print("xxxxxxxxxxxxxxxxxxxxxx${AuthCubit.get(context).registerUserModel?.data}");
                        // print("xxxxxxxxxxxxxxxxxxxxxx${CacheHelper.get(key: "tokenUser")}");
                        navigateTo(context,HomeScreen());
                        CategoryCubit.get(context).postShowProducts(id: 1);
                      }
                      else
                      {

                        print("xxxxxxxxxxxxxxx${AuthCubit.get(context).RegisterModel?.data}xxxxxxxxxxx$firstEnteredPin");
                        showToast(context, 'حصل خطأ الرجاء إعادة المحاولة', Colors.red);

                      }}else{
                      print(firstEnteredPin.length);
                    }
                  }


                 , child: Shimmer.fromColors(
                    baseColor: Colors.white,
                    highlightColor: Colors.black,

                    child: Text(
                      'ارسال الرمز',

                    ),
                  ),
                ),
              )
            ],
          );
        },
      );}
    void _showPopup(BuildContext context) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('تنبيه',style: TextStyle(color: Colors.black26,fontWeight: FontWeight.bold,fontSize: 25,fontFamily: "LibreBaskerville",),),
            content: Text('سوف نرسل لك رمز تحقق على الواتساب لادخاله او انقر على ايقونة الواتساب لجلبه',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 15,fontFamily: "LibreBaskerville",),),
            actions: [
              IconButton(onPressed: (){
                contactWhatsApp();

              }, icon: Icon( FontAwesomeIcons.whatsapp, // Use the WhatsApp icon
                color: Colors.green,)),

              TextButton(
                child: Text('اغلاق',style: TextStyle(color: Colors.black26,fontWeight: FontWeight.bold,fontSize: 15,fontFamily: "LibreBaskerville",),),
                onPressed: () {

                  enterCode();
                  // AuthCubit.get(context).postRegisterUser();
                  // Navigator.of(context).pop();
                  // navigateAndFinish(context, ConfirmCode());

                },
              ),
            ],
          );
        },
      );}

    double w = MediaQuery
        .of(context)
        .size
        .width;
    double h = MediaQuery
        .of(context)
        .size
        .height;

    return BlocConsumer<AuthCubit, AuthStates>(

      listener: ( context, state) {
        // if(state is SuccessRegUserState)
        //   {
        //     CacheHelper.saveData(key: "tokenUser", value: AuthCubit.get(context).registerUserModel?.data);
        //   }
        if(state is SuccessRegState)
          {
            _showPopup(context);

          }
        else if(state is ErrorRegState)
          {
            showToast(context, "الرقم موجود مسبقا", Colors.red);
          }
        if(state is SuccessRegUserState)
        {
          CacheHelper.saveData(key: "tokenUser", value: AuthCubit.get(context).registerUserModel?.data);
            print("xxxxxxxxxxxxxxxxxxxxxx${AuthCubit.get(context).registerUserModel?.data}");
          print("xxxxxxxxxxxxxxxxxxxxxx${CacheHelper.get(key: "tokenUser")}");
          AuthCubit.get(context).storeDeviceToken(deviceToken: widget.token??'');
        }
      },
      builder: ( context, state) =>
      Form(
        key: formKey,
        child: Scaffold(
          backgroundColor: MyWhite,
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
                          height: 320,),
                        clipper: CustomClipPath(),

                      ),
                      ClipPath(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color(0xFF303030),

                          ),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          height: 300,
                          child: Column(

                            children: [
                              SizedBox(
                                height: 60,
                              ),
                              CircleAvatar(
                                backgroundImage: AssetImage(
                                    'assets/images/img.png'),
                                radius: 80,
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              Text("انشاء حساب",
                                style: TextStyle(color: MyWhite, fontSize: 23, fontWeight: FontWeight.bold,

                                ),)
                              ,

                            ],
                          ),

                        ),
                        clipper: CustomClipPath(),

                      ),
                    ],

                  ),

                  SingleChildScrollView(
                    child: SizedBox(
                      height: h*0.60,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [

                          Padding(
                            padding: const EdgeInsets.only(left: 20.0,right: 20,top: 20),
                            child:
                            defaultTextFormField(

                                controller: nameController,
                                type: TextInputType.name,
                                validate: (value) {
                                  if (value!.isEmpty) {
                                    return 'الاسم لا يجب ان يكون فارغ';}
                                  // } else if (value.contains('@') == false ||
                                  //     value.contains('.') == false) {
                                  //   return 'The email must be a valid email address';
                                  // }
                                },
                                label: 'الاسم',
                                labelStyle: const TextStyle(

                                  fontWeight: FontWeight.bold,
                                ),
                                icon: Icons.person),
                          ),

                          Padding(
                            padding: const EdgeInsets.only(left: 20.0,right: 20.0),
                            child: TextFormField(
                              //obscureText: AuthCubit.get(context).obscure,
                              cursorColor: MyYello,
                              controller: passwordController,
                              keyboardType: TextInputType.visiblePassword,
                              obscureText: AuthCubit.get(context).ispassword,

                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'كلمة المرور لا يجب ان تكون فارغة';
                                } else if (value.length < 8) {
                                  return 'كلمة المرور قصيرة';
                                }
                              },

                              decoration: InputDecoration(
                                suffixIcon: IconButton(
                                    onPressed: () {
                                     AuthCubit.get(context).changePassword();
                                    },
                                    icon: Icon(AuthCubit.get(context).suffix)),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      width: 3,
                                      color:
                                      Color(0xFFFFC107)),
                                  borderRadius: BorderRadius.circular(20.0),
                                ),

                                prefixIcon: Icon(
                                  Icons.lock,
                                  color: Colors.black,
                                ),
                                labelText: 'كلمة المرور',
                                labelStyle: TextStyle(
                                  color: Colors.black, fontSize: 18.0,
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

                          Padding(
                            padding: const EdgeInsets.only(left: 20.0,right: 20),
                            child: defaultTextFormField(

                                controller: phoneController,
                                type: TextInputType.phone,
                                validate: (value) {
                                  if (value!.isEmpty) {
                                    return 'الرقم لا يجب ان يكون فارغ';}
                                  if (!value.startsWith('09',0)) {
                                    return 'ادخل الرقم بشكل صحيح يجب ان يبدأ ب 09';
                                  }
                                  if (value.length!=10 ) {
                                    return 'الرقم غير مكتمل';
                                  }
                                },
                                label: 'رقم الموبايل',
                                labelStyle: const TextStyle(

                                  fontWeight: FontWeight.bold,
                                ),
                                icon: Icons.phone_android),
                          ),



                          Padding(
                            padding: const EdgeInsets.only(left: 20.0,right: 20,top: 50),
                            child: defaultButtom(
                                text: 'انشأ حساب الان',
                                fun: () {
                                  if (formKey.currentState!.validate()) {

                                    // _showPopup(context);
                                    AuthCubit.get(context).postRegisterCode(
                                        name: nameController.text,
                                        password: passwordController.text,
                                      phone: phoneController.text
                                    );

                                    // tokenn = ShopCubit.get(context).loginModel?.data?.token??'';

                                  }

                                }),
                          ),
                        ],
                      ),
                    ),
                  ),
                ]
            ),
          ),
        ),),
    );



  }}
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