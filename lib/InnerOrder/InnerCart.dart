import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:untitled5/Bloc/cubit/CategoryCubit.dart';
import 'package:untitled5/Bloc/states/CategoryStates.dart';
import 'package:untitled5/Model/ShowOfferDetails.dart';
import 'package:untitled5/Screens/ChooseLocation.dart';
import 'package:untitled5/Screens/detailsFood.dart';
import 'package:untitled5/Screens/homeScreen.dart';
import 'package:untitled5/SharedThing/shared.dart';
import '../Model/detailsProductModel.dart';
import 'HomeInnerOrder.dart';

class CartInnerScreen extends StatefulWidget {

  final List<DetailsProductModel> cartItems;
  final List<ShowOfferDetails> cartOfferItems;
  List<Map<String, dynamic>> cartData = [];
  List<Map<String, dynamic>> cartOfferData = [];
  CartInnerScreen({required this.cartItems,required this.cartOfferItems});

  @override
  _CartInnerScreenState createState() => _CartInnerScreenState();
}

class _CartInnerScreenState extends State<CartInnerScreen> {
  bool offerAdded = false; // State to track if offer is added
  TextEditingController _notesController = TextEditingController();
  void _showNotesDialog(BuildContext context) {
    // showDialog(
    //   context: context,
    //   builder: (BuildContext context) {
    //     return AlertDialog(
    //
    //       title: Text('إضافة ملاحظات', textDirection: TextDirection.rtl,style: TextStyle(
    //         color: MyDarkBlack,
    //         fontWeight: FontWeight.bold,
    //         fontSize: 25,),),
    //       content: TextFormField(
    //         cursorColor: MyYello,
    //         controller: _notesController,
    //         decoration: InputDecoration(
    //           enabledBorder: OutlineInputBorder(
    //             borderSide: BorderSide(width: 3, color: MyYello),
    //             borderRadius: BorderRadius.circular(20.0),
    //           ),
    //           labelText: " ملاحظة",
    //           labelStyle: TextStyle(color: Colors.grey, fontSize: 18.0),
    //           focusColor: Color(0xff1c4e7c),
    //           counterStyle: TextStyle(),
    //           focusedBorder: OutlineInputBorder(
    //             borderSide: BorderSide(color: MyYello, width: 2.0),
    //           ),
    //         ),
    //       ),
    //       actions: [
    //         TextButton(
    //           child: Text('إغلاق', style: TextStyle(color: MyDarkBlack,
    //             fontWeight: FontWeight.bold,
    //             fontSize: 15,),),
    //           onPressed: () {
    //             CategoryCubit.get(context).sendOrder(
    //                 cartData: widget.cartData,
    //                 cartOfferData: widget.cartOfferData,
    //                 tableNum: CategoryCubit.get(context).nextCategory??0
    //
    //               // notes: _notesController.text,
    //
    //             );
    //             CategoryCubit.get(context).clearCart();
    //
    //             //  _selectedTransportId = 0;
    //             showToast(context,"تم الطلب بنجاح",Colors.green);
    //             CategoryCubit.get(context).postShowProducts(id: 1);
    //             navigateTo(context,HomeInnerOrderScreen());
    //             // Navigator.of(context).pop();
    //           },
    //         ),
    //         SizedBox(width: 10),
    //         TextButton(
    //           child: Text('إضافة', style: TextStyle(color: MyDarkBlack,
    //             fontWeight: FontWeight.bold,
    //             fontSize: 15,),),
    //           onPressed: ()
    //           {
    //             print("ggggggggggggggg${widget.cartData}",);
    //             CategoryCubit.get(context).sendOrder(
    //               cartData: widget.cartData,
    //               cartOfferData: widget.cartOfferData,
    //               tableNum: CategoryCubit.get(context).nextCategory??0,
    //               notes: _notesController.text,
    //
    //             );
    //             print("rrrrrrrrrrrrrrr${_notesController.text}");
    //             _notesController.clear();
    //             CategoryCubit.get(context).clearCart();
    //             showToast(context,"تم الطلب بنجاح",Colors.green);
    //             CategoryCubit.get(context).postShowProducts(id: 1);
    //             navigateTo(context,HomeInnerOrderScreen());
    //             // Navigator.of(context).pop();
    //
    //           },
    //         ),
    //       ],
    //     );
    //   },
    // );
  }
  void sendCartItems(List<DetailsProductModel> cartItems,List<ShowOfferDetails>cartOfferItems) async {
    List<Map<String, dynamic>> cartData = [];
    List<Map<String, dynamic>> cartOfferData = [];

    for (int i = 0; i < cartItems.length; i++) {
      int existingIndex = cartData.indexWhere(
            (item) => item['product_name'] == cartItems[i].data?.productName,
      );

      if (existingIndex != -1) {
        cartData[existingIndex]['amount'] += 1;
      } else {
        Map<String, dynamic> itemData = {
          'product_name': cartItems[i].data?.productName,
          'amount': 1,
          'price_per_one': cartItems[i].data?.price,
        };

        cartData.add(itemData);
      }
    }
    for (int i = 0; i < cartOfferItems.length; i++) {
      int existingIndex = cartOfferData.indexWhere(
            (item) => item['offer_id'] == cartOfferItems[i].idOffer,
      );

      if (existingIndex != -1) {
        cartOfferData[existingIndex]['amount'] += 1;
      } else {
        Map<String, dynamic> itemOfferData = {
          'offer_id': cartOfferItems[i].idOffer,
          'amount': 1,
          // 'price_per_one': cartItems[i].data?.price,
        };

        cartOfferData.add(itemOfferData);
      }
    }
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(

          title: Text('إضافة ملاحظات', textDirection: TextDirection.rtl,style: TextStyle(
            color: MyDarkBlack,
            fontWeight: FontWeight.bold,
            fontSize: 25,),),
          content: TextFormField(
            cursorColor: MyYello,
            controller: _notesController,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(width: 3, color: MyYello),
                borderRadius: BorderRadius.circular(20.0),
              ),
              labelText: " ملاحظة",
              labelStyle: TextStyle(color: Colors.grey, fontSize: 18.0),
              focusColor: Color(0xff1c4e7c),
              counterStyle: TextStyle(),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: MyYello, width: 2.0),
              ),
            ),
          ),
          actions: [
            TextButton(
              child: Text('إغلاق', style: TextStyle(color: MyDarkBlack,
                fontWeight: FontWeight.bold,
                fontSize: 15,),),
              onPressed: () {
                CategoryCubit.get(context).sendOrder(
                    cartData: cartData,
                    cartOfferData: cartOfferData,
                    tableNum: CategoryCubit.get(context).nextCategory??0

                  // notes: _notesController.text,

                );
                CategoryCubit.get(context).clearCart();

                //  _selectedTransportId = 0;
                showToast(context,"تم الطلب بنجاح",Colors.green);
                CategoryCubit.get(context).postShowProducts(id: 1);
                navigateTo(context,HomeInnerOrderScreen());
                // Navigator.of(context).pop();
              },
            ),
            SizedBox(width: 10),
            TextButton(
              child: Text('إضافة', style: TextStyle(color: MyDarkBlack,
                fontWeight: FontWeight.bold,
                fontSize: 15,),),
              onPressed: ()
              {

                CategoryCubit.get(context).sendOrder(
                  cartData: cartData,
                  cartOfferData: cartOfferData,
                  tableNum: CategoryCubit.get(context).nextCategory??0,
                  notes: _notesController.text,

                );
                print("rrrrrrrrrrrrrrr${_notesController.text}");
                _notesController.clear();
               // CategoryCubit.get(context).clearCart();
                showToast(context,"تم الطلب بنجاح",Colors.green);
                CategoryCubit.get(context).postShowProducts(id: 1);
                navigateTo(context,HomeInnerOrderScreen());
                // Navigator.of(context).pop();

              },
            ),
          ],
        );
      },
    );
    // _showNotesDialog(context);
    //CategoryCubit.get(context).sendOrder(cartData: cartData, tableNum: 1);
    print("Cart Data: ${cartData}");
    print("Cart offer Data: ${cartOfferData}");
    // navigateTo(context, ChooseLocation(cartData,cartOfferData));
    // print(cartData.length);
  }

  @override
  Widget build(BuildContext context) {

    return BlocConsumer<CategoryCubit, CategoryStates>(
      listener: (context, state) {},
      builder: (context, state) => Scaffold(
        backgroundColor: Color(0xFF212121),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () {
                        CategoryCubit.get(context).postShowProducts(id: 1);
                        navigateTo(context, HomeInnerOrderScreen());
                      },
                      icon: Icon(Icons.arrow_back, color: MyWhite, size: 30),
                    ),
                    Spacer(),
                    Shimmer.fromColors(
                      baseColor: Colors.white,
                      highlightColor: Color(0xFFFFC107),
                      child: IconButton(
                        onPressed: () {
                          // setState(() {
                          //   offerAdded ==true;
                          // });


                        },
                        icon: Icon(Icons.shopping_cart, color: MyWhite, size: 30),
                      ),
                    ),
                    Text(
                      "سلتي",
                      style: TextStyle(
                        fontFamily: "LibreBaskerville",
                        color: MyWhite,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30,),

                Expanded(
                  child: ListView.separated(
                    itemBuilder: (context, index) => item(index, context),
                    separatorBuilder: (context, index) {
                      bool isDuplicate = index < widget.cartItems.length - 1 &&
                          widget.cartItems[index].data?.productName ==
                              widget.cartItems[index + 1].data?.productName;

                      double separatorHeight = isDuplicate ? 0 : 15;
                      return SizedBox(height: separatorHeight);
                    },
                    itemCount: widget.cartItems.length,
                  ),
                ), Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(Icons.local_offer,color: MyYello,),
                    Text(
                      "العروض التي تم طلبها",
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: MyWhite,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                  ],
                ),
                SizedBox(height: 10,)
                ,
                Expanded(
                  // height: 100,
                  child:ListView.separated(
                      itemBuilder: (context, index) =>
                          itemOffer(context, index),
                      separatorBuilder: (context, index) {
                        bool isDuplicate = index < widget.cartOfferItems.length - 1 &&
                            widget.cartOfferItems[index].idOffer ==
                                widget.cartOfferItems[index + 1].idOffer;

                        double separatorHeight = isDuplicate ? 0 : 15;
                        return SizedBox(height: separatorHeight);
                      },
                      itemCount: widget.cartOfferItems.length),
                )
                ,
                Column(
                  children: [
                    InkWell(
                      onTap: () {
                        CategoryCubit.get(context).postShowProducts(id: 1);
                        navigateTo(context, HomeInnerOrderScreen());
                      },
                      child: Container(
                        height: 60,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "اضافة المزيد +",
                              style: TextStyle(
                                fontFamily: "LibreBaskerville",
                                color: MyWhite,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      color: Colors.black26,
                      height: 5,
                      width: double.infinity,
                    ),
                    Container(
                      height: 60,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "   السعر الاجمالي :${CategoryCubit.get(context).totalPrice+CategoryCubit.get(context).totalOfferPrice} ل.س ",
                            style: TextStyle(
                              color: MyWhite,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
                defaultButtom(
                  text: "اطلب الان",
                  fun: () {
                    sendCartItems(widget.cartItems,widget.cartOfferItems);
                    print('xxxxxxxxxxxx${widget.cartItems.length},anddddddddd${widget.cartOfferItems.length}');
                    if (widget.cartItems.isNotEmpty||widget.cartOfferItems.isNotEmpty){
                      print("xxxxxxx");
                      // _showNotesDialog(context);
                    }
                    // {
                    //   showDialog(
                    //     context: context,
                    //     builder: (context) {
                    //       return AlertDialog(
                    //         title: Text(
                    //           'اختر خدمة التوصيل',
                    //           textDirection: TextDirection.rtl,
                    //           style: TextStyle(
                    //             color: MyDarkBlack,
                    //             fontWeight: FontWeight.bold,
                    //             fontSize: 25,
                    //           ),
                    //         ),
                    //
                    //         actions: [
                    //           TextButton(
                    //             child: Text(
                    //               'متابعة',
                    //               style: TextStyle(
                    //                 color: MyYello,
                    //                 fontWeight: FontWeight.bold,
                    //                 fontSize: 15,
                    //               ),
                    //             ),
                    //             onPressed: () {
                    //               Navigator.of(context).pop();
                    //               CategoryCubit.get(context).showAddresses();
                    //               sendCartItems(widget.cartItems,widget.cartOfferItems);
                    //             },
                    //           ),
                    //           // SizedBox(width: 30,),
                    //           // TextButton(
                    //           //   child: Text(
                    //           //     'لا',
                    //           //     style: TextStyle(
                    //           //       color: Colors.grey,
                    //           //       fontWeight: FontWeight.bold,
                    //           //       fontSize: 15,
                    //           //     ),
                    //           //   ),
                    //           //   onPressed: () {
                    //           //     Navigator.of(context).pop();
                    //           //   },
                    //           // ),
                    //         ],
                    //       );
                    //     },
                    //   );
                    // }
                  },
                ),
                SizedBox(height: 10,)
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget item(index, context) {
    int itemCount = 0;
    for (int i = 0; i < widget.cartItems.length; i++) {
      if (widget.cartItems[i].data?.productName == widget.cartItems[index].data?.productName) {
        itemCount++;
      }
    }

    bool isDuplicate = itemCount > 1;

    if (isDuplicate) {
      int firstIndex = widget.cartItems.indexWhere((item) => item.data?.productName == widget.cartItems[index].data?.productName);
      if (index != firstIndex) {
        return SizedBox.shrink();
      }
    }

    return Padding(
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
                    backgroundImage: NetworkImage('$IpPhoto${widget.cartItems[index].data?.productPath}'),
                    radius: 40,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "${widget.cartItems[index].data?.productName}",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 20,),
                      Text(
                        "${widget.cartItems[index].data?.price}ل.س  ",
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "X$itemCount",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      CategoryCubit.get(context).RemoveItemFromCart(index);
                    },
                    icon: Icon(Icons.delete_forever, color: Colors.red, size: 30),
                  ),
                ],


              ),
            ),
          ),
        ],
      ),
    );}
  Widget itemOffer(context, index){
    int itemOfferCount = 0;
    for (int i = 0; i < widget.cartOfferItems.length; i++) {
      if (widget.cartOfferItems[i].idOffer == widget.cartOfferItems[index].idOffer) {
        itemOfferCount++;
      }
    }

    bool isDuplicate = itemOfferCount > 1;

    if (isDuplicate) {
      int firstIndex = widget.cartOfferItems.indexWhere((item) => item.idOffer == widget.cartOfferItems[index].idOffer);
      if (index != firstIndex) {
        return SizedBox.shrink();
      }
    }
    return Padding(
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
                    backgroundImage: AssetImage('assets/images/offer.jpg'),
                    radius: 40,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          Shimmer.fromColors(
                            baseColor: Colors.black,
                            highlightColor: Color(0xFFFFC107),
                            child: Text(
                              "${widget.cartOfferItems[index].nameOffer}",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [


                          Text(
                            "${widget.cartOfferItems[index].totalPrice}",
                            style: TextStyle(
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),),
                          Text(
                            ":سعر العرض ",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),

                    ],
                  ),
                  Text(
                    "X$itemOfferCount",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  IconButton(
                    onPressed: () {

                      CategoryCubit.get(context).RemoveOfferItemFromCart(index);
                    },
                    icon: Icon(Icons.delete_forever, color: Colors.red, size: 30),
                  ),


                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 15,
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
    );
  }


}
