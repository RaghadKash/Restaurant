import '../../Model/Reservation.dart';
import '../../Model/Timetable.dart';

abstract class CategoryStates {}

class InitialGetCategoryState extends CategoryStates {}
class SuccessGetCategoryState extends CategoryStates {}
class SuccessChangeToggleSwitchState extends CategoryStates {}
class LoadingGetCategoryState extends CategoryStates {}
class ErrorGetCategoryState extends CategoryStates {}
class SuccessShowProductsState extends CategoryStates {}
class LoadingShowProductsState extends CategoryStates {}
class ErrorShowProductsState extends CategoryStates {}
class SuccessShowAllProductsState extends CategoryStates {}
class LoadingShowAllProductsState extends CategoryStates {}
class ErrorShowAllProductsState extends CategoryStates {}
class addedToCart extends CategoryStates {}
class RemoveFromCart extends CategoryStates {}
class addedOfferToCart extends CategoryStates {}
class CartCleared extends CategoryStates {}
class RemoveOfferFromCart extends CategoryStates {}
class SuccessAddAddressState extends CategoryStates {}
class LoadingAddAddressState extends CategoryStates {}
class ErrorAddAddressState extends CategoryStates {}
class SuccessShowDetailsOfProductsState extends CategoryStates {}
class LoadingShowDetailsOfProductsState extends CategoryStates {}
class ErrorShowDetailsOfProductsState extends CategoryStates {}
class SuccessAddRatingState extends CategoryStates {}
class LoadingAddRatingState extends CategoryStates {}
class ErrorAddRatingState extends CategoryStates {}
class SuccessRestaurantPaymentAvailabilityState extends CategoryStates {}
class LoadingRestaurantPaymentAvailabilityState extends CategoryStates {}
class ErrorRestaurantPaymentAvailabilityState extends CategoryStates {}
class SuccessRestaurantReservationAvailabilityState extends CategoryStates {}
class LoadingRestaurantReservationAvailabilityState extends CategoryStates {}
class ErrorRestaurantReservationAvailabilityState extends CategoryStates {}
class SuccessRestaurantOrderAvailabilityState extends CategoryStates {}
class LoadingRestaurantOrderAvailabilityState extends CategoryStates {}
class ErrorRestaurantOrderAvailabilityState extends CategoryStates {}
class SuccessPaymentState extends CategoryStates {}
class LoadingPaymentState extends CategoryStates {}
class ErrorPaymentState extends CategoryStates {}
class SuccessShowAllCommentsState extends CategoryStates {}
class LoadingShowAllCommentsState extends CategoryStates {}
class ErrorShowAllCommentsState extends CategoryStates {}
class SuccessAddCommentState extends CategoryStates {}
class LoadingAddCommentState extends CategoryStates {}
class ErrorAddCommentState extends CategoryStates {}
class SuccessDeleteCommentState extends CategoryStates {}
class LoadingDeleteCommentState extends CategoryStates {}
class ErrorEditCommentState extends CategoryStates {}
class SuccessEditCommentState extends CategoryStates {}
class LoadingEditCommentState extends CategoryStates {}
class ErrorDeleteCommentState extends CategoryStates {}
class SuccessSearchState extends CategoryStates {}
class LoadingSearchState extends CategoryStates {}
class ErrorSearchState extends CategoryStates {}
class SuccessChangePriceByTypeOfProductsState extends CategoryStates {}
class LoadingChangePriceByTypeOfProductsState extends CategoryStates {}
class ErrorChangePriceByTypeOfProductsState extends CategoryStates {}
class AddCommentSuccessfully extends CategoryStates {}
class SuccessSendOrderState extends CategoryStates {}
class LoadingSendOrderState extends CategoryStates {}
class ErrorSendOrderState extends CategoryStates {}
class SuccessSendExternalOrderState extends CategoryStates {}
class LoadingSendExternalOrderState extends CategoryStates {}
class ErrorSendExternalOrderState extends CategoryStates {}
class SuccessShowAddressState extends CategoryStates {}
class LoadingShowAddressState extends CategoryStates {}
class ErrorShowAddressState extends CategoryStates {}
class SuccessShowTransportationCostState extends CategoryStates {}
class LoadingShowTransportationCostState extends CategoryStates {}
class ErrorShowTransportationCostState extends CategoryStates {}
class SuccessShowAVTransportationState extends CategoryStates {}
class LoadingShowAVTransportationState extends CategoryStates {}
class ErrorShowAVTransportationState extends CategoryStates {}
class SuccessShowMyOrdersState extends CategoryStates {}
class LoadingShowMyOrdersState extends CategoryStates {}
class ErrorShowMyOrdersState extends CategoryStates {}
class SuccessShowDetailsOfMyOrdersState extends CategoryStates {}
class LoadingShowDetailsOfMyOrdersState extends CategoryStates {}
class ErrorShowDetailsOfMyOrdersState extends CategoryStates {}
class SuccessShowAvailableOfferState extends CategoryStates {}
class LoadingShowAvailableOfferState extends CategoryStates {}
class ErrorShowAvailableOfferState extends CategoryStates {}
class SuccessShowOfferDetailsState extends CategoryStates {}
class LoadingShowOfferDetailsState extends CategoryStates {}
class ErrorShowOfferDetailsState extends CategoryStates {}
class SuccessRecervationState extends CategoryStates {
  final List<Reservation> reservations;

  SuccessRecervationState(this.reservations);
}
class LoadingRecervationState extends CategoryStates {}
class ErrorRecervationState extends CategoryStates {}
class SuccessTimeRecervationState extends CategoryStates {
  final TableModel tableModel;

  SuccessTimeRecervationState({required this.tableModel});
}
class LoadingTimeRecervationState extends CategoryStates {}
class ErrorTimeRecervationState extends CategoryStates {}
class SuccessShowUserReservationState extends CategoryStates {

}
class LoadingShowUserReservationState extends CategoryStates {}
class ErrorShowUserReservationState extends CategoryStates {}

