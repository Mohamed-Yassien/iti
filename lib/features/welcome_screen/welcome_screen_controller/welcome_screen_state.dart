part of 'welcome_screen_cubit.dart';

@immutable
sealed class WelcomeScreenState {}

final class WelcomeScreenInitial extends WelcomeScreenState {}
final class ChangeIndexState extends WelcomeScreenState {}
