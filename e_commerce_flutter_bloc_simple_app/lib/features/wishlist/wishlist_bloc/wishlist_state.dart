part of 'wishlist_bloc.dart';

@immutable
abstract class WishlistState {}
abstract class WishListActionState extends WishlistState{}

final class WishlistInitial extends WishlistState {} //first ui

class WishListLoadedSuccessState extends WishlistState{
  final List<ProductDataModel> wishListItems;

  WishListLoadedSuccessState({required this.wishListItems});
}

class RemoveItemFromWishListState extends WishListActionState{} //rebuild ui
