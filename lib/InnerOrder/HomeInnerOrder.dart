import 'package:carousel_slider/carousel_slider.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:untitled5/Bloc/cubit/CategoryCubit.dart';
import 'package:untitled5/Bloc/states/CategoryStates.dart';
import 'package:untitled5/Screens/MainItemWidget.dart';
import 'package:untitled5/Screens/SearchScreen.dart';
import 'package:untitled5/Screens/ShowLocation.dart';
import 'package:untitled5/Screens/ShowuserReservation.dart';
import 'package:untitled5/SharedThing/shared.dart';

import 'MainItemWidgetInner.dart';
import 'detailsFoodInner.dart';

class HomeInnerOrderScreen extends StatefulWidget {

  @override
  State<HomeInnerOrderScreen> createState() => _HomeInnerOrderScreenState();
}

class _HomeInnerOrderScreenState extends State<HomeInnerOrderScreen>with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Future<void> _refreshData() async {
  //   // Ensure that the state is updated
  //   setState(() {
  //     _isRefreshing = true;
  //   });
  //   // Re-fetch the data by calling the API
  //   final selectedCategory = CategoryCubit.get(context).categoryModel!.data![_tabController.index].id;
  //    CategoryCubit.get(context).postShowProducts(id: selectedCategory);
  //   setState(() {
  //     _isRefreshing = false;
  //   });
  // }

  @override
  Widget build(BuildContext context) {


    return  BlocConsumer<CategoryCubit, CategoryStates>(
      listener: ( context, state) {
        if (state is SuccessGetCategoryState) {
          //  final firstCategory = state.categories[0].id;
          CategoryCubit.get(context).postShowProducts(id: 1);
        }

      },
      builder: ( context, state) =>
          Scaffold(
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

      condition: CategoryCubit.get(context).categoryModel?.data!=null,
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
                      navigateTo(context, detailsFoodInner());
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
                          "http://192.168.43.18:8000${CategoryCubit.get(context).showAllProductsModel?.data?[index].productPath}",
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

    TabBar(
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


  Flexible(flex: 1,
  child: TabBarView(//   controller: controller,
    children:CategoryCubit
        .get(context)
        .categoryModel!
        .data!.map((category) {
      print("SSSSSSSSSSSS${category.id}")   ;
      return MainItemWidgetInner(id:category.id);
      // InkWell(
      //   child: MainItemWidget(),
      //   onTap: () {
      //
      //     print("@@@@@@@@@${category}");
      //     CategoryCubit.get(context).postShowDetailsOFProducts();
      //     CategoryCubit.get(context).postShowTypeOFProducts(id: category.id);
      //     navigateTo(context, detailsFood());
      //   },
      // );
    }).toList(),


  ))

    ,
  ],


  ),
  ),
  ),
    backgroundColor: Color(0xffF0EFF5).withOpacity(0.1),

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

        ),
      ),
    ),
  );
}