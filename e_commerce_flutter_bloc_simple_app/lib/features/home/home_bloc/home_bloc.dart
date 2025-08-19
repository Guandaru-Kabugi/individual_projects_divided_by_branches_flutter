import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:e_commerce_flutter_bloc_simple_app/data/cart_item.dart';
import 'package:e_commerce_flutter_bloc_simple_app/data/wishlist_item.dart';
import 'package:e_commerce_flutter_bloc_simple_app/features/home/mapper/products_map.dart';
import 'package:e_commerce_flutter_bloc_simple_app/features/home/models/home_products_data_model.dart';
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';
class HomeBloc extends Bloc<HomeEvent, HomeState> {

  

  HomeBloc() : super(HomeInitial()) {
    on<HomeInitialEvent>(homeInitialEvent);
    on<HomeProductWishListButtonClickedEvent>(
      homeProductWishListButtonClickedEvent,
    );
    on<HomeProductCartButtonClickedEvent>(homeProductCartButtonClickedEvent);
    on<HomeWishListButtonNavigateEvent>(homeWishListButtonNavigateEvent);
    on<HomeCartButtonNavigateEvent>(homeCartButtonNavigateEvent);
   // on<HomeToggleFavoriteEvent>(homeToggleFavoriteEvent);
  }

  FutureOr<void> homeInitialEvent(
    HomeInitialEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadingState());
    await Future.delayed(Duration(seconds: 3));
    emit(HomeLoadedSuccessState(products: ProductsMap().mapProducts()));
  }

  FutureOr<void> homeProductWishListButtonClickedEvent(
    HomeProductWishListButtonClickedEvent event,
    Emitter<HomeState> emit,
  ) {
    print('Wishlist button clicked');
    final alreadyInWishList = wishListItems.any((item) => item.id == event.clickedProduct.id);
    if (alreadyInWishList) {
      emit(HomeProductAlreadyInWishListActionState());
    }else{
      wishListItems.add(event.clickedProduct);
      emit(HomeProductItemAddedToWishListActionState());
    }
    
  }
FutureOr<void> homeProductCartButtonClickedEvent(
  HomeProductCartButtonClickedEvent event,
  Emitter<HomeState> emit,
) {
  print('product button clicked');

  final alreadyInCart = cartItems.any((item) => item.id == event.clickedProduct.id);

  if (alreadyInCart) {
    emit(HomeProductAlreadyInCartActionState());
  } else {
    cartItems.add(event.clickedProduct);

      emit(HomeProductItemAddedToCartActionState());
    }
  }





  FutureOr<void> homeWishListButtonNavigateEvent(
    HomeWishListButtonNavigateEvent event,
    Emitter<HomeState> emit,
  ) {
    print('wishlist navigate button clicked');
    emit(HomeNavigateToWishListPage());
  }

  FutureOr<void> homeCartButtonNavigateEvent(
    HomeCartButtonNavigateEvent event,
    Emitter<HomeState> emit,
  ) {
    print('product navigate button clicked');
    emit(HomeNavigateToCartPage());
  }

  
}
