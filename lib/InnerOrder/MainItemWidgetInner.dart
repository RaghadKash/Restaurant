import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:untitled5/Bloc/cubit/CategoryCubit.dart';
import 'package:untitled5/Bloc/states/CategoryStates.dart';
import '../SharedThing/shared.dart';
import 'detailsFoodInner.dart';


class MainItemWidgetInner extends StatelessWidget {
  int? id;


  MainItemWidgetInner({required this.id,super.key});


  @override
  Widget build(BuildContext context) {

    Future<void> _refreshData() async {

      CategoryCubit.get(context).getCategory();
      CategoryCubit.get(context).postShowProducts(id: id);

    }
    return BlocConsumer<CategoryCubit,CategoryStates>(
        listener: ( context, state) {  },
        builder: ( context, state) =>
            ConditionalBuilder(
              condition: CategoryCubit.get(context).productsModel?.data!=null,
              builder: (context) {
                return
                  RefreshIndicator(
                    onRefresh: _refreshData,
                    color: MyYello,
                    child: GridView.count(
                      crossAxisCount: 2,

                      shrinkWrap: true,
                      childAspectRatio: 0.85,
                      children: [
                        for(int i = 0; i < CategoryCubit
                            .get(context)
                            .productsModel!
                            .data!
                            .length; i++)

                          InkWell(
                            onTap: (){

                              CategoryCubit.get(context).ID=CategoryCubit.get(context).productsModel?.data?[i].id;
                              print("ddddddddd${ CategoryCubit.get(context).ID}");

                              CategoryCubit.get(context).postShowDetailsOFProducts();
                              //////////here
                              CategoryCubit.get(context).showAllComments();

                              /////////////////////////here
                              // CategoryCubit.get(context).postShowTypeOFProducts();
                              navigateTo(context, detailsFoodInner());
                            },
                            child: Container(
                              //  CategoryCubit.get(context).ID=CategoryCubit.get(context).productsModel.data[i].id;
                              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                              margin: EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Color(0xFF212121),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.white,
                                      spreadRadius: 1,
                                      blurRadius: 8,
                                    )
                                  ]
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Column(
                                  children: [
                                    Container(
                                      margin: EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10), // Adjust the corner radius as desired
                                        border: Border.all(
                                          color: Colors.black, // Adjust the border color as desired
                                          width: 1, // Adjust the border width as desired
                                        ),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10), // Match the corner radius of the container
                                        child: Image.network(
                                          "http://192.168.43.18:8000${CategoryCubit.get(context).productsModel!.data![i].productPath}",
                                          width: 80,
                                          height: 80,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ), Expanded(
                                      child: Text("${CategoryCubit
                                          .get(context)
                                          .productsModel!
                                          .data![i].productName}", style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,

                                          fontSize: 20),),
                                    ),
                                    IgnorePointer(
                                      ignoring: true,
                                      child: RatingBar.builder(
                                        initialRating:  double.parse(CategoryCubit.get(context).productsModel!.data![i].total_ratings??""), // Replace with your actual rating value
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
                                    //  onRatingUpdate:null),

                                    SizedBox(height: 5,),
                                    Text("${CategoryCubit.get(context).productsModel!.data![i].productInformation}", textDirection: TextDirection.rtl, style: TextStyle(color: Colors.grey,
                                        fontWeight: FontWeight.bold,fontSize: 10),overflow: TextOverflow.ellipsis,maxLines: 1,)

                                  ],
                                ),
                              ),
                            ),
                          )
                      ],
                    ),
                  );

              },
              fallback: (context) {
                return MyLoading();
              },)
    );
  }
}
