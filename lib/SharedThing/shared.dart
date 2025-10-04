import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'package:shimmer/shimmer.dart';
import 'package:toastification/toastification.dart';
import 'package:untitled5/Screens/login_screen.dart';

 String  MyIP='http://192.168.43.18:8000/api/';
 String IpPhoto='http://192.168.43.18:8000';
Widget defaultTextFormField({
  required TextEditingController controller,
  required TextInputType type,
  required String? Function(String?) validate,
  Function(String)? onFieldSubmitted,
  // Function? f,
  required String label,
  required IconData icon,
  IconData? icon1,
  bool obscure = false,
  //Function? suffixPressed,
  GestureTapCallback? onTap, required TextStyle labelStyle,
}) =>
    TextFormField(
      obscureText: obscure,
      controller: controller,
      keyboardType: type,
      onFieldSubmitted: onFieldSubmitted,
      // onChanged: (v) {
      //   f!(v);
      // },
      validator: validate,
      onTap: onTap,

      // decoration: InputDecoration(
      //     labelText: (label),
      //     prefixIcon: Icon(icon),
      //     // suffixIcon: IconButton(
      //     //     onPressed: () {
      //     //       suffixPressed!();
      //     //     },
      //     //     icon: Icon(icon1)),
      //     border: OutlineInputBorder()),
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide:
          BorderSide(width: 3, color: Color(0xFFFFC107)),
          borderRadius: BorderRadius.circular(20.0), //<-- SEE HERE
        ),
        prefixIcon: Icon(
          icon,
          color: Colors.black,
        ),
        // suffixIcon: IconButton(
        //     onPressed: () {
        //       suffixPressed!();
        //     },
        //     icon: Icon(icon1, color: Color(0xff1c4e7c),)),
        labelText: (label),
        labelStyle: TextStyle(color: Colors.black, fontSize: 18.0),
        focusColor: Color(0xff1c4e7c),
        counterStyle: TextStyle(),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFFFC107), width: 2.0),
        ),
      ),

// keyboardType: TextInputType.phone,
    );
Widget defaultButtom({
  double? width = double.infinity,
  double? height = 50,
  Color? background = const Color(0xFFFFC107),
  required String text,
  required Function? fun,
}) =>
    Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
          color: background, borderRadius: BorderRadius.circular(20)),
      child: TextButton(
        //  style:ButtonStyle(color) ,
        // style: ButtonStyle(backgroundColor:  Color(0xFFd8d5fa)),
          onPressed: () {
            fun!();
          },
          child: Shimmer.fromColors(
            baseColor: Colors.white,
            highlightColor: Colors.black,
            child: Text(
              '$text',
              style: TextStyle(
                  color: Colors.white,
                  fontFamily: "LibreBaskerville",
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
          )),
    );

void navigateTo(context, widget) =>
    Navigator.push(context, MaterialPageRoute(builder: (context) => widget));

void navigateAndFinish(context, widget) => Navigator.pushReplacement(
    context, MaterialPageRoute(builder: (context) => widget));

SnackBar snack({
  Color? color,
  String? text,
}) =>
    SnackBar(
      backgroundColor: color,
      content: Text('$text'),
      duration: const Duration(seconds: 2),
    );

void giveSnack({required Color color, required String text, required context}) {
  final snackBar = SnackBar(
    backgroundColor: color,
    content: Text('$text'),
    duration: Duration(seconds: 2),
  );
  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}

// String access_token = CacheHelper.get(key: 'access_token');
// int id= CacheHelper.get(key: 'id');


Widget Mytext(
        {required String text,
        required bool blue,
        required bool blod,
        required double size}) =>
    Text(
      '$text',
      style: TextStyle(
        color: blue ? Color(0xff1c4e7c) : Color(0xFFd8d5fa),
        fontFamily: "LibreBaskerville",
        fontWeight: blod ? FontWeight.bold : null,
        fontSize: size,
      ),
    );

Widget Mydivider({Color color = const Color(0xffF0EFF5),double width=2}) => Container(
      width: double.infinity,
      height: width,
      color: color,
    );

TextFormFiledForSearch({required TextEditingController controller, context}) =>
    TextFormField(
      cursorColor: MyYello,
      controller: controller,
      keyboardType: TextInputType.text,
      onChanged: (String value) {
        navigateTo(context, LoginScreen());
      },
      validator: (value) {
        if (value!.isEmpty) {
          return 'Search must not be empty';
        }
      },
      decoration: const InputDecoration(
        hintText: 'Find what you want faster',
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 4,
            color: Color(0xFFd8d5fa),
          ),
          borderRadius: BorderRadius.all(Radius.circular(40.0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 4,
            color: Color(0xFFd8d5fa),
          ),
          borderRadius: BorderRadius.all(Radius.circular(40.0)),
        ),
        labelText: 'Search',
        prefixIcon: Icon(
          Icons.search,
          color: Color(0xFF1c4e7c),
        ),
      ),
    );

Widget item1(index, context, model) => Container(
      height: 90,
      width: 100,
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.5), // Shadow color
          spreadRadius: 2, // Spread radius
          blurRadius: 3, // Blur radius
          // offset: Offset(0, 3), // Offset in the x, y direction
        ),
      ], borderRadius: BorderRadius.circular(15), color: Color(0xffF0EFF5)),
      padding: EdgeInsets.all(0.8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: Image(
              image: NetworkImage(
                'http://192.168.43.18:8000${model?[index].imgUrl}',
              ),
              height: 95,
              width: 125,
            ),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Mytext(
              text: '${model?[index].name}', blue: true, blod: true, size: 15),
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('${model?[index].oldPrice}',
                style: const TextStyle(
                    color: Colors.black26,
                    decoration: TextDecoration.lineThrough)),
            SizedBox(
              width: 10,
            ),
            Text('${model?[index].newPrice}',
                style: const TextStyle(
                  color: Color(0xff1c4e7c),
                ))
          ],
        )
      ]),
    );

void showToast(context,String msg,Color color)=> toastification.show(
    alignment: Alignment.center,
    context: context,
    title: Text('$msg',style: TextStyle(color: Colors.white),),
    backgroundColor: color,
    autoCloseDuration: const Duration(seconds: 3),
    icon: Icon(Icons.circle_notifications,color: Colors.white,)
);

Color MyWhite = Color(0xffE0E0E0);
Color MyYello=Color(0xFFFFC107);
Color MyDarkBlack= Color(0xFF303030);

Widget MyLoading()=> Center(
  child: Container(
    width: 200,
    height: 200,

    child: Lottie.asset('assets/images/burger.json',
        fit: BoxFit.cover),
  ),
);
Widget MyLoadingTable()=> Center(
  child: Container(
    width: 200,
    height: 200,
    child: Lottie.asset('assets/images/table.json',
        fit: BoxFit.cover),
  ),
);
Future popUpForLogin(context)=>  showDialog(
  context: context,
  builder: (context) {
    return AlertDialog(
      title: Text(
        ' يتوجب عليك تسجيل دخول',
        textDirection: TextDirection.rtl,
        style: TextStyle(
          color: MyDarkBlack,
          fontWeight: FontWeight.bold,
          fontSize: 25,
        ),
      ),
      actions: [

        TextButton(
          child: Text(
            'اغلاق',
            style: TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        TextButton(
          child: Text(
            'تسجيل دخول',
            style: TextStyle(
              color: MyYello,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          onPressed: () {
            navigateTo(context, LoginScreen());
          },
        ),
        SizedBox(width: 30,),
      ],
    );
  },
);