import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:getwidget/getwidget.dart';
import 'package:iconify_flutter_plus/iconify_flutter_plus.dart';
import 'package:iconify_flutter_plus/icons/ic.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';
import '../manager/social_media_cubit.dart';

class SocialMediaLinksView extends StatelessWidget {
  const SocialMediaLinksView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              BlocProvider(
                create: (context) => di<SocialMediaCubit>()..getSocialMediaLinks(),
                child: BlocBuilder<SocialMediaCubit, SocialMediaStates>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      loading: () {
                        return Column(
                          children: [
                            hGap120,
                            Skeletonizer(
                              child: GFListTile(
                                avatar: Icon(
                                  MdiIcons.facebook,
                                  color: context.customColors.onSecondary,
                                ),
                                color: context.customColors.primaryColor,
                                title: Text(S.of(context).facebook),
                                onTap: () => IntentUtils.openBrowserURL(
                                  url: "Facebook",
                                ),
                              ),
                            ),
                            Skeletonizer(
                              child: GFListTile(
                                avatar: Icon(
                                  MdiIcons.twitter,
                                  color: context.customColors.onSecondary,
                                ),
                                color: context.customColors.primaryColor,
                                title: Text(S.of(context).twitter),
                                onTap: () => IntentUtils.openBrowserURL(
                                  url: "Twitter",
                                ),
                              ),
                            ),
                            Skeletonizer(
                              child: GFListTile(
                                avatar: Icon(
                                  MdiIcons.youtube,
                                  color: context.customColors.onSecondary,
                                ),
                                color: context.customColors.primaryColor,
                                title: Text(S.of(context).youtube),
                                onTap: () => IntentUtils.openBrowserURL(
                                  url: "YouTube",
                                ),
                              ),
                            ),
                            Skeletonizer(
                              child: GFListTile(
                                avatar: Icon(
                                  MdiIcons.instagram,
                                  color: context.customColors.onSecondary,
                                ),
                                color: context.customColors.primaryColor,
                                title: Text(S.of(context).instagram),
                                onTap: () => IntentUtils.openBrowserURL(
                                  url: "Instagram",
                                ),
                              ),
                            ),
                            Skeletonizer(
                              child: GFListTile(
                                avatar: Icon(
                                  MdiIcons.snapchat,
                                  color: context.customColors.onSecondary,
                                ),
                                color: context.customColors.primaryColor,
                                title: Text(S.of(context).snapchat),
                                onTap: () => IntentUtils.openBrowserURL(
                                  url: "Snapchat",
                                ),
                              ),
                            ),
                            Skeletonizer(
                              child: GFListTile(
                                avatar: Iconify(
                                  Ic.baseline_tiktok,
                                  color: context.customColors.onSecondary,
                                ),
                                color: context.customColors.primaryColor,
                                title: Text(S.of(context).tiktok),
                                onTap: () => IntentUtils.openBrowserURL(
                                  url: "Tiktok",
                                ),
                              ),
                            ),
                            Skeletonizer(
                              child: GFListTile(
                                avatar: Icon(
                                  MdiIcons.pinterest,
                                  color: context.customColors.onSecondary,
                                ),
                                color: context.customColors.primaryColor,
                                title: Text(S.of(context).pinterest),
                                onTap: () => IntentUtils.openBrowserURL(
                                  url: "Pinterest",
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                      error: (failure) => StateErrorWidget(failure: failure),
                      success: (socialMediaLinks) {
                        return Column(
                          children: [
                            hGap120,
                            GFListTile(
                              avatar: Icon(
                                MdiIcons.facebook,
                                color: context.customColors.onSecondary,
                              ),
                              color: context.customColors.primaryColor,
                              title: Text(S.of(context).facebook),
                              onTap: () => IntentUtils.openBrowserURL(
                                url: socialMediaLinks.links!.facebook ?? "",
                              ),
                            ),
                            GFListTile(
                              avatar: Icon(
                                MdiIcons.twitter,
                                color: context.customColors.onSecondary,
                              ),
                              color: context.customColors.primaryColor,
                              title: Text(S.of(context).twitter),
                              onTap: () => IntentUtils.openBrowserURL(
                                url: socialMediaLinks.links!.twitter ?? "",
                              ),
                            ),
                            GFListTile(
                              avatar: Icon(
                                MdiIcons.youtube,
                                color: context.customColors.onSecondary,
                              ),
                              color: context.customColors.primaryColor,
                              title: Text(S.of(context).youtube),
                              onTap: () => IntentUtils.openBrowserURL(
                                url: socialMediaLinks.links!.youtube ?? "",
                              ),
                            ),
                            GFListTile(
                              avatar: Icon(
                                MdiIcons.instagram,
                                color: context.customColors.onSecondary,
                              ),
                              color: context.customColors.primaryColor,
                              title: Text(S.of(context).instagram),
                              onTap: () => IntentUtils.openBrowserURL(
                                url: socialMediaLinks.links!.instagram ?? "",
                              ),
                            ),
                            GFListTile(
                              avatar: Icon(
                                MdiIcons.snapchat,
                                color: context.customColors.onSecondary,
                              ),
                              color: context.customColors.primaryColor,
                              title: Text(S.of(context).snapchat),
                              onTap: () => IntentUtils.openBrowserURL(
                                url: socialMediaLinks.links!.snapchat ?? "",
                              ),
                            ),
                            GFListTile(
                              avatar: Iconify(
                                Ic.baseline_tiktok,
                                color: context.customColors.onSecondary,
                              ),
                              color: context.customColors.primaryColor,
                              title: Text(S.of(context).tiktok),
                              onTap: () => IntentUtils.openBrowserURL(
                                url: socialMediaLinks.links!.tiktok ?? "",
                              ),
                            ),
                            GFListTile(
                              avatar: Icon(
                                MdiIcons.pinterest,
                                color: context.customColors.onSecondary,
                              ),
                              color: context.customColors.primaryColor,
                              title: Text(S.of(context).pinterest),
                              onTap: () => IntentUtils.openBrowserURL(
                                url: socialMediaLinks.links!.pinterest ?? "",
                              ),
                            ),
                          ],
                        );
                      },
                      orElse: () => const SizedBox.shrink(),
                    );
                  },
                ),
              ),
              CustomAppBar(
                title: S.of(context).socialMediaLinks,
                onTap: () => context.pop(null),
              ),
            ],
          ) ,
        ),);
  }
}
