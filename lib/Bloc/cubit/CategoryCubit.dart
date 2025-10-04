
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled5/Bloc/states/CategoryStates.dart';
import 'package:untitled5/Model/CategoryModel.dart';
import 'package:untitled5/Model/MyOrderDetailsModel.dart';
import 'package:untitled5/Model/MyOrdersModel.dart';
import 'package:untitled5/Model/ProductsModel.dart';
import 'package:untitled5/Model/ShowAddressModel.dart';
import 'package:untitled5/Model/TypeProductsModel.dart';
import 'package:untitled5/Model/detailsProductModel.dart';
import 'package:untitled5/SharedThing/cachHelper.dart';

import '../../Model/AddAddreesModel.dart';
import '../../Model/ChangePriceByTypeModel.dart';
import '../../Model/CheckSetingModel.dart';
import '../../Model/ExternalOrderModel.dart';
import '../../Model/Reservation.dart';
import '../../Model/RestaurantPaymentAvailabilityModel.dart';
import '../../Model/RestaurantReservationAvailabilityModel.dart';
import '../../Model/SearchModel.dart';
import '../../Model/ShowAllCommentsModel.dart';
import '../../Model/ShowAllProductsModel.dart';
import '../../Model/ShowAvailableOfferModel.dart';
import '../../Model/ShowAvailableTransportationModel.dart';
import '../../Model/ShowOfferDetails.dart';
import '../../Model/ShowuserReservationModel.dart';
import '../../Model/Timetable.dart';
import '../../Model/TransportationCostModel.dart';
import '../../SharedThing/dio_helper.dart';

class CategoryCubit extends Cubit<CategoryStates> {

  CategoryCubit() : super(InitialGetCategoryState());

  static CategoryCubit get(context) => BlocProvider.of(context);
int ? nextCategory;
  bool switchtoggle = false;
  int selectedTransportId = 0;
  int ?ID;
  int totalPrice = 0;
  int totalOfferPrice = 0;
  CheckSetingModel?checkSetingModel;
  RestaurantReservationAvailabilityModel?restaurantReservationAvailabilityModel;
  ShowAvailableTransportationModel ?showAvailableTransportationModel;
  RestaurantPaymentAvailabilityModel?restaurantPaymentAvailabilityModel;
  ExternalOrderModel?externalOrderModel;
  CategoryModel? categoryModel;
  ProductsModel?productsModel;
  AddAddressModel?addAddressModel;
  ShowOfferDetails?showOfferDetails;
  ChangePriceByTypeModel?changePriceByTypeModel;
  DetailsProductModel ?detailsProductModel;
  ShowAvailableOfferModel?showAvailableOfferModel;
  ShowAddressModel?showAddressModel;
  TransportationCostModel?transportationCostModel;
  ShowAllProductsModel?showAllProductsModel;
  MyOrdersModel?myOrdersModel;
  MyOrderDetailsModel?myOrderDetailsModel;
  ShowUserReservationModel ?showUserReservationModel;
  ShowAllCommentsModel?showAllCommentsModel;
  SearchProductModel?searchProductModel;
  List<ShowAddressModel> showAddressModelList=[];
  List<Reservation> res = [];
  List<SearchProductModel> finalSearch = [];
  TableModel ?tableModel;
  double amountOfPayment=0;
  final dataController = TextEditingController();
  DateTime selectedDate = DateTime.now();
void toggleSwitch(bool ? value)
{
  switchtoggle=value!;
 emit(SuccessChangeToggleSwitchState()) ;
}

  Reservation?reservation;
  List<String> comments = [
    ' يكسنتى منستيمنةب سنمسةي كسمثنةي  صث خيسنءتؤى نيت يننةي يمنين نييىي نكيصة منيمسيح صةي ميميم منخيسنءتؤى نيت يننةي يمنين نييىي نكيصة منيمسيح صةي ميميم من',
    'تطبيق رائع',
    'Nice work!',
    'Interesting discussion.',
    'Interesting discussion.',
    'Interesting discussion.',
    'Interesting discussion.',
    'Interesting discussion.',
    'Interesting discussion.',
    'Looking forward to more!'
  ];

  void getCategory() {
    emit(LoadingGetCategoryState());
    DioHelper.getData(
        url: 'ShowCategory',
       ).then((value) {
      categoryModel = CategoryModel.fromJson(value.data);
      emit(SuccessGetCategoryState());
      print(categoryModel!.data?[0].categoryName);
    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorGetCategoryState());
    });
  }

  void postShowProducts({required int ?id}) {
    emit(LoadingShowProductsState());
    DioHelper.postData(
        url: 'Filter',
        data: {'id': id}).then((value) {
      productsModel = ProductsModel.fromJson(value.data);
      emit(SuccessShowProductsState());
      print("########${productsModel?.data![0].id}");
    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorShowProductsState());
    });
  }
  void getShowAllProducts() {
    emit(LoadingShowAllProductsState());
    DioHelper.getData(
        url: 'Showproduct',
       ).then((value) {
      showAllProductsModel = ShowAllProductsModel.fromJson(value.data);
      emit(SuccessShowAllProductsState());
    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorShowAllProductsState());
    });
  }
  void postShowDetailsOFProducts() {
    emit(LoadingShowDetailsOfProductsState());
    DioHelper.postData(
        url: 'showDetails',
        data: {'id': ID}).then((value) {
      detailsProductModel = DetailsProductModel.fromJson(value.data);
      emit(SuccessShowDetailsOfProductsState());
      //print(detailsProductModel?.data?.productName);
    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorShowDetailsOfProductsState());
    });
  }
  void restaurantPaymentAvailability() {
    emit(LoadingRestaurantPaymentAvailabilityState());
    DioHelper.postData(
        url: 'showpaymentstatus',
        ).then((value) {
      restaurantPaymentAvailabilityModel = RestaurantPaymentAvailabilityModel.fromJson(value.data);
      emit(SuccessRestaurantPaymentAvailabilityState());
      print(restaurantPaymentAvailabilityModel?.status);
    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorRestaurantPaymentAvailabilityState());
    });
  }
  void restaurantReservationAvailability() {
    emit(LoadingRestaurantReservationAvailabilityState());
    DioHelper.postData(
      url: 'Showreservation',
    ).then((value) {
      restaurantReservationAvailabilityModel = RestaurantReservationAvailabilityModel.fromJson(value.data);
      emit(SuccessRestaurantReservationAvailabilityState());
      print(restaurantReservationAvailabilityModel?.data);
    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorRestaurantReservationAvailabilityState());
    });
  }
  void CheckSeting (){
    emit(LoadingRestaurantOrderAvailabilityState());
    DioHelper.getData(
      url: 'Setting/checkSeting',
    ).then((value) {
      try {
        print('valueeeeeee type: ${value.data.runtimeType}');
        print('response data: ${value.data}');

        checkSetingModel = CheckSetingModel.fromJson(value.data);

        emit(SuccessRestaurantOrderAvailabilityState());
      } catch (e) {
        print('Error parsing JSON: $e');

        emit(ErrorRestaurantOrderAvailabilityState());
      }
    }).catchError((error) {
      print('errrrrrrrrrrrrrrrrrors${error.toString()}');
      emit(ErrorRestaurantOrderAvailabilityState());
    });
  }


  void sendOrder({required List<Map<String, dynamic>> cartData, required List<Map<String, dynamic>> cartOfferData, required int tableNum, String ? notes}) {
    emit(LoadingSendOrderState());
    Map<String, dynamic> requestData = {
      "table_number": tableNum,
    "notes":notes,
    "products": cartData.map((item) {
    return {
    "product_name": item["product_name"],
    "price_per_one": item["price_per_one"],
    "amount": item["amount"],
    };
    }).toList(),
    "offers": cartOfferData.map((item) {
    return {
    "offer_id": item["offer_id"],
    "amount": item["amount"],
    };
    }).toList()
    };
print("ggggggggggggggggggggg$requestData");
    DioHelper.postData(
      url: 'store',
      data: requestData,
    ).then((value) {
      print(value.data);
      emit(SuccessSendOrderState());
    }).catchError((error) {
      print(error.toString());
      print("error.response!.data : ${error.response!.data}");
      emit(ErrorSendOrderState());
    });
  }
  void sendExternalOrder ({required List<Map<String, dynamic>> cartData, required List<Map<String, dynamic>> cartOfferData,required int addressId,required int cityId,required int transportId, String ? notes}) {
    emit(LoadingSendExternalOrderState());
print("transportId$transportId");
    Map<String, dynamic> requestData = {
      "address_id": addressId,
      "transport_id":transportId,
      "city_id":cityId,
      "notes":notes,
      "products": cartData.map((item) {
        return {
          "product_name": item["product_name"],
          "price_per_one": item["price_per_one"],
          "amount": item["amount"],
        };
      }).toList(),
      "offers": cartOfferData.map((item) {
        return {
          "offer_id": item["offer_id"],
          "amount": item["amount"],
        };
      }).toList()
    };

    DioHelper.postDataWithToken(
      url: 'External/store',
      data: requestData,
    ).then((value) {

      externalOrderModel = ExternalOrderModel.fromJson(value.data);
      print('ExternalExternalOrderModel${externalOrderModel?.id}');
      emit(SuccessSendExternalOrderState());
    }).catchError((error) {
      print(error.toString());
      print("error.response!.data : ${error.response!.data}");
      emit(ErrorSendExternalOrderState());
    });
  }

  void addAddress({required String city,required String street,required String building,required String floor,required String details}) {
    emit(LoadingAddAddressState());
    DioHelper.postDataWithToken(
        url: 'Address/storeaddress',
        data: {'city': city,
          'street':street,
          'building':building,
          'floor':floor,
          'details':details,

        }).then((value) {
      addAddressModel = AddAddressModel.fromJson(value.data);
      emit(SuccessAddAddressState());

    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorAddAddressState());
    });
  }
  void showAddresses() {
    emit(LoadingShowAddressState());
    DioHelper.postDataWithToken(
        url: 'Address/showAddress',
        ).then((value) {
      List<dynamic> dataList = value.data;
       showAddressModelList = ShowAddressModel.fromJsonList(dataList);


      emit(SuccessShowAddressState());


    }).catchError((error) {
      emit(ErrorShowAddressState());
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");

    });
  }
  void showTransportationCost({required int city_id,required int transport_id}) {
    emit(LoadingShowTransportationCostState());
    DioHelper.postData(
        url: 'Selecttransport',
        data: {
          'city_id': city_id,
          'transport_id': transport_id,
        }).then((value) {
      transportationCostModel = TransportationCostModel.fromJson(value.data);
      emit(SuccessShowTransportationCostState());
      print(transportationCostModel?.data);
    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorShowTransportationCostState());
    });
  }
  void showAvailableTransportation() {
    emit(LoadingShowAVTransportationState());
    DioHelper.getData(
        url: 'showtransport',
      ).then((value) {
      showAvailableTransportationModel = ShowAvailableTransportationModel.fromJson(value.data);
      emit(SuccessShowAVTransportationState());
     // print(showAvailableTransportationModel?.data?[0].transport);
    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorShowAVTransportationState());
    });
  }

  // void postChangePriceByTypeOFProducts({required int id}) {
  //   emit(LoadingChangePriceByTypeOfProductsState());
  //   DioHelper.postData(
  //       url: 'ChangeType',
  //       data: {'id': id}).then((value) {
  //     changePriceByTypeModel= ChangePriceByTypeModel.fromJson(value.data);
  //     emit(SuccessChangePriceByTypeOfProductsState());
  //    print(changePriceByTypeModel?.data?.price);
  //   }).catchError((error) {
  //     print(error.toString());
  //
  //     print("error.response!.data : ${error.response!.data}");
  //     emit(ErrorChangePriceByTypeOfProductsState());
  //   });
  // }
  void addRating({required double rate}){
    emit(LoadingAddRatingState());
    DioHelper.postDataWithToken(
      token: CacheHelper.get(key: "tokenUser"),
        url: 'AddRating',
        data: {'product_id': ID,'rating':rate}).then((value) {


      emit(SuccessAddRatingState());
     // print(value.data.toString());

    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorAddRatingState());
    });
  }
  void payment({required int orderId}){
    emit(LoadingPaymentState());
    DioHelper.postData(

        url: 'Invoice/update',
        data: {'order_id': orderId,}).then((value) {


      emit(SuccessPaymentState());
      // print(value.data.toString());

    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorPaymentState());
    });
  }
  void showAllComments(){
    emit(LoadingShowAllCommentsState());
    DioHelper.postData(

        url: 'showComment',
        data: {'product_id': ID,}).then((value) {
      showAllCommentsModel = ShowAllCommentsModel.fromJson(value.data);
      // print("XXXXXXXXXXx${showAllCommentsModel?.data?[0].content}");

      emit(SuccessShowAllCommentsState());


    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorShowAllCommentsState());
    });
  }
  void addComment({required String comment}){
    emit(LoadingAddCommentState());
    DioHelper.postDataWithToken(

        url: 'AddComment',
        data: {'product_id': ID,'content':comment}).then((value) {
     print(value.data);

      emit(SuccessAddCommentState());


    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorAddCommentState());
    });
  }
  void deleteComment({required int id}){
    emit(LoadingDeleteCommentState());
    DioHelper.postDataWithToken(

        url: 'deleteComment',
        data: {'id': id,}).then((value) {
      print(value.data);

      emit(SuccessDeleteCommentState());


    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorDeleteCommentState());
    });
  }
  void editComment({required int id,required String comment}){
    emit(LoadingEditCommentState());
    DioHelper.postDataWithToken(

        url: 'EditComment',
        data: {'id': id,'content':comment}).then((value) {
      print(value.data);

      emit(SuccessEditCommentState());


    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorEditCommentState());
    });
  }
  void searchProduct({required String name}){
    if (name.isEmpty) {
      finalSearch = [];
      emit(SuccessSearchState());
      return;
    }
    emit(LoadingSearchState());
    DioHelper.postData(

        url: 'Search',
        data: {'name': name,}).then((value) {

List<SearchProductModel>searchList=(value.data as List).map((item)=>SearchProductModel.fromJson(item)).toList();
finalSearch=searchList;
      emit(SuccessSearchState());


    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorSearchState());
    });
  }
  void postShowMyOrders() {
    emit(LoadingShowMyOrdersState());
    DioHelper.postDataWithToken(
        url: 'OrderDetalis/getUnpaidOrdersByUserId',
       ).then((value) {
      myOrdersModel = MyOrdersModel.fromJson(value.data);
      emit(SuccessShowMyOrdersState());

    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorShowMyOrdersState());
    });
  }
  void postShowDetailsOfMyOrder({required int id}) {
    emit(LoadingShowDetailsOfMyOrdersState());
    DioHelper.postDataWithToken(
      url: 'OrderDetalis/orderDetalis',
      data: {'order_id': id,}
    ).then((value) {
      myOrderDetailsModel = MyOrderDetailsModel.fromJson(value.data);
      emit(SuccessShowDetailsOfMyOrdersState());
      print(myOrderDetailsModel?.massage!.order!.id);
    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorShowDetailsOfMyOrdersState());
    });
  }
  void postShowAvailableOffer() {
    emit(LoadingShowAvailableOfferState());
    DioHelper.postData(
        url: 'offers/index',

    ).then((value) {
      showAvailableOfferModel = ShowAvailableOfferModel.fromJson(value.data);
      emit(SuccessShowAvailableOfferState());

    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorShowAvailableOfferState());
    });
  }
  void postShowOfferDetails({required int id}) {
    emit(LoadingShowOfferDetailsState());
    DioHelper.postDataWithToken(
      url: 'offersDetalis/show',
        data: {'id': id,}

    ).then((value) {
      showOfferDetails = ShowOfferDetails.fromJson(value.data);
      emit(SuccessShowOfferDetailsState());
      print("88888888888888888${showOfferDetails?.totalPrice}");
    }).catchError((error) {
      print(error.toString());

      print("error.response!.data : ${error.response!.data}");
      emit(ErrorShowOfferDetailsState());
    });
  }
  void postDatawhithouttoken({
    required String chairController,
    required DateTime date,
    required int selectedItemValue,
  }) {
    emit(LoadingRecervationState());
    String isoFormattedDate = date.toIso8601String();
    DioHelper.postData(
      url: 'time',
      // Replace with your actual domain and endpoint
      data: {
        'Date': isoFormattedDate,
        'persons': chairController,
        'table_status': selectedItemValue,
      },
    ).then((value) {
      // تحقق من نوع البيانات المستلمة
      print('valueeeeeee type: ${value.data.runtimeType}');
      if (value.data is List) {
        // تحويل كل عنصر في القائمة إلى كائن Reservation
        List<Reservation> reservations = (value.data as List).map((item) => Reservation.fromJson(item)).toList();
        print('dataaaaaaaaaaaa${reservations}');
        // Handle success response
        emit(SuccessRecervationState(reservations));
      } else {
        print('Unexpected data format: ${value.data}');
        emit(ErrorRecervationState());
      }
    }).catchError((error) {
      print('errrrrrrrrrrrrrrrrrors${error.toString()}');
      emit(ErrorRecervationState());
    });
  }
  void postDatatoken({
    required String chairController,
    required DateTime date,
    required int selectedItemValue,
    required int? timeId,
  }) {
    emit(LoadingTimeRecervationState());
    String isoFormattedDate = date.toIso8601String();
    DioHelper.postDataWithToken(
      url: 'AddReservation',
      data: {
        'Date': isoFormattedDate,
        'persons': chairController,
        'table_status': selectedItemValue,
        'time_id': timeId,
      },
    ).then((value) {
      try {
        print('valueeeeeee type: ${value.data.runtimeType}');
        print('response data: ${value.data}');
        if (value.data is Map<String, dynamic>) {
          var response = value.data as Map<String, dynamic>;
          if (response.containsKey('massage') && response['massage'] is Map<String, dynamic>) {
            var massage = response['massage'] as Map<String, dynamic>;
            if (massage.containsKey('data') && massage['data'] is Map<String, dynamic>) {
              var data = massage['data'] as Map<String, dynamic>;
              TableModel tableModel = TableModel.fromJson(response);
              print('dataaaaaaaaaaaa: ${tableModel.toJson()}');
              emit(SuccessTimeRecervationState(tableModel:tableModel));
            } else {
              throw FormatException('Unexpected JSON format: missing or invalid "data" field');
            }
          } else {
            throw FormatException('Unexpected JSON format: missing or invalid "massage" field');
          }
        } else {
          throw FormatException('Response is not a valid JSON object');
        }
      } catch (e) {
        print('Error parsing JSON: $e');
        emit(ErrorTimeRecervationState());
      }
    }).catchError((error) {
      print('errrrrrrrrrrrrrrrrrors${error.toString()}');
      emit(ErrorTimeRecervationState());
    });
  }



  void postDataToken() {
    emit(LoadingShowUserReservationState());
    DioHelper.postDataWithToken(
      url: 'ShowuserReservation',
    ).then((value) {
      try {
        print('valueeeeeee type: ${value.data.runtimeType}');
        print('response data: ${value.data}');

        showUserReservationModel = ShowUserReservationModel.fromJson(value.data);
        // print('dataaaaaaaaaaaa: ${showUserReservationModel.toJson()}');
        emit(SuccessShowUserReservationState());
      } catch (e) {
        print('Error parsing JSON: $e');
        emit(ErrorShowUserReservationState());
      }
    }).catchError((error) {
      print('errrrrrrrrrrrrrrrrrors${error.toString()}');
      emit(ErrorShowUserReservationState());
    });
  }
  List<DetailsProductModel> cartItems = [];

  void addToCart(DetailsProductModel detailsProductModel) {

    cartItems.add(detailsProductModel);
    totalPrice += detailsProductModel!.data!.price!;
    emit(addedToCart());

  }
  void RemoveItemFromCart(index) {
    var removedItem = cartItems.removeAt(index);
    totalPrice -= removedItem.data!.price!; // Subtract the price of the removed item
    emit(RemoveFromCart());

  }
  List<ShowOfferDetails> cartOfferItems = [];

  void addOfferToCart(ShowOfferDetails showOfferDetails) {

    cartOfferItems.add(showOfferDetails);
    totalOfferPrice += showOfferDetails!.totalPrice!;
    emit(addedOfferToCart());

  }
  void RemoveOfferItemFromCart(index) {
    var removedItem = cartOfferItems.removeAt(index);
    totalOfferPrice -= removedItem.totalPrice!;
    emit(RemoveOfferFromCart());

  }
  // void addComment(TextEditingController textEditingController) {
  //   comments.add(textEditingController.text);
  //   emit(AddCommentSuccessfully());
  //
  // }
  void clearCart() {
    cartItems.clear();
    cartOfferItems.clear();
    totalPrice = 0;
    totalOfferPrice = 0;
    selectedTransportId = 0;
    transportationCostModel?.data=0;
    emit(CartCleared());
  }
  createPaymentIntent({required String amount,required String currency}) async {
    // try {
    //   // الاتصال بـ Laravel لإنشاء PaymentIntent
    //   Response response = await _dio.post(
    //     'http://your-server-ip/api/create-payment-intent',
    //     data: {
    //       'amount': amount,
    //       'currency': currency,
    //     },
    //     options: Options(
    //       headers: {
    //         'Authorization': 'Bearer your_backend_secret_key',
    //       },
    //     ),
    //   );
    //
    //   return response.data;
    // } catch (err) {
    //   print('Error charging user: ${err.toString()}');
    // }
   DioHelper.postDataWithToken(
       url: 'create-payment-intent',
       data: {'amount': amount,
         'currency':currency
       }).then((value) {
    print(value);
   }).catchError((error) {
     print(error.toString());

     print("error.response!.data : ${error.response!.data}");

   });
  }

}
