import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled5/Bloc/cubit/CategoryCubit.dart';
import 'package:untitled5/Bloc/states/CategoryStates.dart';
import 'package:untitled5/Screens/CommentsScreen.dart';
import 'package:untitled5/SharedThing/shared.dart';

class CommentTest extends StatelessWidget {
  const CommentTest({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CategoryCubit,CategoryStates>(
      listener: ( context, state) {

      },
      builder: ( context, state) => InkWell(
        onTap: (){
          navigateTo(context, CommentsScreen());
        },
        child: Row(
                    children: [
                      Container(
                        child: (CategoryCubit.get(context).showAllCommentsModel!.data!.isEmpty)
                            ? const SizedBox()
                            : Stack(
                          alignment: Alignment.centerLeft,
                          children: [
                            Container(
                              height: 27,
                              width: 27,
                              decoration: BoxDecoration(
                                  color:MyYello,
                                  borderRadius:
                                  BorderRadius.circular(50)),
                              child: Padding(
                                padding: const EdgeInsets.all(1),
                                child: CircleAvatar(
                                  backgroundColor: const Color.fromRGBO(
                                      200, 200, 202, 1),
                                  backgroundImage:AssetImage('assets/images/avatar.png'),
                                ),
                              ),
                            ),
                            (CategoryCubit.get(context).showAllCommentsModel!.data!.length < 2)
                                ? const SizedBox()
                                : Padding(
                              padding:
                              const EdgeInsets.only(
                                  left: 20),
                              child: Container(
                                height: 27,
                                width: 27,
                                decoration: BoxDecoration(
                                    color:
                                    MyYello,
                                    borderRadius:
                                    BorderRadius
                                        .circular(50)),
                                child: Padding(
                                  padding:
                                  const EdgeInsets.all(
                                      1),
                                  child: CircleAvatar(
                                    backgroundColor:
                                    const Color.fromRGBO(200,
                                        200, 202, 1),
                                    backgroundImage:AssetImage('assets/images/avatar.png'),
                                  ),
                                ),
                              ),
                            ),
                            (CategoryCubit.get(context).showAllCommentsModel!.data!.length < 3)
                                ? const SizedBox()
                                : Padding(
                              padding:
                              const EdgeInsets.only(
                                  left: 40),
                              child: Container(
                                height: 27,
                                width: 27,
                                decoration: BoxDecoration(
                                    color:
                                    MyYello,
                                    borderRadius:
                                    BorderRadius
                                        .circular(50)),
                                child: Padding(
                                  padding:
                                  const EdgeInsets.all(
                                      1),
                                  child: CircleAvatar(
                                    backgroundColor:
                                    const Color.fromRGBO(200,
                                        200, 202, 1),
                                    backgroundImage:AssetImage('assets/images/avatar.png'),
                                  ),
                                ),
                              ),
                            ),
                            (CategoryCubit.get(context).showAllCommentsModel!.data!.length < 4)
                                ? const SizedBox()
                                : Padding(
                              padding:
                              const EdgeInsets.only(
                                  left: 60),
                              child: Container(
                                height: 27,
                                width: 27,
                                decoration: BoxDecoration(
                                    color:
                                    MyYello,
                                    borderRadius:
                                    BorderRadius
                                        .circular(50)),
                                child: Padding(
                                  padding:
                                  const EdgeInsets.all(
                                      1),
                                  child: CircleAvatar(
                                    backgroundColor:
                                    const Color.fromRGBO(200,
                                        200, 202, 1),
                                    backgroundImage: (CategoryCubit.get(context).showAllCommentsModel!.data!.length ==
                                        4)
                                        ?   AssetImage('assets/images/avatar.png')
                                        :  AssetImage('assets/images/grey.jpg')
                                    ,
                                    child: Center(
                                      child: Text(
                                        (CategoryCubit.get(context).showAllCommentsModel!.data!.length >
                                            4)
                                            ? '+${(CategoryCubit.get(context).showAllCommentsModel!.data!.length > 102) ? 99 : CategoryCubit.get(context).showAllCommentsModel!.data!.length - 3}'
                                            : '',
                                        style: const TextStyle(
                                          color:
                                          Colors.white,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      Column(
                        children: [
                          Text(
                            (CategoryCubit.get(context).showAllCommentsModel!.data!.isEmpty)
                                ? 'لا يوجد تعليقات'
                                : 'مشاهدة التعليقات',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: MyWhite
                            ),
                          ),
                          Container(
                            width: 61,
                            height: 0.8,
                            color: (CategoryCubit.get(context).showAllCommentsModel!.data!.isEmpty)
                                ? Colors.transparent
                                :MyWhite
                          ),
                        ],
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 9,
                        color: (CategoryCubit.get(context).showAllCommentsModel!.data!.isEmpty)
                            ? Colors.transparent
                            :MyWhite
                      ),
                    ],
                  ),
      ));

  }
}
