import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../Bloc/cubit/authCubit.dart';
import '../Bloc/states/authStates.dart';
import '../SharedThing/shared.dart';
import 'ResetPasswordFprForgotPassword.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}


final phoneController = TextEditingController();

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  @override
  var formKey = GlobalKey<FormState>();
  Widget build(BuildContext context) {
    String firstEnteredPin = '';
    int pinCodeLength = 0;
    Color colorButtom=Colors.red;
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
                      if(AuthCubit.get(context).sendPhoneForForgotPasswordModel?.data == firstEnteredPin){
                       navigateTo(context, ResetPasswordFprForgotPassword());
                       // showToast(context, 'تم تسجيل الدخول بنجاح', Colors.green);
                      }
                      else
                      {
                        showToast(context, 'حصل خطأ الرجاء إعادة ادخال الكود', Colors.red);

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
        listener: (context, state) {

        }
        ,
        builder: (context, state) =>
            Form(
                key: formKey,
                child: Scaffold(
                  backgroundColor:MyWhite,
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
                                      Text("نسيان كلمة المرور",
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
                            child: Container(
                              color: MyWhite,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(height: 20,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Text(
                                          ' نسيت كلمة المرور ؟ ',
                                          style: TextStyle(
                                            color: Colors.black,

                                            fontWeight: FontWeight.bold,
                                            fontSize: 20.0,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 20,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Text(
                                          ': ادخل رقم الموبايل الخاص بك  ',
                                          style: TextStyle(
                                            color: Colors.black.withOpacity(0.4),

                                            fontWeight: FontWeight.bold,
                                            fontSize: 15.0,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 50,),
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
                                            fontFamily: "LibreBaskerville",
                                            // fontSize: 16.0,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          icon: Icons.phone_android),
                                    ),
                                    SizedBox(height: 150,),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 20.0,right: 20),
                                      child: defaultButtom(
                                          text: 'استكمال',
                                          fun: () {
    if (formKey.currentState!.validate()) {
      AuthCubit.get(context).postSendPhoneForForgotPassword(phone: phoneController.text);
      _showPopup(context);
    }
                                          }),
                                    ),


                                  ],
                                ),
                              ),
                            ),
                          ),
                        ]
                    ),
                  ),
                )));}}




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