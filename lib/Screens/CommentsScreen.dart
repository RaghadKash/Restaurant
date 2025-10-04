import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:untitled5/Bloc/cubit/CategoryCubit.dart';
import 'package:untitled5/Bloc/cubit/authCubit.dart';
import 'package:untitled5/Bloc/states/CategoryStates.dart';
import 'package:untitled5/Screens/detailsFood.dart';
import 'package:untitled5/SharedThing/shared.dart';

import '../SharedThing/cachHelper.dart';

class CommentsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final _commentController = TextEditingController();
    void showEditDialog(BuildContext context, int index) {
      final currentComment = CategoryCubit.get(context).showAllCommentsModel!.data![index].content;
      final TextEditingController _controller = TextEditingController(text: currentComment);

      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('تعديل التعليق', style: TextStyle(
              color: MyDarkBlack,
              fontWeight: FontWeight.bold,
              fontSize: 25,),),
            content:  TextFormField(
              cursorColor: MyYello,
              controller: _controller,
              decoration: InputDecoration(
                // filled: true,
                // fillColor: MyDarkBlack.withOpacity(0.5),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(width: 3, color: MyYello),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                labelText: " تعديل التعليق",
                labelStyle: TextStyle(color: Colors.grey, fontSize: 18.0),
                focusColor: Color(0xff1c4e7c),
                counterStyle: TextStyle(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: MyYello, width: 2.0),
                ),
              ),
            ),
            actions: <Widget>[
              TextButton(
                child: Text('تراجع', style: TextStyle(color: MyDarkBlack,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,),),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              SizedBox(width: 10),
              TextButton(
                child: Text('تعديل', style: TextStyle(color: MyDarkBlack,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,),),
                onPressed: () {
                  print(' CategoryCubit.get(context).editComment(id:CategoryCubit.get(context).showAllCommentsModel!.data![index].id${CategoryCubit.get(context).showAllCommentsModel!.data![index].id??0}');
                  print("${_controller.text}");
                  CategoryCubit.get(context).editComment(id:CategoryCubit.get(context).showAllCommentsModel!.data![index].id??0,comment: _controller.text );
                  CategoryCubit.get(context).showAllComments();
                  _commentController.clear();
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }
    double h = MediaQuery
        .of(context)
        .size
        .height;
    return BlocConsumer<CategoryCubit,CategoryStates>(
        listener: ( context, state) {
        },
        builder: ( context, state) =>
      Scaffold(

          backgroundColor: MyDarkBlack,
          appBar: AppBar(
              backgroundColor: MyDarkBlack,
              leading: IconButton(onPressed: () {
                navigateTo(context, detailsFood());
              },
                  icon: Icon(Icons.arrow_back, color: Colors.white, size: 30,)
              ),
              actions: [
                Icon(Icons.comment, color: MyYello,),
                SizedBox(width: 10,),
                Shimmer.fromColors(
                  baseColor: Colors.white,
                  highlightColor: MyYello,
                  child: Text('التعليقات',
                    style: TextStyle(color: MyYello, fontSize: 32),),),
                SizedBox(width: 20,)
              ]

          ),
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.separated(
              itemCount: CategoryCubit.get(context).showAllCommentsModel!.data!.length,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: MyWhite.withOpacity(0.4),),
                  // color: MyWhite.withOpacity(0.4),
                 // height: h / 7,

                  child: Center(
                    child: ListTile(

                      title: Text("${CategoryCubit.get(context).showAllCommentsModel!.data![index].user!.name}",textDirection: TextDirection.rtl, style: TextStyle(color: MyWhite,
                          fontSize: 20,
                          fontWeight: FontWeight.bold)),
                      subtitle: Text( "${CategoryCubit.get(context).showAllCommentsModel!.data![index].content}",textDirection: TextDirection.rtl,
                       // overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.black),),
                      trailing: CircleAvatar(
                        backgroundColor: MyYello,
                        radius: 30,
                        child: Icon(Icons.person, color: Colors.white, size: 30,),
                      ),
                      leading:
                      ((AuthCubit.get(context).registerUserModel?.massage==CategoryCubit.get(context).showAllCommentsModel?.data?[index].userId)&&CacheHelper.get(key: "tokenUser")!=null)? PopupMenuButton<String>(
                        onSelected: (String value) {
                          switch (value) {
                            case 'edit':
                            // Handle edit action
                              break;
                            case 'delete':
                            // Handle delete action
                              break;
                          }
                        },
                        itemBuilder: (BuildContext context) {
                          return [
                            PopupMenuItem<String>(
                              value: 'edit',
                              onTap: (){
                                print('qqqqqqqqqqqqq${AuthCubit.get(context).registerUserModel?.massage}');
                                print('kkkkkkkkkkkkk${CategoryCubit.get(context).showAllCommentsModel?.data?[index].userId}');
                                showEditDialog(context,index);
                              },
                              child: Row(
                                children: [
                                  Icon(Icons.edit,color: Colors.blue,),
                                  Text('تعديل'),
                                ],
                              ),
                            ),
                            PopupMenuItem<String>(
                              value: 'delete',
                              onTap:(){
                                CategoryCubit.get(context).deleteComment(id:CategoryCubit.get(context).showAllCommentsModel!.data![index].id??0);
                                CategoryCubit.get(context).showAllComments();
                              } ,
                              child:  Row(
                                children: [
                                  Icon(Icons.delete,color: Colors.red,),
                                  Text('حذف'),
                                ],
                              ),
                            ),
                          ];
                        },
                        child: Icon(
                          Icons.more_vert_sharp,
                          color: Colors.white,
                          size: 30,
                        ),
                      ):null,
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => SizedBox(height: 10,),
            ),
          ),
          floatingActionButton: FloatingActionButton(
            backgroundColor: MyYello,
            onPressed: () {
    if(CacheHelper.get(key: "tokenUser")==null)
    {
    popUpForLogin(context);
    }
    else {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(

            title: Text('إضافة تعليق',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                color: MyDarkBlack,

                fontWeight: FontWeight.bold,
                fontSize: 25,),),
            content: TextFormField(
              cursorColor: MyYello,
              controller: _commentController,
              decoration: InputDecoration(
                // filled: true,
                // fillColor: MyDarkBlack.withOpacity(0.5),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(width: 3, color: MyYello),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                labelText: " تعليق",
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
                  Navigator.of(context).pop();
                },
              ),
              SizedBox(width: 10),
              TextButton(
                child: Text('إضافة', style: TextStyle(color: MyDarkBlack,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,),),
                onPressed: () {
                  CategoryCubit.get(context).addComment(
                      comment: _commentController.text);
                  CategoryCubit.get(context).showAllComments();
                  _commentController.clear();
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    } },
            child: Icon(Icons.add, color: Colors.black,),

          )

      )
    );
  }
}
