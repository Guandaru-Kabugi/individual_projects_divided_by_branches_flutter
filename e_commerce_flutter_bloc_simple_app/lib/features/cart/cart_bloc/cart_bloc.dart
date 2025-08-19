import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:e_commerce_flutter_bloc_simple_app/data/cart_item.dart';
import 'package:e_commerce_flutter_bloc_simple_app/features/home/models/home_products_data_model.dart';
import 'package:flutter/widgets.dart';
import 'package:meta/meta.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartInitial()) {
    on<CartInitialEvent>(cartInitialEvent);
    on<RemoveItemFromCart>(removeItemFromCart);
  }

  FutureOr<void> cartInitialEvent(
    CartInitialEvent event,
    Emitter<CartState> emit,
  ) {
    emit(CartLoadedSuccessState(cartItems: cartItems));
  }

  FutureOr<void> removeItemFromCart(
    RemoveItemFromCart event,
    Emitter<CartState> emit,
  ) {
    final initialLength = cartItems.length;

    cartItems.removeWhere((item) => item.id == event.productDataModel.id);

    final isRemoved = cartItems.length < initialLength;

    emit(CartLoadedSuccessState(cartItems: List.from(cartItems)));

    if (isRemoved) {
      emit(CartItemRemovedActionState());
    }
  }
}
