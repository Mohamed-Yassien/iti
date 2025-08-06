import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/models/welcome_screen_entity.dart';

part 'welcome_screen_state.dart';

class WelcomeScreenCubit extends Cubit<WelcomeScreenState> {
  WelcomeScreenCubit() : super(WelcomeScreenInitial());
  List<WelcomeScreenEntity> welcomeScreens = [
    WelcomeScreenEntity(
      image: 'assets/images/OnBoarding-1.png',
      title: "عنوان رقم ",
      description: "مثال لنص يحتوي علي وصف ",
    ),
    WelcomeScreenEntity(
      image: 'assets/images/OnBoarding-2.png',
      title: "عنوان رقم ",
      description: "مثال لنص يحتوي علي وصف ",
    ),
    WelcomeScreenEntity(
      image: 'assets/images/OnBoarding-3.png',
      title: "عنوان رقم ",
      description: "مثال لنص يحتوي علي وصف ",
    ),
    WelcomeScreenEntity(
      image: 'assets/images/OnBoarding-4.png',
      title: "عنوان رقم ",
      description: "مثال لنص يحتوي علي وصف ",
    ),
  ];

  final PageController pageController = PageController();
  int currentPage = 0;
  void changePage(int index) {
    if (index > 2) return;
    currentPage = index;
    emit(ChangeIndexState());
  }

  changePageController(int index, BuildContext context) {
    if (index > 2) {
      return;
    }
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.fastOutSlowIn,
    );
  }
}
