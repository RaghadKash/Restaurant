// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:lottie/lottie.dart';
// import 'package:untitled5/Screens/Cart.dart';
// import 'package:untitled5/Screens/homeScreen.dart';
// import 'package:untitled5/Screens/route_name.dart';
//
// import '../Bloc/cubit/CategoryCubit.dart';
// import '../SharedThing/shared.dart';
// import '../delivery/OrdersToDelivery.dart';
//
//
//
// class MyHomePage extends StatefulWidget {
//
//  // late final Map<String, String> queryParams;
//   //{required this.queryParams}
//    final int? next;
//
//   const MyHomePage({Key? key, this.next}) : super(key: key);
//
//   @override
//   _MyHomePageState createState() => _MyHomePageState();
// }
//
// class _MyHomePageState extends State<MyHomePage> with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _animation;
//
//   double _size = 200.0;
//
//   String decodeBase64(String encoded) {
//     var bytes = base64Decode(encoded);
//     var decodedStr = utf8.decode(bytes);
//     return decodedStr;
//   }
//   @override
//   void initState() {
//     super.initState();
//     print('The value of "next" from query string: ${widget.next}');
//     _controller = AnimationController(
//       duration: const Duration(seconds: 1),
//       vsync: this,
//     );
//
//     //   _animation = Tween<double>(begin: 200.0, end: 300.0).animate(_controller)
//     //     ..addStatusListener((status) {
//     //       if (status == AnimationStatus.completed) {
//     //         _controller.reverse();
//     //       } else if (status == AnimationStatus.dismissed) {
//     //         _controller.forward();
//     //       }
//     //     });
//     //   _controller.forward();
//     // }
//
//     @override
//     void dispose() {
//       _controller.dispose();
//       super.dispose();
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     var cubit = CategoryCubit.get(context);
//     cubit.nextCategory= widget.next;
//     //print('Theeeeeeeeeeeeeee : ${cubit.nextCategory}');
//     return Scaffold(
//       backgroundColor:  Colors.white,
//       body:
//       Column(
//
//         children: [
//
//           SizedBox(height: 150,),
//           Center(
//             child:
//             Lottie.asset('assets/images/food.json',
//                 fit: BoxFit.cover),
//
//           )
//             ,// AnimatedBuilder(
//             //   animation: _animation,
//             //   builder: (BuildContext context, Widget? child) {
//             //     return GestureDetector(
//             //       child: Container(
//             //         width: 200,
//             //         height: 200,
//             //         child: Stack(
//             //           alignment: Alignment.center,
//             //           children: [
//             //             Transform.scale(
//             //               scale: _animation.value / 85.0, // تحجيم الصورة بناءً على قيمة الانميشن
//             //               child:
//             //               // CircleAvatar(
//             //               //   radius: 50,
//             //               //   backgroundImage:
//             //               Lottie.asset('assets/images/food.json',
//             //                   fit: BoxFit.cover),
//             //              // ),
//             //               //),
//             //             ),
//             //           ],
//             //         ),
//             //       ),
//             //     );
//             //   },
//             // ),
//           //),
//           SizedBox(height: 150,),
//           // Column(
//           //     children: [
//           //
//           //       Container(
//           //         height: 40,
//           //
//           //         decoration: BoxDecoration(
//           //           color: Color(0xFFFFC107),
//           //           borderRadius: BorderRadius.circular(13.0),
//           //         ),
//           //         child: //RichText(
//           //         //text: TextSpan(
//           //
//           //         // Padding(
//           //         //   padding: const EdgeInsets.all(8.0),
//           //         //   child: Text('${cubit.nextCategory}', style: TextStyle(
//           //         //       fontSize: 18),
//           //         //   ),
//           //         // ),
//           //       ),
//           //     ],
//           // ),
//           SizedBox(height: 30,),
//     //       Container(
//     //         width: 200,
//     //         height:70,
//     //         decoration: BoxDecoration(
//     //           color: Color(0xFFFFC107),
//     //           borderRadius: BorderRadius.circular(8.0),
//     //         ),
//     //         child: TextButton(
//     //
//     //          ///send queryParameters
//     //           onPressed: () {
//     //             navigateTo(context, OrdersToDelivery());
//     //            // navigateTo(context, recervationScreen());
//     //            // navigateTo(context, HomeScreen());
//     //             // context.goNamed(RouteNames.LocationTable);
//     //             // showDialog(
//     //             //   context: context,
//     //             //   builder: (context) {
//     //             //     return AlertDialog(
//     //             //       title: Text('خدمة التوصيل',textDirection: TextDirection.rtl,style: TextStyle(color: MyDarkBlack,fontWeight: FontWeight.bold,fontSize: 25,)),
//     //             //       content: Text('هل تحتاج الى خدمة توصيل؟${cubit.nextCategory}',textDirection: TextDirection.rtl,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 15)),
//     //             //       actions: [
//     //             //
//     //             //         TextButton(
//     //             //           child: Text('نعم', style: TextStyle(color: MyYello,
//     //             //             fontWeight: FontWeight.bold,
//     //             //             fontSize: 15,),),
//     //             //           onPressed: () {
//     //             //             //Navigator.of(context).pop();
//     //             //             navigateTo(context, CartScreen(cartItems: [],));
//     //             //           },
//     //             //         ),
//     //             //         SizedBox(width: 30,),
//     //             //         TextButton(
//     //             //           child: Text('لا', style: TextStyle(color: Colors.grey,
//     //             //             fontWeight: FontWeight.bold,
//     //             //             fontSize: 15,),),
//     //             //           onPressed: () {
//     //             //             Navigator.of(context).pop();
//     //             //           },
//     //             //         ),
//     //             //       ],
//     //             //     );
//     //             //   },
//     //             // );
//     //
//     //            //  print('The value of "next" from query string: ${cubit.next}');
//     //            // context.goNamed(RouteNames.homeScreen,
//     //            //      queryParameters: {'name':' ${cubit.next}'}
//     //            // );
//     //             //navigateTo(context, HomeScreen);
//     //           },
//     //
//     //           child: Text(
//     //             'اختر طعامك المفضل من مطعنا'
//     //             'Super Star'
//     //                 ' ',
//     //
//     //             style: TextStyle(
//     //                 fontSize: 15,color: Colors.black
//     //             ),
//     //           ),
//     //
//     //         ),
//     //       ),
//     //
//     //     ],
//     //   ),
//     //
//     //
//     //   // ],
//     //   //),
//     // );
//     ]));
//
//   }
// }
//
//

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:untitled5/Bloc/cubit/CategoryCubit.dart';
import 'package:untitled5/InnerOrder/HomeInnerOrder.dart';
import 'package:untitled5/Screens/login_screen.dart';
import 'package:untitled5/SharedThing/shared.dart';




class MyHomePage extends StatefulWidget {
  final int? next;

  const MyHomePage({Key? key, this.next}) : super(key: key);
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override


  Widget build(BuildContext context) {
    CategoryCubit.get(context).nextCategory= widget.next;
    return Scaffold(
      backgroundColor: Colors.white, // Background orange color
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 70.0,top: 10),
                child: Row(
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text("سناك  سوبر ستار ", style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        )),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: CircleAvatar(
                        backgroundImage: AssetImage('assets/images/img.png'),
                        radius: 40,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Shimmer.fromColors(
                      baseColor:Color(0xFFFFC107),
                      highlightColor: Colors.black,
                      child: Text(
                        'Super Star',
                        style: TextStyle(
                            color: Colors.white,
                            fontFamily: "LibreBaskerville",
                            fontSize: 50,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Image.asset(
                      'assets/images/ff.png', // Replace with the path to your image
                      height: 200,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Choose Your Favorite Food",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 18),
                    Text(
                      "مرحبا بك في تطبيقنا",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black54,
                      ),
                    ), Text(
                      ".. تصفح .. اطلب \n.."
                          "واستمتع بتجربة طعام فريدة مع كل طلب",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: [
              //     CircleAvatar(
              //       radius: 5,
              //       backgroundColor: Colors.black,
              //     ),
              //     SizedBox(width: 5),
              //     CircleAvatar(
              //       radius: 5,
              //       backgroundColor: Colors.black12,
              //     ),
              //     SizedBox(width: 5),
              //     CircleAvatar(
              //       radius: 5,
              //       backgroundColor: Colors.black12,
              //     ),
              //   ],
              // ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  navigateTo(context,HomeInnerOrderScreen());
                },
                style: ElevatedButton.styleFrom(
                  shape: CircleBorder(),
                  padding: EdgeInsets.all(20),
                  backgroundColor:  Colors.black, // Button color
                ),
                child: Icon(Icons.arrow_forward, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
