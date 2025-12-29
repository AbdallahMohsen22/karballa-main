import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/core.dart';
import 'core/shared/cubits/app_cubit.dart';
import 'features/onboarding/presentaion/pages/onboarding_view.dart';
import 'gen/assets.gen.dart';
import 'package:app_links/app_links.dart';


class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  late final AppLinks appLinks;

  @override
  void initState() {
    super.initState();
    appLinks = AppLinks();
    _setupDeepLinkHandler();

  }
  Future<void> _setupDeepLinkHandler() async {
    // Handle incoming deep links
    appLinks.uriLinkStream.listen((Uri? uri) {
      if (uri != null) {
        logI('Deep link received: $uri');
        _handleDeepLink(uri);
      }
    });

    // Handle initial deep link
    final Uri? initialLink = await appLinks.getInitialLink();
    if (initialLink != null) {
      logI('Initial deep link: $initialLink');
      _handleDeepLink(initialLink);
    }
  }

  void _handleDeepLink(Uri uri) {
    String productId = "0";

    if (uri.pathSegments.length == 2 && uri.pathSegments[0] == 'product') {
      productId = uri.pathSegments[1];
      if (uri.pathSegments.isEmpty) {
        MaterialPageRoute(builder: (context) => const MainView());
        return;
      }
      context.pushNamed(unitDetailsPageRoute,arguments:UnitDetailsArgs(unitDetails: UnitDetailsEntity(id: int.parse(productId))));
      logI('Deep link received for product ID: $productId');

      return;

    }

    // if (uri.pathSegments.isNotEmpty && uri.pathSegments.first == 'product') {
    //   final productId = uri.pathSegments.last;
    //   if (productId.isNotEmpty) {
    //    context.pushNamed(productPageRoute+productId);
    //   }
    // }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<AppCubit>()..checkRememberMe(),
      child: BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) {
          state.maybeWhen(
            initial: () {
              final phone = CacheHelper.getSecuredString("phone");
              final password = CacheHelper.getSecuredString("pass");
              logI("LoggedIn Phone: $phone, Password: $password");
            },
            loggedIn: () {
              AppVars.isLoggedIn = true;
              context.pushNamed(homePageRoute);
            },
            noCredentials: () {},
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            initial: () =>
                Image.asset(AppImages.images.splash.path, fit: BoxFit.cover),
            loading: () =>
                Image.asset(AppImages.images.splash.path, fit: BoxFit.cover),
            noInternet: () => const NoInternetWidget(),
            onboarding: () => const OnboardingView(),
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
