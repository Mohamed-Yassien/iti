part of 'welcome_screen_widgets_imports.dart';

class BuildWelcomePageIndicator extends StatelessWidget {
  const BuildWelcomePageIndicator({
    super.key,
    required this.controller,
    required this.count,
  });

  final PageController controller;
  final int count;

  @override
  Widget build(BuildContext context) {
    return SmoothPageIndicator(
      controller: controller,
      count: count,
      effect: ExpandingDotsEffect(
        dotWidth: 15, // width of non-active dots
        dotHeight: 5,
        spacing: 8,
        radius: 8,
        dotColor: Colors.white,
        activeDotColor: Colors.white,
        paintStyle: PaintingStyle.fill,
      ),
    );
  }
}
