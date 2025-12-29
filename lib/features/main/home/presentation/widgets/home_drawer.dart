import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iconify_flutter_plus/iconify_flutter_plus.dart';
import 'package:iconify_flutter_plus/icons/ph.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../core/core.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../generated/l10n.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsDirectional.only(bottom: Dimensions.p64),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  top: Dimensions.p64,
                  start: Dimensions.p16,
                  end: Dimensions.p16,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SizedBox(
                          width: context.queryWidth * 0.05,
                        ),
                        Container(
                          height: 80.r,
                          width: 80.r,
                          padding: const EdgeInsets.all(Dimensions.p8),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: context.customColors.primaryColor.shade300,
                          ),
                          child: UserDataUtils.instance?.avatar == null ||
                                  AppVars.isLoggedIn == false
                              ? SvgPicture.asset(
                                  AppImages.svgs.avatarPlaceholder.path,
                                  height: 30.r,
                                  width: 20.r,
                                )
                              : CachedNetworkImageWrapper(
                                  imageUrl:
                                      "${ApiConstants.imageUrl}${UserDataUtils.instance?.avatar ?? ""}",
                                  height: 30.r,
                                  width: 20.r,
                                  fit: BoxFit.cover,
                                ),
                        ),
                        customDrawerIcon(
                          context: context,
                          icon: MdiIcons.bellRing,
                          onTap: () => context.pushNamed(notificationsPageRoute),
                        ),
                      ],
                    ),
                    AppVars.isLoggedIn
                        ? const SizedBox.shrink()
                        : Column(
                            children: [
                              hGap10,
                              CustomBtn(
                                stream: Stream.value(true),
                                condition: true,
                                label: S.of(context).registerAsUser,
                                onPressed: () =>
                                    context.pushNamed(registerPageRoute),
                                fgColor: context.customColors.onPrimary,
                              ),
                              hGap10,
                              CustomBtn(
                                stream: Stream.value(true),
                                condition: true,
                                label: S.of(context).registerAsOffice,
                                onPressed: () =>
                                    context.pushNamed(officeRegisterPageRoute),
                                fgColor: context.customColors.onPrimary,
                              ),
                              hGap10,
                            ],
                          )
                    /* hGap20,
                    CustomBtn(
                      stream: Stream.value(true),
                      condition: true,
                      label: "Login as an individual",
                      onPressed: () {},
                    ),
                    hGap20,
                    CustomBtn(
                      stream: Stream.value(true),
                      condition: true,
                      label: "Login as a real estate office",
                      onPressed: () {},
                    ),*/
                  ],
                ),
              ),
              hGap20,
              const Divider(),
              hGap20,
              customDrawerItem(
                title: S.of(context).engineeringOffices,
                onTap: () => context.pushNamed(allOfficesPageRoute),
              ),
              customDrawerItem(
                title: S.of(context).constructionCompanies,
                onTap: () => context.pushNamed(allCompaniesPageRoute),
              ),
              AppVars.isLoggedIn
                  ? customDrawerItem(
                      title: S.of(context).featuredAds,
                      onTap: () => context.pushNamed(featuredAdsPageRoute),
                    )
                  : const SizedBox.shrink(),
              customDrawerItem(
                title: S.of(context).legalDivisions,
                onTap: () => context.pushNamed(legalDivisionsPageRoute),
              ),
              customDrawerItem(
                title: S.of(context).aboutUs,
                onTap: () => context.pushNamed(aboutUsPageRoute),
              ),
              AppVars.isLoggedIn
                  ? customDrawerItem(
                      title: S.of(context).bookmarks,
                      onTap: () => context.pushNamed(bookmarksPageRoute),
                    )
                  : const SizedBox.shrink(),
              customDrawerItem(
                title: S.of(context).contactUs,
                onTap: () => context.pushNamed(contactUsPageRoute),
              ),
              AppVars.isLoggedIn
                  ? customDrawerItem(
                      title: S.of(context).others,
                      onTap: () => context.pushNamed(settingsPageRoute),
                    )
                  : const SizedBox.shrink(),
              hGap20,
              Align(
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: Dimensions.m16),
                  child: Wrap(
                    spacing: Dimensions.p5,
                    runSpacing: Dimensions.p5,
                    children: [
                      customDrawerIcon(
                        icon: MdiIcons.facebook,
                        context: context,
                        onTap: () => IntentUtils.openBrowserURL(
                          url: AppVars.socialMediaLinks.links!.facebook ?? "",
                        ),
                      ),
                      wGap20,
                      customDrawerIcon(
                        icon: MdiIcons.instagram,
                        context: context,
                        onTap: () => IntentUtils.openBrowserURL(
                          url: AppVars.socialMediaLinks.links!.instagram ?? "",
                        ),
                      ),
                      wGap20,
                      customTikTokIcon(
                        context: context,
                        onTap: () => IntentUtils.openBrowserURL(
                          url: AppVars.socialMediaLinks.links!.tiktok ?? "",
                        ),
                      ),
                      wGap20,
                      customDrawerIcon(
                        icon: MdiIcons.youtube,
                        context: context,
                        onTap: () => IntentUtils.openBrowserURL(
                          url: AppVars.socialMediaLinks.links!.youtube ?? "",
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget customDrawerItem({required String title, required VoidCallback onTap}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      GestureDetector(
        onTap: onTap,
        child: Padding(
          padding:
              const EdgeInsetsDirectional.symmetric(horizontal: Dimensions.p16),
          child: Text(
            title,
            style: CustomTextStyle.kTextStyleF16.copyWith(
              fontWeight: Dimensions.w700Bold,
              color: Colors.black
            ),
          ),
        ),
      ),
      hGap10,
      const Divider(),
    ],
  );
}

Widget customDrawerIcon(
    {required BuildContext context,
    required icon,
    required VoidCallback onTap}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsetsDirectional.all(Dimensions.p8),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.customColors.secondaryColor,
      ),
      child: Icon(
        icon,
        color: context.customColors.accentColor,
      ),
    ),
  );
}

Widget customTikTokIcon(
    {required BuildContext context, required VoidCallback onTap}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
        padding: const EdgeInsetsDirectional.all(Dimensions.p8),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: context.customColors.secondaryColor,
        ),
        child: Iconify(
          Ph.tiktok_logo_fill,
          color: context.customColors.accentColor,
        )),
  );
}
