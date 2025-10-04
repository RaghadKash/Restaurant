// import 'dart:convert';
// import 'package:bloc/bloc.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import 'package:geocoding/geocoding.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:go_router/go_router.dart';
// import 'package:untitled5/Bloc/cubit/ItemsCubit.dart';
// import 'package:untitled5/Bloc/cubit/authCubit.dart';
// import 'package:untitled5/Model/CategoryModel.dart';
// import 'package:untitled5/Screens/MyOrderDetails.dart';
// import 'package:untitled5/Screens/ResetPasswordFprForgotPassword.dart';
// import 'package:untitled5/Screens/detailsFood.dart';
// import 'package:untitled5/Screens/login_screen.dart';
// import 'package:untitled5/Screens/register.dart';
// import 'package:untitled5/SharedThing/shared.dart';
// import 'package:untitled5/Waiter/Screens/LoginWiter.dart';
// import 'package:url_launcher/url_launcher_string.dart';
// import 'Bloc/cubit/CategoryCubit.dart';
// import 'Bloc/cubit/ReservationCubit.dart';
// import 'Delivery/Screen/LoginDelivery.dart';
// import 'Delivery/Screen/OrdersToDelivery.dart';
// import 'Delivery/Screen/detailsOfEachOrder.dart';
// import 'InnerOrder/HomeInnerOrder.dart';
// import 'InnerOrder/route_name.dart';
// import 'InnerOrder/welcome.dart';
// import 'Screens/Cart.dart';
// import 'Screens/CommentsScreen.dart';
// import 'Screens/CommentRow.dart';
// import 'Screens/MyOrders.dart';
// import 'Screens/OrderStatus.dart';
// import 'Screens/PaymentMyFatoorah.dart';
// import 'Screens/ShowLocation.dart';
// import 'Screens/StatusOrderRealtimeTest.dart';
// import 'Screens/addAddres.dart';
// import 'Screens/forgotPasswordScreen.dart';
// import 'Screens/payment_stripe.dart';
// import 'Screens/testnotifictionforwaiter.dart';
// import 'SharedThing/blocObserver.dart';
// import 'SharedThing/cachHelper.dart';
// import 'SharedThing/dio_helper.dart';
// import 'Screens/homeScreen.dart';
// import 'Screens/locationTest.dart';
// import 'Waiter/Screens/HomeWaiter.dart';
// Future<void>firebaseMessagingBackgroundHandler(RemoteMessage message)async{
//   print("######################################### success onBackground ");
//   print(message.data);
//   if (message.data['notificationtype'] != null) {
//     var data = json.decode(message.data['notificationtype']);
//     if (data['offerType'] == 'offer') {
//       print("1");
//       print(message.data);
//
//     }
//     if (data['orderType'] == 'delivery') {
//       print("2");
//
//     }
//     if (data['orderType'] == 'order') {
//       print("3");
//
//     }
//     if (data['orderType'] == 'waiter') {
//       print("4");
//
//     }
//   }
//
//
//
// }
//
// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//
//
//   var  token=await FirebaseMessaging.instance.getToken();
//   print("------------$token----------------");
//   print(token);
//   //  FirebaseMessaging.onMessage.listen((event){
//   //   print("######################################### success onMessage ");
//   //   print(event.data);
//   // }).onError((error){
//   //   print("error");
//   // });
//   //  FirebaseMessaging.onMessageOpenedApp.listen((event){
//   //    print("#################################### success onMessageOpenedApp ");
//   //    print(event.data);
//   //  }).onError((error){
//   //    print("error");
//   //  });
//   FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
//   await DioHelper.init();
//  await CacheHelper.init();
//
//   Bloc.observer = MyBlocObserver();
//   final apiKey = 'ObZ5yNqCBLnnnCVJOES1sWkYxE0Vg7QEZX_RCwBKZeE';
//
//   runApp(MyApp(apiKey: apiKey));
//
// }
//
// class  MyApp extends StatelessWidget {
//   final String apiKey;
//
//   MyApp({Key? key, required this.apiKey}) : super(key: key);
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return  MultiBlocProvider(
//       providers: [
//
//         BlocProvider(create: (BuildContext context) => AuthCubit()),
//         BlocProvider(create: (BuildContext context) => CategoryCubit()..getShowAllProducts()..getCategory()..showAvailableTransportation()..CheckSeting(),
//         ),
//     BlocProvider(create: (BuildContext context) => ReservationCubit()..postShowWaiter())
//
//       ],
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         theme: ThemeData(primaryColor: MyYello,
//            ),
//
//         home:LoginScreen()
//     ),
//     );
//
//   }
//
// }
//
//
import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:untitled5/Bloc/cubit/ItemsCubit.dart';
import 'package:untitled5/Bloc/cubit/authCubit.dart';
import 'package:untitled5/Model/CategoryModel.dart';
import 'package:untitled5/Screens/MyOrderDetails.dart';
import 'package:untitled5/Screens/ResetPasswordFprForgotPassword.dart';
import 'package:untitled5/Screens/detailsFood.dart';
import 'package:untitled5/Screens/login_screen.dart';
import 'package:untitled5/Screens/register.dart';
import 'package:untitled5/SharedThing/shared.dart';
import 'package:untitled5/Waiter/Screens/LoginWiter.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'Bloc/cubit/CategoryCubit.dart';
import 'Bloc/cubit/ReservationCubit.dart';
import 'Delivery/Screen/LoginDelivery.dart';
import 'Delivery/Screen/OrdersToDelivery.dart';
import 'Delivery/Screen/detailsOfEachOrder.dart';
import 'InnerOrder/HomeInnerOrder.dart';
import 'InnerOrder/route_name.dart';
import 'InnerOrder/welcome.dart';
import 'Screens/Cart.dart';
import 'Screens/CommentsScreen.dart';
import 'Screens/CommentRow.dart';
import 'Screens/MyOrders.dart';
import 'Screens/OrderStatus.dart';
import 'Screens/PaymentMyFatoorah.dart';
import 'Screens/ShowLocation.dart';
import 'Screens/StatusOrderRealtimeTest.dart';
import 'Screens/addAddres.dart';
import 'Screens/forgotPasswordScreen.dart';
import 'Screens/payment_stripe.dart';
import 'Screens/testnotifictionforwaiter.dart';
import 'SharedThing/blocObserver.dart';
import 'SharedThing/cachHelper.dart';
import 'SharedThing/dio_helper.dart';
import 'Screens/homeScreen.dart';
import 'Screens/locationTest.dart';
import 'Waiter/Screens/HomeWaiter.dart';

Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("######################################### success onBackground ");
  print(message.data);
  if (message.data['notificationtype'] != null) {
    var data = json.decode(message.data['notificationtype']);
    if (data['offerType'] == 'offer') {
      print("1");
      print(message.data);
    }
    if (data['orderType'] == 'delivery') {
      print("2");
    }
    if (data['orderType'] == 'order') {
      print("3");
    }
    if (data['orderType'] == 'waiter') {
      print("4");
    }
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // Retrieve the Firebase device token
  var token = await FirebaseMessaging.instance.getToken();
  print("------------$token----------------");
  print(token);

  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  await DioHelper.init();
  await CacheHelper.init();

  Bloc.observer = MyBlocObserver();
  final apiKey = 'ObZ5yNqCBLnnnCVJOES1sWkYxE0Vg7QEZX_RCwBKZeE';

  // Pass the token to MyApp
  runApp(MyApp(apiKey: apiKey, token: token));
}

class MyApp extends StatelessWidget {
  final String apiKey;
  final String? token; // Accept the token

  MyApp({Key? key, required this.apiKey, this.token}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (BuildContext context) => AuthCubit()),
        BlocProvider(
          create: (BuildContext context) => CategoryCubit()
            ..getShowAllProducts()
            ..getCategory()
            ..showAvailableTransportation()
            ..CheckSeting(),
        ),
        BlocProvider(create: (BuildContext context) => ReservationCubit()..postShowWaiter())
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: MyYello,
        ),
      //  home:OrderTo(),
       home: LoginDeliveryScreen(token: token), // Pass the token to LoginScreen
      ),
    );
  }
}
