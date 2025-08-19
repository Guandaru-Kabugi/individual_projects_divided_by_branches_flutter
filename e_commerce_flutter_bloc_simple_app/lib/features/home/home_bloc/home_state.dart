part of 'home_bloc.dart';

@immutable
abstract class HomeState {} //build ui
//action like navigation
abstract class HomeActionState extends HomeState{}

final class HomeInitial extends HomeState {}

class HomeLoadingState extends HomeState{}
class HomeLoadedSuccessState extends HomeState{
  final List<ProductDataModel> products;

  HomeLoadedSuccessState({required this.products});
}
class HomeErrorState extends HomeState{}

class HomeUpdatedListProductsState extends HomeState{
   final List<ProductDataModel> products;

  HomeUpdatedListProductsState({required this.products});

}
class HomeIconChangeState extends HomeState{
  final List<ProductDataModel> products;

  HomeIconChangeState({required this.products});
}

class HomeNavigateToWishListPage extends HomeActionState{}
class HomeNavigateToCartPage extends HomeActionState{}

class HomeProductItemAddedToWishListActionState extends HomeActionState{}
class HomeProductItemAddedToCartActionState extends HomeActionState{}

// handles favorite removal and addition
class HomeProductAddedToFavoritesActionState extends HomeActionState{
  final List<ProductDataModel> products;
  HomeProductAddedToFavoritesActionState({required this.products});
}

class HomeProductRemovedFromFavoritesActionState extends HomeActionState{
  final List<ProductDataModel> products;
  HomeProductRemovedFromFavoritesActionState({required this.products});
}

class HomeProductAlreadyInCartActionState extends HomeActionState {}
class HomeProductAlreadyInWishListActionState extends HomeActionState {}



