import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled5/Screens/homeScreen.dart';
import 'package:untitled5/SharedThing/cachHelper.dart';
import 'package:untitled5/Waiter/Screens/HomeWaiter.dart';


import '../../Bloc/cubit/authCubit.dart';
import '../../Bloc/states/authStates.dart';
import '../../SharedThing/shared.dart';

class LoginWaiterScreen extends StatefulWidget {
  final String? token;

  const LoginWaiterScreen({Key? key, this.token}) : super(key: key);


  @override
  State<LoginWaiterScreen> createState() => _LoginState();
}

final passwordController = TextEditingController();
final phoneController = TextEditingController();

class _LoginState extends State<LoginWaiterScreen> {
  @override
  var formKey = GlobalKey<FormState>();
  Widget build(BuildContext context) {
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
          if (state is SuccessLoginState)
          {
            showToast(context, "تم تسجيل الدخول بنجاح", Colors.green);
            CacheHelper.saveData(key: "tokenUser", value: AuthCubit.get(context).registerUserModel!.data);
            print("TTTTTTTTTTTTTTTTTT${CacheHelper.get(key: "tokenUser")}");
            passwordController.clear();
            phoneController.clear();
            AuthCubit.get(context).storeDeviceToken(deviceToken: widget.token??'');
            navigateTo(context,HomeWaiter());


          }
          else if(state is ErrorLoginState ) {
            showToast(context,"حدث خطأ الرجاء المحاولة لاحقا ", Colors.red);
          }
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
                                      Text("تسجيل دخول",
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
                              height: h*0.6,
                              child: Container(
                                color: MyWhite,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    // SizedBox(height: 20,),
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
                                    Padding(
                                      padding: const EdgeInsets.only(left: 20.0,right: 20.0),
                                      child: TextFormField(
                                        cursorColor: MyYello,
                                        //obscureText: AuthCubit.get(context).obscure,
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
                                            color: Colors.black, fontSize: 18.0,fontFamily: "LibreBaskerville",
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

                                    SizedBox(height: 30,),

                                    Padding(
                                      padding: const EdgeInsets.only(left: 20.0,right: 20),
                                      child: defaultButtom(
                                          text: 'تسجيل دخول',
                                          fun: () {
                                            if (formKey.currentState!.validate()) {
                                              AuthCubit.get(context).postLogin(
                                                  phone: phoneController.text,
                                                  password: passwordController.text);
                                              navigateTo(context, HomeWaiter());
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