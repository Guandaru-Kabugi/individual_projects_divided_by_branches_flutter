part of 'cart_bloc.dart';

@immutable
abstract class CartState {}
abstract class CartActionState extends CartState{}

final class CartInitial extends CartState {}

class CartLoadingState extends CartState{}
class CartLoadedSuccessState extends CartState{
  final List<ProductDataModel> cartItems;

  CartLoadedSuccessState({required this.cartItems});
}
class CartErrorState extends CartState{}
class CartItemRemovedActionState extends CartActionState {}



