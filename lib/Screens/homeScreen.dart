import 'dart:convert';
import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:untitled5/Bloc/cubit/CategoryCubit.dart';
import 'package:untitled5/Bloc/states/CategoryStates.dart';
import 'package:untitled5/Screens/MainItemWidget.dart';
import 'package:untitled5/Screens/MyOrders.dart';
import 'package:untitled5/Screens/SearchScreen.dart';
import 'package:untitled5/Screens/ShowAvailableOfferScreen.dart';
import 'package:untitled5/Screens/ShowDetailsOfOffer.dart';
import 'package:untitled5/Screens/ShowLocation.dart';
import 'package:untitled5/Screens/detailsFood.dart';
import 'package:untitled5/Screens/register.dart';
import 'package:untitled5/SharedThing/shared.dart';

import '../SharedThing/cachHelper.dart';
import 'MainItemAllWidget.dart';
import 'MyOrderDetails.dart';
import 'ShowuserReservation.dart';
import 'login_screen.dart';
class HomeScreen extends StatefulWidget {

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>with SingleTickerProviderStateMixin {
  late TabController _tabController;


  getInit()async{
    RemoteMessage? initialMessage=await FirebaseMessaging.instance.getInitialMessage();

    if (initialMessage?.data['notificationtype'] != null) {
      var data = json.decode(initialMessage?.data['notificationtype']);
      if (data['offerType'] == 'offer') {
        print("xxxxxxxxxxxxxxx$data['OfferId']");
        CategoryCubit.get(context).postShowOfferDetails(id:data['OfferId']);
        CategoryCubit.get(context).postShowAvailableOffer();
        navigateTo(context, ShowDetailsOfOffer());
        print(initialMessage?.data);

      }
      if (data['orderType'] == 'order') {

        CategoryCubit.get(context).postShowDetailsOfMyOrder(id:data['OrderId']);
        navigateTo(context, MyorderDetails());

      }

    }
  }
  @override
  void initState() {
    //when app is terminated
   getInit();
    //when app is opened
    FirebaseMessaging.onMessage.listen((message){
print("hhhhhhhhhh");
      if (message.data['notificationtype'] != null) {
        var data = json.decode(message.data['notificationtype']);
        if (data['offerType'] == 'offer') {
          CategoryCubit.get(context).postShowOfferDetails(id:data['OfferId']);
          CategoryCubit.get(context).postShowAvailableOffer();
          showToast(context, "في عرض جديد نزل روح لحقو ", MyYello);
        }
        if (data['orderType'] == 'order') {
          print(message.data);
          showToast(context, "${data['OrderId']}   تم تجهيز طلبيتك رقم ", MyYello);
          CategoryCubit.get(context).postShowDetailsOfMyOrder(id:data['OrderId']);

        }

      }

    }).onError((error){
      print("error");
    });
    //when app in background
    FirebaseMessaging.onMessageOpenedApp.listen((message){

       print("#################################### success onMessageOpenedApp ");
      // print(message.data);
      if (message.data['notificationtype'] != null) {
        var data = json.decode(message.data['notificationtype']);
        if (data['offerType'] == 'offer') {
          print("xxxxxxxxxxxxxxx$data['OfferId']");
          CategoryCubit.get(context).postShowAvailableOffer();
          CategoryCubit.get(context).postShowOfferDetails(id:data['OfferId']);
          navigateTo(context, ShowDetailsOfOffer());

          print(message.data);
        }
        // if (data['orderType'] == 'delivery') {
        //  print("hiiiiiiiiiiiiiii delivery when i click");
        //
        // }
        if (data['orderType'] == 'order') {
          CategoryCubit.get(context).postShowDetailsOfMyOrder(id:data['OrderId']);
          navigateTo(context, MyorderDetails());

        }
        // if (data['orderType'] == 'waiter') {
        //   print("hiiiiiiiiiiiiiii waiter when i click");
        //
        // }
      }
      print(message.data);
    }).onError((error){
      print("error");
    });
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {


    return  BlocConsumer<CategoryCubit, CategoryStates>(
        listener: ( context, state) {
          if (state is SuccessGetCategoryState) {

            CategoryCubit.get(context).postShowProducts(id: 1);
          }

        },
        builder: ( context, state) =>
      Scaffold(
        endDrawer: Drawer(
        backgroundColor: MyWhite,
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
        DrawerHeader(
        decoration: BoxDecoration(
          color: MyYello.withOpacity(0.9),
          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40),bottomRight: Radius.circular(40),)

        ),
        child: Row(

          children: [
            CircleAvatar(
              backgroundImage: AssetImage(
                  'assets/images/img.png'),
              radius: 40,
            ),SizedBox(width: 10,),
            Text(
              'Super Star',

              style: TextStyle(
                  fontFamily: "LibreBaskerville",
                color: MyDarkBlack,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),
          ],
        ),
      ),
        if(CacheHelper.get(key: "tokenUser")==null)ListTile(
          leading: Icon(Icons.login,
          color: MyYello,),
          trailing: Text('تسجيل دخول',style: TextStyle(

            color: MyDarkBlack,
            fontSize: 20,
          ),),
          onTap: () {
            navigateTo(context, LoginScreen());
          },
        )else   ListTile(
          leading: Icon(Icons.logout,color: MyYello,),
          trailing: Text('تسجيل خروج',style: TextStyle(
          color: MyDarkBlack,

          fontSize: 20,
          ),),
          onTap: () {
        CacheHelper.clearData();
        setState(() {

        });
        print('yyyyyyyyyyy${CacheHelper.get(key: "tokenUser")}');
          },
          ),

            Mydivider(color: Colors.white),
            // ListTile(
            //   leading: Icon(Icons.shopping_cart_rounded,color: MyYello,),
            //   trailing: Text('طلباتي',style: TextStyle(
            //     color: MyDarkBlack,
            //
            //     fontSize: 20,
            //   ),),
            //   onTap: () {
            //     navigateTo(context, RegisterScreen());
            //   },
            // ),
            // Mydivider(color: Colors.white),
         ])),
        backgroundColor: Color(0xFF212121),
        body: Stack(
          children: [

            _bottomNavigationBar(context,_tabController),
          ],
        ),
      ),
    );
  }
}

Widget _bottomNavigationBar(context,TabController controller) {



  return Positioned(

    child: ConditionalBuilder(

        condition: CategoryCubit.get(context).categoryModel?.data !=null,
        builder: (context) {

          return DefaultTabController(
            length: CategoryCubit.get(context).categoryModel!.data!.length,
            child: Scaffold(
           //   appBar: AppBar(),
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(onPressed: () {
                            navigateTo(context, SearchScreen());
                          },
                              icon: Icon(Icons.search, color:MyWhite)),
                          IconButton(onPressed: () {
                            Scaffold.of(context).openEndDrawer();
                          },
                              icon: Icon(Icons.sort_rounded, color: MyWhite,)),

                        ],
                      ),
                      SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [CircleAvatar(
                          backgroundImage: AssetImage(
                              'assets/images/img.png'),
                          radius: 20,
                        ),
                          Text("  أشهى الوجبات", style: TextStyle(

                            color: MyWhite,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,),),

                        ],
                      )
                      ,
                      SizedBox(height: 2,),
                      Align(alignment: Alignment.topRight,
                          child: Text("   اطلب الان ", style: TextStyle(

                            color: Colors.white60,
                            fontSize: 18,),))
                      , SizedBox(height: 10,),

                      ConditionalBuilder(
                        condition:CategoryCubit.get(context).showAllProductsModel?.data!=null ,
                        builder: (context){
                          return CarouselSlider(
                            items: List.generate(CategoryCubit.get(context).showAllProductsModel!.data!.length, (index) {
                              return Builder(
                                builder: (BuildContext context) {
                                  return InkWell(
                                    onTap: () {
                                      CategoryCubit.get(context).ID=CategoryCubit.get(context).showAllProductsModel?.data?[index].id;
                                      CategoryCubit.get(context).showAllComments();
                                      CategoryCubit.get(context).postShowDetailsOFProducts();
                                      navigateTo(context, detailsFood());
                                    },
                                    child: Container(
                                      width: MediaQuery.of(context).size.width,
                                      margin: EdgeInsets.symmetric(horizontal: 5.0),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.white,
                                            spreadRadius: 1,
                                            blurRadius: 8,
                                          )
                                        ],
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(20),
                                        child: Image.network(
                                          "$IpPhoto${CategoryCubit.get(context).showAllProductsModel?.data?[index].productPath}",
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              );
                            }),
                            options: CarouselOptions(
                              height: 150.0,
                              autoPlay: true,
                              enlargeCenterPage: true,
                              aspectRatio: 16 / 9,
                              autoPlayCurve: Curves.fastOutSlowIn,
                              enableInfiniteScroll: true,
                              autoPlayAnimationDuration: Duration(milliseconds: 800),
                              viewportFraction: 0.4,
                            ),
                          );
                        },
                          fallback: (context) {
                            return MyLoading();
                          }

                      ),

                      SizedBox(height: 20,),
                      Mydivider(color: MyWhite,width: 1),

                      Flexible(
                        flex: 1,
                        child: TabBar(
                          //controller: controller,
                          isScrollable: true,
                          indicatorColor: Color(0xFFFFC107),
                          unselectedLabelColor: Colors.white60,
                          labelColor: Color(0xFFFFC107),
                          tabAlignment: TabAlignment.center,
                          labelStyle: TextStyle(fontSize: 18,),
                          labelPadding: EdgeInsets.symmetric(horizontal: 10),
                          tabs: CategoryCubit
                              .get(context)
                              .categoryModel!
                              .data!
                              .map((category) {
                            return Tab(text: category.categoryName ?? '',
                            );
                          }).toList(),
                        onTap:  (index) {
                            final  selectedCategory =CategoryCubit.get(context)
                              .categoryModel!
                              .data![index].id;
                          print(selectedCategory);
                          CategoryCubit.get(context).postShowProducts(id: selectedCategory);
                        
                        },),
                      ),


                      Flexible(flex: 8,
                          child: TabBarView(

                           //   controller: controller,
                              children:CategoryCubit
                                  .get(context)
                                  .categoryModel!
                                  .data!.map((category) {
                                 print("SSSSSSSSSSSS${category.id}")   ;
                                return MainItemWidget(id:category.id);

                              }).toList(),


                              ))

                      ,
                    ],


                  ),
                ),
              ),
              backgroundColor: Color(0xffF0EFF5).withOpacity(0.1),
              bottomNavigationBar: _navigationBar(context),
              floatingActionButton: Container(
                padding: const EdgeInsets.all(5.0),
                decoration: const BoxDecoration(
                  color: Color(0xffF0EFF5),
                  shape: BoxShape.circle,
                ),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFFFC107),
                        Colors.yellow,
                        Colors.orange,
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      tileMode: TileMode.clamp,
                    ),
                  ),
                  child: FloatingActionButton(
                    elevation: 0.0,
                    highlightElevation: 0.0,
                    splashColor: Colors.transparent,
                    backgroundColor: Colors.transparent,
                    child: const Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Icon(
                        size: 30,
                        Icons.food_bank_sharp,
                        color: Color(0xFF212121),
                      ),
                    ),
                    onPressed: () {},
                  ),
                ),
              ),
              floatingActionButtonLocation: FloatingActionButtonLocation
                  .centerDocked,
            ),
          );
        },fallback: (context) {
      return MyLoading();
        //Center(child: CircularProgressIndicator(color:    Color(0xFFFFC107),));
    },)
  );
}

Widget _navigationBar(context) {
  return AnimatedContainer(

    duration: const Duration(milliseconds: 0),
    curve: Curves.fastOutSlowIn,
    height: 70.0,
    color: Colors.transparent,
    child: ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(25.0),
        topRight: Radius.circular(25.0),
      ),
      child: BottomAppBar(
        color: MyWhite,
        elevation: 0.0,
        notchMargin: 10.0,
        shape: const CircularNotchedRectangle(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Column(

            children: [
              _iconsNavigationBar(context),
            ],
          ),
        ),
      ),
    ),
  );
}

Widget _iconsNavigationBar(context) {

  return Expanded(
    child: Row(

       mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[

        IconButton(
          onPressed: () {
    if(CacheHelper.get(key: "tokenUser")==null)
    {
      popUpForLogin(context);
    }
    else{
            CategoryCubit.get(context).showAddresses();
           navigateTo(context, ShowLocation());}
          },
          icon: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color:Color(0xFF212121),
                  blurRadius: 2, // Adjust this value according to your preference
                  spreadRadius: 5, // Adjust this value according to your preference
                 // offset: Offset(0, 2), // Adjust the offset if needed
                ),
              ],
            ),
            child: Icon(
              Icons.location_on_outlined,
              color: Color(0xFFFFC107),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 40),
          child:  IconButton(
            onPressed: () {
  if(CacheHelper.get(key: "tokenUser")==null)
  {
  popUpForLogin(context);
  }
  else{
             CategoryCubit.get(context).postShowMyOrders();
             navigateTo(context, MyOrdersScreen());
            }},
            icon: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color:Color(0xFF212121),
                    blurRadius: 2, // Adjust this value according to your preference
                      spreadRadius: 5,  // Adjust this value according to your preference

                  ),
                ],
              ),
              child: Icon(
                Icons.fastfood_rounded,
                color: Color(0xFFFFC107),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 40),
          child:  IconButton(
            onPressed: () {
              CategoryCubit.get(context).restaurantReservationAvailability();
  if(CacheHelper.get(key: "tokenUser")==null)
  {
  popUpForLogin(context);
  }
  else {
    CategoryCubit.get(context).postDataToken();
    navigateTo(context, ShowUserReservation());
  } },
            icon: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color:Color(0xFF212121),
                    blurRadius: 2, // Adjust this value according to your preference
                    spreadRadius: 5,  // Adjust this value according to your preference
                    // offset: Offset(0, 2), // Adjust the offset if needed
                  ),
                ],
              ),
              child: Icon(
                Icons.table_bar,
                color: Color(0xFFFFC107),
              ),
            ),
          ),
        ),
        IconButton(

          onPressed: () {


          CategoryCubit.get(context).postShowAvailableOffer();
          navigateTo(context, ShowAvailableOfferScreen());}
          ,
          icon: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color:Color(0xFF212121),
                  blurRadius: 2, // Adjust this value according to your preference
                    spreadRadius: 5,  // Adjust this value according to your preference
                  // offset: Offset(0, 2), // Adjust the offset if needed
                ),
              ],
            ),
            child: Icon(
              Icons.local_offer_rounded,
              color: Color(0xFFFFC107),
            ),
          ),
        ),
      ],
    ),
  );
}
// Color(0xffF0EFF5),
