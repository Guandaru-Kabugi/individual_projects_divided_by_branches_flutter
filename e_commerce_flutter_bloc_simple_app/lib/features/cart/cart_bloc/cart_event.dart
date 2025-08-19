part of 'cart_bloc.dart';

@immutable
abstract class CartEvent {}

class CartInitialEvent extends CartEvent {}

class RemoveItemFromCart extends CartEvent {
  final ProductDataModel productDataModel;

  RemoveItemFromCart({required this.productDataModel});
  }
