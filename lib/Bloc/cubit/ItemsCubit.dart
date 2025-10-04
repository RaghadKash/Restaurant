// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:untitled5/Bloc/states/ItemsStates.dart';
//
// class ItemsCubit extends Cubit<ItemsStates> {
//   ItemsCubit() : super(InitialItemState());
//
//   static ItemsCubit get(context) => BlocProvider.of(context);
//   List<String> cartItems = [];
//
//   void addToCart() {
//   cartItems.add("Margherita pizza");
//   emit(addedToCart());
//
//   }
//   void RemoveItemFromCart(index) {
//     cartItems.removeAt(index);
//     emit(RemoveFromCart());
//
//   }
// }