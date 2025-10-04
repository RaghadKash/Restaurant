import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled5/Screens/homeScreen.dart';
import 'package:untitled5/Screens/login_screen.dart';

import '../Bloc/cubit/CategoryCubit.dart';
import '../Bloc/cubit/authCubit.dart';
import '../Bloc/states/authStates.dart';
import '../SharedThing/shared.dart';

class ResetPasswordFprForgotPassword extends StatefulWidget {
  const ResetPasswordFprForgotPassword({super.key});

  @override
  State<ResetPasswordFprForgotPassword> createState() => _ResetPasswordFprForgotPasswordState();
}

class _ResetPasswordFprForgotPasswordState extends State<ResetPasswordFprForgotPassword> {
  var formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return  BlocConsumer<AuthCubit, AuthStates>(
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
                                      Text("  كلمة مرور جديدة",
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


                                    SizedBox(height: 40,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Text(
                                          ': ادخل كلمة مرور جديدة  ',
                                          style: TextStyle(
                                            color: Colors.black.withOpacity(0.4),

                                            fontWeight: FontWeight.bold,
                                            fontSize: 20.0,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 50,),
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
                                    SizedBox(height: 150,),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 20.0,right: 20),
                                      child: defaultButtom(
                                          text: 'تغيير كلمة المرور',
                                          fun: () {
                                            if (formKey.currentState!.validate()) {
                                               AuthCubit.get(context).postResetPassword(password: passwordController.text);

                                               navigateTo(context,LoginScreen());
                                               showToast(context, "تم تغيير الكلمة بنجاح", Colors.green);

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