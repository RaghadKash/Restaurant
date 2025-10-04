import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:untitled5/Bloc/cubit/CategoryCubit.dart';
import 'package:untitled5/Bloc/states/CategoryStates.dart';
import 'package:untitled5/Model/ShowOfferDetails.dart';

import '../SharedThing/cachHelper.dart';
import '../SharedThing/shared.dart';
import 'Cart.dart';

class ShowDetailsOfOffer extends StatefulWidget {
   ShowDetailsOfOffer({super.key});

  @override
  State<ShowDetailsOfOffer> createState() => _ShowDetailsOfOfferState();
}

class _ShowDetailsOfOfferState extends State<ShowDetailsOfOffer> {
  int totalOfferPrice = 0;

  int counterOfOffer=0;

  @override
  Widget build(BuildContext context) {
    return  BlocConsumer<CategoryCubit, CategoryStates>(

      listener: ( context, state) {  },
      builder: ( context, state) =>
          Scaffold(
            backgroundColor: MyDarkBlack,
            body: ConditionalBuilder(
              condition: CategoryCubit.get(context).showOfferDetails!=null,
    builder: (context) {
    return
    SingleChildScrollView(
                child: Column(
                    children: [
                      Stack(
                        children: [
                          ClipPath(
                            child: Container(
                              decoration: BoxDecoration(
                                color:  Colors.black,


                              ),

                              width: MediaQuery
                                  .of(context)
                                  .size
                                  .width,
                              height: 220,),
                            clipper: CustomClipPath(),

                          ),
                          ClipPath(
                            child: Container(
                              child: Image(
                                image: AssetImage('assets/images/offer.jpg'),
                                fit: BoxFit.cover,
                              ),

                              width: MediaQuery
                                  .of(context)
                                  .size
                                  .width,
                              height: 200,),
                            clipper: CustomClipPath(),

                          ),

                        ],

                      ),

                      SingleChildScrollView(


                          child: Column(
                            children: [
                                    Shimmer.fromColors(
                                      baseColor: MyWhite,
                                      highlightColor: MyYello,
                                      child:Text('${CategoryCubit.get(context).showOfferDetails?.nameOffer}',  style: TextStyle(

                                color: Colors.black,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),),),
                              Container(
                                height: 250,
                                child: ListView.separated(
                                    itemBuilder: (context, index) =>
                                        itemOffer(context, index),
                                    separatorBuilder:  (context, index) {


                                      return SizedBox(height: 10);
                                    },
                                    itemCount:CategoryCubit.get(context).showOfferDetails!.orderItem!.length),
                              ),
                              Column(

                                children: [
              SizedBox(height: 40,),
                                  Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Text(" ${CategoryCubit.get(context).showOfferDetails!.totalPrice}",style: TextStyle(color: Color(0xFFFFC107),fontWeight: FontWeight.bold,fontSize: 15,fontFamily: "LibreBaskerville"),),
                                        Text(":سعر العرض  ",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20,fontFamily: "LibreBaskerville"),),

                                      ]
                                  ), SizedBox(height: 10,),
                                  Container(
                                    color: Colors.black26,
                                    height: 5,
                                    width: double.infinity,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                       // SizedBox(width: 40,),
                                        Container(
                                          width: 30,
                                          height: 30,
                                          decoration: BoxDecoration(
                                              color: Colors.white
                                              ,
                                              borderRadius: BorderRadius.circular(5)
                                          ),
                                          child: Center(
                                            child: IconButton(
                                              alignment: Alignment.center,
                                              icon: Icon(

                                                Icons.remove,
                                                color: Color(0xFFFFC107),
                                                size: 20,

                                              ),
                                              onPressed: () {
                                                setState(() {
                                                  if(counterOfOffer>0){
                                                    totalOfferPrice -= CategoryCubit.get(context).showOfferDetails?.totalPrice!??0;

                                                    counterOfOffer--;}
                                                });
                                              },
                                            ),
                                          ),
                                        ) ,
                                        Text("  $counterOfOffer  ",style: TextStyle(fontSize:20,color: Color(0xFFFFC107),),),
                                        Container(
                                          //alignment: Alignment.center,
                                          width: 30,
                                          height: 30,
                                          decoration: BoxDecoration(
                                              color: Colors.white
                                              ,
                                              borderRadius: BorderRadius.circular(5)
                                          ),
                                          child: Center(
                                            child: IconButton(
                                                alignment: Alignment.center,
                                                icon: Icon(
                                                  Icons.add,
                                                  color: Color(0xFFFFC107),
                                                  size: 20,
                                                ),
                                                onPressed: () {
                                                  setState(() {
                                                    totalOfferPrice +=  CategoryCubit.get(context).showOfferDetails?.totalPrice!??0;
                                                    counterOfOffer++;
                                                  });
                                                }
                                            ),
                                          ),
                                        ) ,
                                        Spacer(),
                                        Text(" $totalOfferPrice",style: TextStyle(color: Color(0xFFFFC107),fontWeight: FontWeight.bold,fontSize: 15,fontFamily: "LibreBaskerville"),),
                                        Text(":السعر الكلي  ",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20,fontFamily: "LibreBaskerville"),),

                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 10,),
                                  Container(
                                    color: Colors.black26,
                                    height: 5,
                                    width: double.infinity,
                                  ),
                                  SizedBox(height: 10,),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(" ${CategoryCubit.get(context).showOfferDetails!.endDatetime}",style: TextStyle(color: Color(0xFFFFC107),fontWeight: FontWeight.bold,fontSize: 15,fontFamily: "LibreBaskerville"),),
                                      Text(": تاريخ اننتهاء العرض  ",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20,fontFamily: "LibreBaskerville"),),

                                     ]
                                  ),
                                  SizedBox(height: 10,),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: defaultButtom(text: "اضف الى السلة ", fun: (){
                                      if(CacheHelper.get(key: "tokenUser")==null)
                                      {
                                        popUpForLogin(context);
                                      }
                                      else
    if(counterOfOffer>0){
    for (int i = 0; i < counterOfOffer; i++) {
ShowOfferDetails offer=ShowOfferDetails(
  idOffer: CategoryCubit.get(context).showOfferDetails!.idOffer,
  nameOffer: CategoryCubit.get(context).showOfferDetails!.nameOffer,
  totalPrice: CategoryCubit.get(context).showOfferDetails!.totalPrice,
) ;
CategoryCubit.get(context).addOfferToCart(offer);
navigateTo(context, CartScreen(cartItems: CategoryCubit.get(context).cartItems,cartOfferItems: CategoryCubit.get(context).cartOfferItems,));
    }}
                                    }

                                    ),
                                  ),
                                  SizedBox(height: 10,),
                                ],
                              ),
                            ],

                          )),

                    ]
                ),
              );
 },  fallback: (context) {
              return MyLoading();
            },
            ),
          ),
    );
  }

  Widget itemOffer(context, index){
    return InkWell(
      onTap: (){
        // navigateTo(context, ShowDetailsOfOffer());
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 335,
              height: 105,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Color(0xFFFFC107),
              ),
            ),
            Container(
              width: 330,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: MyWhite,
              ),
              child: Padding(
                padding: const EdgeInsets.all(2.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CircleAvatar(
                      backgroundImage:NetworkImage('$IpPhoto${CategoryCubit.get(context).showOfferDetails!.orderItem![index].photo}'),
                      radius: 40,
                    ),
                    Text(
                      "${CategoryCubit.get(context).showOfferDetails!.orderItem![index].name} ",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text("x${CategoryCubit.get(context).showOfferDetails!.orderItem![index].amount}", style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),)


                  ],
                ),
              ),
            ),
            Positioned(
              top: 0,
              right: 27,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2), // تقليل الحواف
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(10), // تقليل نصف القطر للزاوية
                    bottomLeft: Radius.circular(10),
                  ),
                  color: Colors.red,
                ),
                child: Text(
                  "عرض",
                  style: TextStyle(color: Colors.white, fontSize: 12), // تقليل حجم النص
                ),
              ),
            ),
          ],
        ),
      ),
    );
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