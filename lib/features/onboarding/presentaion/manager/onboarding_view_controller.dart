part of '../pages/onboarding_view.dart';

abstract class OnboardingViewController extends State<OnboardingView> {

  @override
  void initState() {
    super.initState();
    currentIndex = 0;

    // Add a listener after the first frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _indicatorController.addListener(() {
        if (_indicatorController.page != null) {
          setState(() {
            currentIndex = _indicatorController.page!.round();
          });
        }
      });
    });
  }

  @override
  void dispose() {
    _indicatorController.dispose();
    // _carouselController.close();
    super.dispose();
  }

  final _onBoardingData = [
    {
      "img": AppImages.images.onboarding1.path,
      "title": S.current.findTheBestOptionForYourFutureHome,
    },
    {
      "img": AppImages.images.onboarding2.path,
      "title": S.current.findTheBestPlaceToStayAtAGoodPrice,
    },
    {
      "img": AppImages.images.onboarding3.path,
      "title": S.current.rentOutYourPropertyQuicklyWithOneClick,
    },
  ];

  int currentIndex = 0;

   final _indicatorController = PageController();


}
