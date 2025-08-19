part of 'wishlist_bloc.dart';

@immutable
abstract class WishlistEvent {}

class WishListInitialEvent extends WishlistEvent{}



class RemoveItemFromWishListEvent extends WishlistEvent{
  final ProductDataModel productDataModel;

  RemoveItemFromWishListEvent({required this.productDataModel});
}
