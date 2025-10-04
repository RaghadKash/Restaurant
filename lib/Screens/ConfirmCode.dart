import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:shimmer/shimmer.dart';
import 'package:untitled5/Bloc/cubit/authCubit.dart';
import 'package:untitled5/Bloc/states/authStates.dart';
import 'package:untitled5/SharedThing/shared.dart';

class ConfirmCode extends StatefulWidget {
  const ConfirmCode({super.key});

  @override
  State<ConfirmCode> createState() => _ConfirmCodeState();
}

class _ConfirmCodeState extends State<ConfirmCode> {
  String firstEnteredPin = '';
  String secondEnteredPin = '';



  @override
  Widget build(BuildContext context) {

    bool isConfirmationMatched = true;
    return  BlocConsumer<AuthCubit,AuthStates>(
      listener: ( context, state) {
      // if (state is SuccessRegUserState) {
      //   //sharedPref?.setString('user_id', json['user_id']);
      //
      //   token=AuthCubit.get(context).registerUserModel?.data??'';
      //   print('xxxxxxxxxxxxxxxxxxxxxxxx $token');
      // }
      },
      builder: ( context, state) => Scaffold(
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
                            // Text("welcome Back!",
                            //   style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold,
                            //     fontFamily: "LibreBaskerville",
                            //   ),)


                          ],
                        ),

                      ),
                      clipper: CustomClipPath(),

                    ),
                  ],

                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(


                    children: [
                      SizedBox(height: 20,),
                      Align(
                        alignment: Alignment.topRight,
                        child: Text(
                          ':ادخل الكود المرسل',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 20,fontFamily: "LibreBaskerville",),

                        ),
                      ),
                      SizedBox(height: 20.0),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 60.0),
                        child: PinCodeTextField(

                          appContext: context,
                          length: 4,

                          onChanged: (value) {
                            firstEnteredPin = value;
                          },

                          onCompleted: (value) {
                            print(value);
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
                      ),
                      SizedBox(height: 20,),
                      // Align(
                      //   alignment: Alignment.topRight,
                      //   child: Text(
                      //     'تاكيد الرمز: ',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 20,fontFamily: "LibreBaskerville",),
                      //
                      //   ),
                      // ),
                      // SizedBox(height: 20.0),
                      // Padding(
                      //   padding: const EdgeInsets.symmetric(horizontal: 60.0),
                      //   child: PinCodeTextField(
                      //
                      //     appContext: context,
                      //     length: 4,
                      //
                      //     onChanged: (value) {
                      //       secondEnteredPin = value;
                      //     },
                      //
                      //     onCompleted: (value) {
                      //       print(value);
                      //       String code=value;
                      //     },
                      //     pinTheme: PinTheme(
                      //
                      //       shape: PinCodeFieldShape.box,
                      //       borderRadius: BorderRadius.circular(10),
                      //       fieldHeight: 40,
                      //       fieldWidth: 40,
                      //       activeFillColor: Colors.white,
                      //       activeColor: Color(0xFFFFC107),
                      //       inactiveColor: Colors.grey,
                      //       selectedColor: Color(0xFFFFC107),
                      //       borderWidth: 2,
                      //       selectedFillColor: Color(0xFFFFC107),
                      //       inactiveFillColor: Colors.white,
                      //
                      //     ),
                      //     keyboardType: TextInputType.number,
                      //     animationType: AnimationType.fade,
                      //     animationDuration: Duration(milliseconds: 300),
                      //
                      //   ),
                      // ),
                SizedBox(height: 90,),

                // defaultButtom(text: "send the code", fun: (){
                //   if (firstEnteredPin == secondEnteredPin) {
                //     // Codes match, do something
                //     print('Codes match!');
                //     print(firstEnteredPin);
                //     if(AuthCubit.get(context).RegisterModel!.data==firstEnteredPin)
                //       {
                //         AuthCubit.get(context).postRegisterUser();
                //         final snackBar = SnackBar(
                //           backgroundColor: Colors.green,
                //           content: Text('تم تسجيل الدخول بنجاح'),
                //           duration: Duration(seconds: 2),
                //         );
                //         ScaffoldMessenger.of(context).showSnackBar(snackBar);
                //
                //       }
                //     else
                //       {
                //         final snackBar = SnackBar(
                //           backgroundColor: Colors.red,
                //           content: Text('حصل خطأ الرجاء إعادة المحاولة'),
                //           duration: Duration(seconds: 2),
                //         );
                //         ScaffoldMessenger.of(context).showSnackBar(snackBar);
                //       }
                //
                //   } else {
                //     // Codes don't match, show error message
                //
                //       final snackBar = SnackBar(
                //         backgroundColor: Colors.red,
                //         content: Text('الكود غير مطابق للتأكيد'),
                //         duration: Duration(seconds: 2),
                //       );
                //       ScaffoldMessenger.of(context).showSnackBar(snackBar);
                //     }
                //
                // })
                      Container(
                        height: 50,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color:(firstEnteredPin.length == 4)
                                ?  Color(0xFFFFC107):MyYello, borderRadius: BorderRadius.circular(20)),
                        child: TextButton(
                          onPressed: (firstEnteredPin == secondEnteredPin)
                              ? () {
                            if (AuthCubit.get(context).RegisterModel!.data == firstEnteredPin) {
                              AuthCubit.get(context).postRegisterUser();
                              final snackBar = SnackBar(
                                backgroundColor: Colors.green,
                                content: Text('تم تسجيل الدخول بنجاح'),
                                duration: Duration(seconds: 2),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(snackBar);

                            } else {
                              final snackBar = SnackBar(
                                backgroundColor: Colors.red,
                                content: Text('حصل خطأ الرجاء إعادة المحاولة'),
                                duration: Duration(seconds: 2),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(snackBar);
                            }
                          }
                              : (){
                            final snackBar = SnackBar(
                              backgroundColor: Colors.red,
                              content: Text('الكود غير مطابق لتأكيده'),
                              duration: Duration(seconds: 2),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(snackBar);
                          },
                          // style: (firstEnteredPin == secondEnteredPin)
                          //     ? ButtonStyle(
                          //   textStyle: MaterialStateProperty.all<TextStyle>(
                          //     TextStyle(color: Colors.amber),
                          //   ),
                          //   // Button enabled style
                          //   // Add your desired enabled button style here
                          // )
                          //     : ButtonStyle(
                          //
                          //   // Button disabled style
                          //   // Add your desired disabled button style here
                          //   textStyle: MaterialStateProperty.all<TextStyle>(
                          //     TextStyle(color: Colors.grey),
                          //   ),
                          //   // You can customize the text style to indicate it's disabled
                          // ),
                          child: Shimmer.fromColors(
                            baseColor: Colors.white,
                            highlightColor: Colors.black,

                            child: Text(
                              'send the code',
                              style: (firstEnteredPin == secondEnteredPin)
                                  ? TextStyle(
                                // Enabled text style
                                // Add your desired enabled text style here
                              )
                                  : TextStyle(
                                // Disabled text style
                                // Add your desired disabled text style here
                                color: Colors.grey,
                                // You can customize the text color to indicate it's disabled
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ]
          ),
        ),
      ),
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
