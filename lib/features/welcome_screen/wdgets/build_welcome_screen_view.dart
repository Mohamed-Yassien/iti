part of 'welcome_screen_widgets_imports.dart';

class BuildWelcomeScreenView extends StatelessWidget {
  const BuildWelcomeScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WelcomeScreenCubit, WelcomeScreenState>(
      builder: (context, state) {
        var cubit = context.read<WelcomeScreenCubit>();
        return PageView.builder(
          controller: cubit.pageController,
          itemCount: cubit.welcomeScreens.length,
          onPageChanged: (index) {
            cubit.changePage(index);
          },
          itemBuilder: (context, index) {
            return Stack(
              children: [
                BuildWelcomeScreenItem(model: cubit.welcomeScreens[index]),
                Positioned(
                  bottom: MediaQuery.sizeOf(context).width * .15,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          cubit.welcomeScreens[cubit.currentPage].title,
                          fontSize: 30,
                          weight: FontWeight.w900,
                          color: Colors.white,
                          align: TextAlign.center,
                        ),
                        SizedBox(height: 12),
                        CustomText(
                          cubit.welcomeScreens[cubit.currentPage].description,
                          fontSize: 15,
                          color: Colors.white,
                          weight: FontWeight.w700,
                          align: TextAlign.center,
                        ),
                        SizedBox(height: 40),
                        BuildWelcomePageIndicator(
                          controller: cubit.pageController,
                          count: cubit.welcomeScreens.length,
                        ),
                        SizedBox(height: 60),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomText(
                                "تخطي",
                                fontSize: 16,
                                color: Colors.white,
                                weight: FontWeight.w400,
                                // align: TextAlign.center,
                              ),
                              SizedBox(width: 20),
                              GestureDetector(
                                onTap:
                                    () => cubit.changePageController(
                                      cubit.currentPage + 1,
                                      context,
                                    ),
                                child: Image.asset(
                                  "assets/images/next.png",
                                  width: 70,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
