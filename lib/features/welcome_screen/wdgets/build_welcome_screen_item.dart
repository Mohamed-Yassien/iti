part of 'welcome_screen_widgets_imports.dart';

class BuildWelcomeScreenItem extends StatelessWidget {
  const BuildWelcomeScreenItem({super.key, required this.model});
  final WelcomeScreenEntity model;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(model.image),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
