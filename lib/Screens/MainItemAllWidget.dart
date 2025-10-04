import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:untitled5/SharedThing/shared.dart';

import '../Bloc/cubit/CategoryCubit.dart';
import '../Bloc/states/CategoryStates.dart';

class MainItemAllWidget extends StatelessWidget {
  final int index; // Accept an index to display dynamic data

  const MainItemAllWidget({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CategoryCubit, CategoryStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var product = CategoryCubit.get(context).showAllProductsModel?.data?[index];
        if (product == null) return Container(); // Handle null case

        return  ConditionalBuilder(
    condition: CategoryCubit.get(context).showAllProductsModel?.data!=null,
    builder: (context) { return
          Padding(
          padding: const EdgeInsets.all(4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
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
                    "$MyIP${product.productPath}",
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                   // crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.productName ?? '',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,

                          fontSize: 20,
                        ),
                      ),
                      Text(
                        product.productInformation ?? '',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      IgnorePointer(
                        ignoring: true,
                        child: RatingBar.builder(
                          initialRating: 3,
                          minRating: 1,
                          direction: Axis.horizontal,
                          allowHalfRating: false,
                          itemCount: 5,
                          itemSize: 20.0,
                          unratedColor: Colors.grey,
                          itemBuilder: (context, _) => Icon(
                            Icons.star,
                            color: Colors.amber,
                          ),
                          onRatingUpdate: (double value) {
                            null;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
          fallback: (context) {
            return MyLoading();
          },
    );
  });}}

