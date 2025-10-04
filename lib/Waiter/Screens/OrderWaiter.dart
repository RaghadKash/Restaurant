import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Bloc/cubit/ReservationCubit.dart';
import '../../Bloc/states/ReservationState.dart';
import '../../SharedThing/shared.dart';
import 'DetailsOfWiterOrder.dart';
import 'HomeWaiter.dart';



class Orderwaiter extends StatefulWidget {
  const Orderwaiter({super.key});

  @override
  State<Orderwaiter> createState() => _OrderwaiterState();

}

class _OrderwaiterState extends State<Orderwaiter> {
 // bool _isSwitchOn = false;
 // List<int> items = List.generate(4, (index) => index); // List of items

  @override
  Widget build(BuildContext context) {
    var cubit = ReservationCubit.get(context);
    return BlocConsumer<ReservationCubit, ReservationState>(
      listener: (context, state) {
  if(state is SuccessShowWaiterState){
    print("sssssssssss${cubit.show.length}");
  }
      },
      builder: (context, state) => Scaffold(
        backgroundColor: Color(0xFF212121),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              //  crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                ConditionalBuilder(
                  condition:
                  ReservationCubit.get(context).show.isNotEmpty,
                  builder: (context){return  Expanded(
                    child: ListView.separated(
                        itemBuilder: (context, index) {
                         // ShowWaiterModel showWaiterModel=showWaiterModel[index];
                            return item(context,index);},
                        separatorBuilder: (context, index) {
                          return SizedBox(height: 15);
                        },
                        itemCount:cubit.show.length),

                  );},
                  fallback: (context) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Center(child: Text("لا يوجد طلبات",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color:Colors.white),)),
                    ],
                  );
                  },


                ),

              ],
            ),
          ),
        ),

      ),
    );
  }

  Widget item(  BuildContext context,int index,) {
    var showItem = ReservationCubit.get(context).show[index];

    print("raghaddddddddddddddddd ${ReservationCubit.get(context).show[index].toString()}");
    print("raghaddddddddddddddddd ${ReservationCubit.get(context).show[index].orderId}");
    return InkWell(
      onTap: (){

        ReservationCubit.get(context).postShowInvoiceOrderTableModel(
            tableID: ReservationCubit.get(context).show[index].order?.table?.tableId);
        navigateTo(context, Detailsofwiterorder());
      },

      //child: Dismissible(
       // key: ValueKey(item),
       // direction: DismissDirection.endToStart,
        // onDismissed: (direction) {
        //   setState(() {
        //     items.removeAt(index);
        //   });
        //   ScaffoldMessenger.of(context).showSnackBar(
        //     SnackBar(content: Text('Item dismissed')),
        //   );
        // },
        // background: Container(
        //   color: Colors.red,
        //   alignment: Alignment.centerRight,
        //   padding: EdgeInsets.symmetric(horizontal: 20),
        //   child: Icon(Icons.delete, color: Colors.white),
        // ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Text("raghaaaaaaaaaaaaaaaaaaad"),
              Container(
                width: 335,
                height: 105,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: MyYello,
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
                      Container(
                        width: 200,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [

                            Text(
                              "السعر الاجمالي : ${ReservationCubit.get(context).show[index].order?.price}",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(onPressed: () {
                                  showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        // title: Text('تأكيد الحذف'),
                                        content: Text( 'سيتم حذف الطلب\n'),
                                        actions: [
                                          defaultButtom(
                                            text: 'تاكيد توصيل الطلب  ',
                                            fun: () {
                                              int? c;
                                              c = ReservationCubit
                                                  .get(context)
                                                  .show[index].orderId;
                                              ReservationCubit.get(context).postStatusOrder(id: c);
                                              if(ReservationCubit.get(context).statusOrderModel?.state==200)
                                              {showToast(context, "تم توصيل الطلب بنجاح", Colors.green);}
                                              ReservationCubit.get(context).postShowWaiter();
                                              navigateTo(context,HomeWaiter());

                                            },
                                          )
                                        ],
                                      ));

                                },
                                    icon: Icon(Icons.delete_forever_outlined,color: Colors.red,)),
                               Spacer(),
                                Text(
                                  "رقم الطاولة  : ${ReservationCubit.get(context).show[index].order?.table?.tableId}",maxLines: 1,
                                  overflow: TextOverflow.clip,
                                  style: TextStyle(

                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),

                              ],
                            ),
                          ],
                        ),
                      ),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          CircleAvatar(
                            backgroundColor: MyYello,
                            radius: 25,
                          ),
                          CircleAvatar(
                            backgroundColor: MyDarkBlack,
                            radius: 20,
                          ),
                          Text(
                            "${ReservationCubit.get(context).show[index].order?.table?.orderId}",
                           // (index + 1).toString(),
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
    );
  }
}
