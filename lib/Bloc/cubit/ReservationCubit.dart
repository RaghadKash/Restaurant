

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Delivery/Model/ShowdeliveryorderModel.dart';
import '../../Delivery/Model/showInvoiceOrderNumberModel.dart';
import '../../Model/CheckSetingModel.dart';
import '../../Model/DeleteReservationModel.dart';
import '../../SharedThing/dio_helper.dart';
import '../../Waiter/ModelWaiter/ChangeActivityModel.dart';
import '../../Waiter/ModelWaiter/ShowWaiterModel.dart';
import '../../Waiter/ModelWaiter/ShowallReservationModel.dart';
import '../../Waiter/ModelWaiter/StatusOrderModel.dart';
import '../../Waiter/ModelWaiter/showInvoiceOrdertableModel.dart';
import '../states/ReservationState.dart';

class ReservationCubit extends Cubit<ReservationState> {

  ReservationCubit() : super(InitialShowAllReservationState());

  static ReservationCubit get(context) => BlocProvider.of(context);

  ShowAllReservationModel? showAllReservationModel;
  DeleteReservationModel? deleteReservationModel;
  CheckSetingModel?checkSetingModel;
  //EditUserReservationModel?editUserReservationModel;
  ShowWaiterModel?showWaiterModel;
  List<ShowWaiterModel> show = [];
  List<ShowDeliveryOrderModel> showdelivery = [];
  StatusOrderModel?statusOrderModel;
  ChangeActivityModel?changeActivityModel;
  ShowInvoiceOrderNumberModel? showInvoiceOrderNumberModel;
  ShowInvoiceOrderTableModel?showInvoiceOrderTableModel;
  ShowDeliveryOrderModel?showDeliveryOrderModel;
  void postDataToken() {
    emit(LoadingShowAllReservationState());
    DioHelper.postDataWithToken(
      url: 'ShowReservation',
    ).then((value) {
      try {
        print('valueeeeeee type: ${value.data.runtimeType}');
        print('response data: ${value.data}');

        showAllReservationModel = ShowAllReservationModel.fromJson(value.data);

        emit(SuccessShowAllReservationState());
      } catch (e) {
        print('Error parsing JSON: $e');

        emit(ErrorShowAllReservationState());
      }
    }).catchError((error) {
      print('errrrrrrrrrrrrrrrrrors${error.toString()}');
      emit(ErrorShowAllReservationState());
    });
  }
  void postDeleteReservation({
    required  int ?id }) {
    emit(LoadingDeleteReservationState());
    DioHelper.postData(
        url: 'DeleteReservation',
        data: {'id': id}).then((value) {
      deleteReservationModel = DeleteReservationModel.fromJson(value.data);
      emit(SuccessDeleteReservationState());
      print(deleteReservationModel?.data);
    }).catchError((error) {
      print(error.toString());
      print("error.response!.data : ${error.response!.data}");
      emit(ErrorDeleteReservationState());
    });
  }

  // void postEditUserReservation({
  //   required String chairController,
  //   required DateTime date,
  //   required int selectedItemValue,
  //   required int? timeId,
  //   required int? id,
  // }) {
  //   emit(LoadingEditUserReservationState());
  //   String isoFormattedDate = date.toIso8601String();
  //   DioHelper.postDatatoken(
  //     url: 'EdituserReservation',
  //     data: {
  //       'Date': isoFormattedDate,
  //       'persons': chairController,
  //       'table_status': selectedItemValue,
  //       'time_id': timeId,
  //       "id":id
  //     },
  //   ).then((value) {
  //     try {
  //       print('valueeeeeee type: ${value.data.runtimeType}');
  //       print('response data: ${value.data}');
  //
  //       editUserReservationModel = EditUserReservationModel.fromJson(value.data);
  //       emit(SuccessEditUserReservationState());
  //     } catch (e) {
  //       print('Error parsing JSON: $e');
  //       emit(ErrorEditUserReservationState());
  //     }
  //   }).catchError((error) {
  //     print('errrrrrrrrrrrrrrrrrors${error.toString()}');
  //     emit(ErrorEditUserReservationState());
  //   });
  // }


  void postShowWaiter() {
    emit(LoadingShowWaiterState());
    DioHelper.postDataWithToken(
      url: 'Auth/show',
    ).then((value) {
      try {
        print('valueeeeeee type: ${value.data.runtimeType}');
        print('response data: ${value.data}');
        List<ShowWaiterModel> showWaiterModel = (value.data as List).map((item) => ShowWaiterModel.fromJson(item)).toList();
        show=showWaiterModel;
        print("rrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr${show.toString()}");
        emit(SuccessShowWaiterState());
      } catch (e) {
        print('Error parsing JSON: $e');
        emit(ErrorShowWaiterState());
      }
    }).catchError((error) {
      print('errrrrrrrrrrrrrrrrrors${error.toString()}');
      emit(ErrorShowWaiterState());
    });
  }
  void postShowDelivery() {
    emit(LoadingShowDeliveryOrderModelState());
    DioHelper.postDataWithToken(
      url: 'Auth/showdeliveryorder',
    ).then((value) {
      try {
        print('valueeeeeee type: ${value.data.runtimeType}');
        print('response data: ${value.data}');
        List<ShowDeliveryOrderModel>showDeliveryOrderModel  = (value.data as List).map((item) => ShowDeliveryOrderModel.fromJson(item)).toList();
        showdelivery=showDeliveryOrderModel;
        print("rrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr${showdelivery.toString()}");
        emit(SuccessShowDeliveryOrderModelState());
      } catch (e) {
        print('Error parsing JSON: $e');
        emit(ErrorShowDeliveryOrderModelState());
      }
    }).catchError((error) {
      print('errrrrrrrrrrrrrrrrrors${error.toString()}');
      emit(ErrorShowDeliveryOrderModelState());
    });
  }



  void postStatusOrder({
    required  int ?id }) {
    emit(LoadingStatusOrderState());
    DioHelper.postDataWithToken(
        url: 'Auth/changestatus',
        data: {'id': id}).then((value) {
      statusOrderModel = StatusOrderModel.fromJson(value.data);
      emit(SuccessStatusOrderState());
      print(statusOrderModel?.data);
    }).catchError((error) {
      print(error.toString());
      print("error.response!.data : ${error.response!.data}");
      emit(ErrorStatusOrderState());
    });
  }
  void postChangeActivity() {
    emit(LoadingChangeActivityState());
    DioHelper.postDataWithToken(
        url: 'Auth/ChangeActivity',
        ).then((value) {
      changeActivityModel = ChangeActivityModel.fromJson(value.data);
      emit(SuccessChangeActivityState());
      print(changeActivityModel?.active);
    }).catchError((error) {
      print(error.toString());
      print("error.response!.data : ${error.response!.data}");
      emit(ErrorChangeActivityState());
    });
  }
  void postDetailsOfDeliveryOrder({required int? order_id}) {
    emit(LoadingDetailsOfDeliveryOrderState());
    DioHelper.postDataWithToken(
      url: 'Invoice/showInvoiceOrderNumber',
        data: {'order_id': order_id}
    ).then((value) {
      try {
        print('valueeeeeee type: ${value.data.runtimeType}');
        print('response data: ${value.data}');
        showInvoiceOrderNumberModel = ShowInvoiceOrderNumberModel.fromJson(value.data);
        emit(SuccessDetailsOfDeliveryOrderState());
      } catch (e) {
        print('Error parsing JSON: $e');
        emit(ErrorDetailsOfDeliveryOrderState());
      }
    }).catchError((error) {
      print('errrrrrrrrrrrrrrrrrors${error.toString()}');
      emit(ErrorDetailsOfDeliveryOrderState());
    });
  }

  void postShowInvoiceOrderTableModel({
    required  int ?tableID }) {
    emit(LoadingShowInvoiceOrderTableModelState());
    DioHelper.postData(
        url: 'Invoice/show',
        data: {'tableID': tableID}).then((value) {
      showInvoiceOrderTableModel = ShowInvoiceOrderTableModel.fromJson(value.data);
      emit(SuccessShowInvoiceOrderTableModelState());
      print(showInvoiceOrderTableModel?.data);
    }).catchError((error) {
      print(error.toString());
      print("error.response!.data : ${error.response!.data}");
      emit(ErrorShowInvoiceOrderTableModelState());
    });
  }



}