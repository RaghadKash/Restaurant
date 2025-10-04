import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:untitled5/Screens/MyOrders.dart';
import '../Bloc/cubit/CategoryCubit.dart';
import '../Bloc/states/CategoryStates.dart';
import '../Model/ShowAddressModel.dart';
import '../SharedThing/shared.dart';
import 'Cart.dart';
import 'PaymentMyFatoorah.dart';
import 'addAddres.dart';
import 'homeScreen.dart';

class ChooseLocation extends StatefulWidget {

  final List<Map<String, dynamic>> cartData;
  final List<Map<String, dynamic>> cartOfferData;
  ChooseLocation(this.cartData,this.cartOfferData, {super.key});

  @override
  _ChooseLocationState createState() => _ChooseLocationState();
}

class _ChooseLocationState extends State<ChooseLocation> {
  int _selectedAddressIndex = 0;
  // int _selectedTransportId = 0;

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
    TextEditingController _notesController = TextEditingController();
    Icon _getTransportIcon(String? transport) {
      switch (transport) {
        case 'car':
          return Icon(Icons.directions_car);
        case 'motor':
          return Icon(Icons.electric_bike_outlined);
        case 'Bicycle':
          return Icon(Icons.directions_bike);

        default:
          return Icon(Icons.directions); // Default icon if transport name doesn't match
      }
    }
    void _showNotesDialog(BuildContext context) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(

            title: Text('إضافة ملاحظات', textDirection: TextDirection.rtl,style: TextStyle(
              color: MyDarkBlack,
              fontWeight: FontWeight.bold,
              fontSize: 25,),),
            content: TextFormField(
              cursorColor: MyYello,
              controller: _notesController,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(width: 3, color: MyYello),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                labelText: " ملاحظة",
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
                  CategoryCubit.get(context).sendExternalOrder(
                    cartData: widget.cartData,
                    cartOfferData: widget.cartOfferData,
                    transportId: CategoryCubit.get(context).selectedTransportId,
                   // notes: _notesController.text,
                    cityId: CategoryCubit
                        .get(context)
                        .showAddressModelList[_selectedAddressIndex]
                        .countryid??0,
                    addressId: CategoryCubit
                        .get(context)
                        .showAddressModelList[_selectedAddressIndex]
                        .lastid ?? 0,
                  );
                  CategoryCubit.get(context).clearCart();
                  _selectedAddressIndex = 0;
                //  _selectedTransportId = 0;
                  showToast(context,"تم الطلب بنجاح",Colors.green);
                  CategoryCubit.get(context).postShowProducts(id: 1);
                 // navigateTo(context,HomeScreen());
                  navigateTo(context,MyFatoorahScreen());
                 // Navigator.of(context).pop();
                },
              ),
              SizedBox(width: 10),
              TextButton(
                child: Text('إضافة', style: TextStyle(color: MyDarkBlack,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,),),
                onPressed: ()
                  // if(CategoryCubit.get(context).transportationCostModel?.data!=null)
                   {
                     // print(widget.cartData);
                     // print(widget.cartOfferData);
                     // print('xxxxxxx${CategoryCubit
                     //     .get(context)
                     //     .showAddressModelList[_selectedAddressIndex]
                     //     .lastid}');
                     // print("_selectedTransportId${CategoryCubit.get(context).selectedTransportId}");
                     // print('xxxxxxx${CategoryCubit
                     //     .get(context)
                     //     .showAddressModelList[_selectedAddressIndex]
                     //     .countryid}');
                     CategoryCubit.get(context).sendExternalOrder(
                         cartData: widget.cartData,
                       cartOfferData: widget.cartOfferData,
                         transportId: CategoryCubit.get(context).selectedTransportId,
                         notes: _notesController.text,
                         cityId: CategoryCubit
                             .get(context)
                             .showAddressModelList[_selectedAddressIndex]
                           .countryid??0,
                         addressId: CategoryCubit
                         .get(context)
                         .showAddressModelList[_selectedAddressIndex]
                         .lastid ?? 0,
                     );


                  print("rrrrrrrrrrrrrrr${_notesController.text}");
                  _notesController.clear();
                   CategoryCubit.get(context).clearCart();
                   showToast(context,"تم الطلب بنجاح",Colors.green);
                   CategoryCubit.get(context).postShowProducts(id: 1);
                 //  navigateTo(context,HomeScreen());
                     navigateTo(context,MyFatoorahScreen());
                  // Navigator.of(context).pop();

                },
              ),
            ],
          );
        },
      );
    }
    Future<void> _refreshData() async {
      CategoryCubit.get(context).showAddresses();
      CategoryCubit.get(context).showAvailableTransportation();
    }

    return BlocConsumer<CategoryCubit, CategoryStates>(
      listener: (context, state) {

      },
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
                          navigateTo(
                              context,
                              CartScreen(
                                cartItems: CategoryCubit.get(context).cartItems,
                                  cartOfferItems: CategoryCubit.get(context).cartOfferItems
                              ));
                        },
                        icon: Icon(Icons.arrow_back, color: MyWhite, size: 30),
                      ),
                      Spacer(),
                      Shimmer.fromColors(
                        baseColor: Colors.white,
                        highlightColor: Color(0xFFFFC107),
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.location_on_outlined,
                            color: MyWhite,
                            size: 30,
                          ),
                        ),
                      ),
                      Text(
                        "موقعي",
                        style: TextStyle(
                          color: MyWhite,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        ": اختر الموقع ",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ],
                  ),
                  Expanded(
                    child: CategoryCubit.get(context).showAddressModelList.isEmpty
                        ? Center(
                      child: Text(
                        'لا يوجد عناوين لعرضها',
                        style: TextStyle(
                          color: MyWhite,
                          fontSize: 30,
                        ),
                      ),
                    )
                        : ListView.separated(
                      itemBuilder: (context, index) => locationItem(context, index),
                      separatorBuilder: (context, index) {
                        return Mydivider(color: MyWhite);
                      },
                      itemCount: CategoryCubit.get(context).showAddressModelList.length,
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    color: Colors.black26,
                    height: 5,
                    width: double.infinity,
                  ),
                  InkWell(
                    onTap: () {
                      navigateTo(context, AddAdress());
                    },
                    child: Container(
                      height: 60,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "  اضافة عنوان جديد +  ",
                            textDirection: TextDirection.ltr,
                            style: TextStyle(
                              color: MyWhite,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    color: Colors.black26,
                    height: 5,
                    width: double.infinity,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [

                      Container(
                        height: 60,
                        child: Row(

                          children: CategoryCubit.get(context).showAvailableTransportationModel!.data!
                              .map<Widget>((transportation) {
                            bool isSelected = CategoryCubit.get(context).selectedTransportId == transportation.id;
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CircleAvatar(
                                backgroundColor: isSelected ? Colors.green : MyYello,
                                child: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      CategoryCubit.get(context).selectedTransportId = transportation.id!;
                                    });
                                    CategoryCubit.get(context).showTransportationCost(
                                    city_id: CategoryCubit.get(context).showAddressModelList[_selectedAddressIndex].countryid ?? 0,
                                    transport_id: transportation.id ?? 0
                                    );
                                  },
                                 icon: _getTransportIcon(transportation.transport),
                                color: MyDarkBlack,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      Text(
                        " :اختر طريقة التوصيل",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ],
                  ),

                  Container(
                    color: Colors.black26,
                    height: 5,
                    width: double.infinity,
                  ),
                  Container(
                    height: 60,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(

                          "   التكلفة الكلية :${CategoryCubit.get(context).totalPrice + (CategoryCubit.get(context).transportationCostModel?.data ?? 0)+CategoryCubit.get(context).totalOfferPrice} ل.س ",

                          textDirection: TextDirection.ltr,
                          style: TextStyle(
                            color: MyWhite,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  defaultButtom(
                    text: "اطلب الان",
                    fun: () {
CategoryCubit.get(context).restaurantPaymentAvailability();
                      if(CategoryCubit.get(context).transportationCostModel?.data!=null){
                      _showNotesDialog(context);
                      CategoryCubit.get(context).amountOfPayment= (CategoryCubit.get(context).totalPrice + (CategoryCubit.get(context).transportationCostModel?.data ?? 0)+CategoryCubit.get(context).totalOfferPrice).toDouble();
                      }


                      else{
                        showToast(context,"اختر طريقة التوصيل اولا",Colors.red);

                      }
                      },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget locationItem(BuildContext context, int index) {
    bool isSelected = _selectedAddressIndex == index;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedAddressIndex = index;
        });
      },
      child: Container(
        color: isSelected ? MyYello.withOpacity(0.2) : Colors.transparent,
        padding: const EdgeInsets.all(15.0),
        child: Row(
          children: [
            Expanded(
              child: Text(
                buildAddressText(CategoryCubit.get(context).showAddressModelList[index]),
                maxLines: 2,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  color: MyWhite.withOpacity(0.8),
                  overflow: TextOverflow.ellipsis,
                  fontSize: 17,
                ),
              ),
            ),
            SizedBox(width: 10),
            Icon(
              Icons.my_location,
              color: MyYello,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
