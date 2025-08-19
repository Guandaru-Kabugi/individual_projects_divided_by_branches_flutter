import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:e_commerce_flutter_bloc_simple_app/data/cart_item.dart';
import 'package:e_commerce_flutter_bloc_simple_app/data/wishlist_item.dart';
import 'package:e_commerce_flutter_bloc_simple_app/features/home/models/home_products_data_model.dart';
import 'package:meta/meta.dart';

part 'wishlist_event.dart';
part 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  WishlistBloc() : super(WishlistInitial()) {
    on<WishListInitialEvent>(wishListInitialEvent);
    on<RemoveItemFromWishListEvent>(removeItemFromWishListEvent);
  }

  
  //return a list of items in initial build
  FutureOr<void> wishListInitialEvent(WishListInitialEvent event, Emitter<WishlistState> emit) {
    emit(WishListLoadedSuccessState(wishListItems: wishListItems));
  }

  FutureOr<void> removeItemFromWishListEvent(RemoveItemFromWishListEvent event, Emitter<WishlistState> emit) {
    final initialLength = wishListItems.length;
    wishListItems.removeWhere((item){
      return item.id == event.productDataModel.id;});
    bool isRemoved = cartItems.length< initialLength;
    emit(WishListLoadedSuccessState(wishListItems: List.from(wishListItems)));
    if (isRemoved) {
      emit(RemoveItemFromWishListState());
    }
    


  }
}
