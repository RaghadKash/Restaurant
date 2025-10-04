import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:untitled5/Screens/addAddres.dart';
import 'package:untitled5/Screens/homeScreen.dart';

import '../Bloc/cubit/CategoryCubit.dart';
import '../Bloc/states/CategoryStates.dart';
import '../Model/ShowAddressModel.dart';
import '../SharedThing/shared.dart';

class ShowLocation extends StatelessWidget {
   ShowLocation({super.key});
  // List<String> locations = [
  //   'دمشق , القنوات جانب مدرسة جميل الخاني في الطابق الأول',
  //   // Add your other locations here
  // ];
   String buildAddressText(ShowAddressModel model) {
     List<String> parts = [];

     if (model.s5 != null && model.s5!.isNotEmpty) parts.add(model.s5!);
     if (model.s4 != null && model.s4!.isNotEmpty) parts.add(model.s4!);
     if (model.s3 != null && model.s3!.isNotEmpty) parts.add(model.s3!);
     if (model.s2 != null && model.s2!.isNotEmpty) parts.add(model.s2!);
     if (model.s1 != null && model.s1!.isNotEmpty) parts.add(model.s1!);

     return parts.join(', ');
   }
  @override
  Widget build(BuildContext context) {
    Future<void> _refreshData() async {


      CategoryCubit.get(context).showAddresses();

    }
    return  BlocConsumer<CategoryCubit, CategoryStates>(
        listener: (context, state) {},
        builder: (context, state) => Scaffold(
            backgroundColor: Color(0xFF212121),
            body: SafeArea(
                child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: RefreshIndicator(
                      onRefresh: _refreshData,
                      color: MyYello,
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    navigateTo(context, HomeScreen());
                                  },
                                  icon: Icon(Icons.arrow_back, color:MyWhite, size: 30),
                                ),Spacer(),
                                Shimmer.fromColors(
                                  baseColor: Colors.white,
                                  highlightColor: Color(0xFFFFC107),
                                  child: IconButton(
                                    onPressed: () {},
                                    icon: Icon(Icons.location_on_outlined, color: MyWhite, size: 30),
                                  ),
                                ),
                                Text(
                                  "موقعي",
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
                              child: CategoryCubit.get(context).showAddressModelList.isEmpty
                                  ? Center(
                                child: Text(
                                  'لا يوجد عناوين لعرضها',
                                  style: TextStyle(
                                    color: MyWhite,
                                   // fontWeight: FontWeight.bold,
                                    fontSize: 30,
                                  ),
                                ),
                              )
                                  : ListView.separated(
                                itemBuilder: (context, index) =>
                                    locationItem(context, index),
                                separatorBuilder: (context, index) {
                                  return Mydivider(color: MyWhite);
                                },
                                itemCount:CategoryCubit.get(context).showAddressModelList.length,
                              ),
                            ),

                            defaultButtom(text: "اضافة موقع جديد", fun:(){
                              navigateTo(context, AddAdress());
                            }),
                            SizedBox(height: 10,)
                          ]),
                    )))

        )
    );
  }
   Widget locationItem(BuildContext context, int index) {

       return Padding(
         padding: const EdgeInsets.all(15.0),
         child: Row(
           children: [
             Expanded(
               child: Text(

                 buildAddressText(CategoryCubit.get(context).showAddressModelList[index]),
                 maxLines: 2,
                 textDirection: TextDirection.rtl,
                 style: TextStyle(
                   color: MyWhite,
                   overflow: TextOverflow.ellipsis,
                   fontSize: 17,
                 ),
               ),
             ),
             SizedBox(width: 10,),
             Icon(
               Icons.my_location,
               color: MyYello,
               size: 20,
             ),
           ],
         ),
       );
     }
   }

