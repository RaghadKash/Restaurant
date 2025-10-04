
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:untitled5/SharedThing/shared.dart';
import '../Bloc/cubit/CategoryCubit.dart';
import 'detailsFood.dart';
import 'homeScreen.dart';

class Rating extends StatelessWidget {
  const Rating({super.key});

  @override
  Widget build(BuildContext context) {
    double valueOfRating=0.0;
    return Scaffold(

      body: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.grey, Colors.black],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
         // mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(children: [
              IconButton(onPressed: (){

                navigateTo(context,detailsFood());
              }, icon:Icon( Icons.arrow_back,color: Colors.white,size: 30,)
              ),
            ],),
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Image.asset(
                'assets/images/ratingPhoto.webp',
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 60),
            Text(
              'ساعدنا بتقييم المنتج',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    blurRadius: 10.0,
                    color: Colors.black45,
                    offset: Offset(2.0, 2.0),
                  ),
                ],
              ),

            ),
            SizedBox(height: 60),
            RatingBar.builder(

              initialRating: 0,
              minRating: 0,
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              itemSize: 70.0,
              unratedColor: Colors.white,
              itemBuilder: (context, _) => Icon(
                Icons.star,
                color: Colors.amber,
              ),
              onRatingUpdate: (double value) {
                print("Rating: $value");
                valueOfRating=value;
              //  CategoryCubit.get(context).addRating(rate: value);
              },
            ),
           Spacer(),
           defaultButtom(text: "قيم الان", fun: (){
             print("valueOfRating: $valueOfRating");
             CategoryCubit.get(context).addRating(rate: valueOfRating);
             showToast(context, "تم التقييم بنجاح", Colors.green);
             CategoryCubit.get(context).postShowProducts(id: 1);
             navigateTo(context,HomeScreen());
           }),

            SizedBox(height: 20,)
          ],
        ),
      ),
    );
  }
}

