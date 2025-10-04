import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:untitled5/Bloc/cubit/CategoryCubit.dart';
import 'package:untitled5/Bloc/states/CategoryStates.dart';

import '../SharedThing/shared.dart';
import 'detailsFood.dart';

class SearchScreen extends StatelessWidget {
  var searchController = TextEditingController();
  Widget build(BuildContext context) {
    return BlocConsumer<CategoryCubit, CategoryStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          backgroundColor: MyDarkBlack,
          body: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(children: [
                SizedBox(
                  height: 30,
                ),
                TextFormField(
                  cursorColor: MyYello,
                  controller: searchController,
                  keyboardType: TextInputType.text,
                  onChanged: (String value) {
                    CategoryCubit.get(context).searchProduct(name: value);
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Search must not be empty';
                    }
                  },
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(width: 3, color: MyYello),
                      borderRadius: BorderRadius.circular(20.0),
                    ),

                    labelText: 'Search',
                    labelStyle: TextStyle(color: Colors.grey, fontSize: 18.0),
                    focusColor: MyYello,
                    counterStyle: TextStyle(),
                    prefixIcon: Icon(
                      Icons.search,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: MyYello, width: 2.0),
                    ),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(
                  height: 10.0,
                ),
                Expanded(
                  child: ConditionalBuilder(
                      // condition: state is SuccessSearch,
                      condition: CategoryCubit.get(context).finalSearch.isNotEmpty,
                      builder: (context) => ListView.separated(

                          itemBuilder: (context, index) {

                            return builditem(context, index);
                          },
                          separatorBuilder: (context, index) => Mydivider(),
                          itemCount: CategoryCubit.get(context).finalSearch.length),
                      fallback: (context) {
                        return Center(
                          child: Text(
                            'لا يوجد نتائج لعرضها',
                            style: TextStyle(color: Colors.white,fontSize: 30,fontWeight: FontWeight.bold),

                                                ),
                        );}
                ),)
              ])),
        );
      },
    );
  }
}

Widget builditem(context, index) => InkWell(
      onTap: () {
        CategoryCubit.get(context).ID=CategoryCubit.get(context).finalSearch[index].id;
        CategoryCubit.get(context).showAllComments();
        CategoryCubit.get(context).postShowDetailsOFProducts();
        navigateTo(context, detailsFood());
      },
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: GestureDetector(
          child: Container(
            child: Column(
              children: [
                Row(
                  children: [
                    ClipOval(
                        child: Image.network(
                          '$IpPhoto${CategoryCubit.get(context).finalSearch[index].product?.productPath}',
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    )),
                    SizedBox(
                      width: 20,
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            "${CategoryCubit.get(context).finalSearch[index].name}",
                            style: TextStyle(color: MyWhite, fontSize: 14,fontWeight: FontWeight.bold),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                              "${CategoryCubit.get(context).finalSearch[index].price}",
                            style: TextStyle(color: MyYello, fontSize: 17),
                          ),
                          SizedBox(height: 10,),
                          IgnorePointer(
                            ignoring: true,
                            child: RatingBar.builder(
                               // initialRating:2,
                              initialRating:  double.parse(CategoryCubit.get(context).finalSearch[index].totalRatings??''), // Replace with your actual rating value
                              minRating: 1,
                              direction: Axis.horizontal,
                              allowHalfRating: true,
                              itemCount: 5,
                              itemSize: 20.0,
                              unratedColor: Colors.grey,
                              itemBuilder: (context, _) => Icon(
                                Icons.star,
                                color: Colors.amber,
                              ), onRatingUpdate: (double value) {
                              null;
                            },),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),

          //  onTap: () {},
        ),
      ),
    );
