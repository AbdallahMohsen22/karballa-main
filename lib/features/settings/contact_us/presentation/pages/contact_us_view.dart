import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:getwidget/getwidget.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';
import '../manager/contact_us_cubit.dart';

class ContactUsView extends StatelessWidget {
  const ContactUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            BlocBuilder<ContactUsCubit, ContactUsStates>(
              builder: (context, state) {
                return state.maybeWhen(
                  loading: () {
                    return Column(
                      children: [
                        hGap120,
                        Skeletonizer(
                          child: GFListTile(
                            avatar: Icon(
                              MdiIcons.phone,
                              color: context.customColors.onSecondary,
                            ),
                            color: context.customColors.primaryColor,
                            title: Text(S.of(context).phoneNumber),
                            onTap: () {
                            },
                          ),
                        ),
                        Skeletonizer(
                          child: GFListTile(
                            avatar: Icon(
                              MdiIcons.email,
                              color: context.customColors.onSecondary,
                            ),
                            color: context.customColors.primaryColor,
                            title: Text(S.of(context).email),
                            onTap: () {},
                          ),
                        ),
                        Skeletonizer(
                          child: GFListTile(
                            avatar: Icon(
                              MdiIcons.mapMarker,
                              color: context.customColors.onSecondary,
                            ),
                            color: context.customColors.primaryColor,
                            title: Text(S.of(context).address),
                            onTap: () {
                            },
                          ),
                        ),
                        Skeletonizer(
                          child: GFListTile(
                            avatar: Icon(
                              MdiIcons.whatsapp,
                              color: context.customColors.onSecondary,
                            ),
                            color: context.customColors.primaryColor,
                            title: Text(S.of(context).whatsapp),
                            onTap: () {},
                          ),
                        ),
                      ],
                    );
                  },
                  error: (failure) => StateErrorWidget(failure: failure),
                  success: (state) {
                    return Column(
                      children: [
                        hGap120,
                        GFListTile(
                          avatar: Icon(
                            MdiIcons.phone,
                            color: context.customColors.onSecondary,
                          ),
                          color: context.customColors.primaryColor,
                          title: Text(S.of(context).phoneNumber),
                          subTitle: Text(state.contactData!.phone ?? ""),
                          onTap: () => IntentUtils.makePhoneCall(
                            state.contactData!.phone ?? "",
                          ),
                        ),
                        GFListTile(
                          avatar: Icon(
                            MdiIcons.email,
                            color: context.customColors.onSecondary,
                          ),
                          color: context.customColors.primaryColor,
                          title: Text(S.of(context).email),
                          subTitle: Text(state.contactData!.email ?? ""),
                          onTap: () => IntentUtils.openBrowserURL(
                            url: state.contactData!.email ?? "",
                          ),
                        ),
                        GFListTile(
                          avatar: Icon(
                            MdiIcons.mapMarker,
                            color: context.customColors.onSecondary,
                          ),
                          color: context.customColors.primaryColor,
                          title: Text(S.of(context).address),
                          subTitle: Text(state.contactData!.address ?? ""),
                          onTap: () {
                          },
                        ),
                        GFListTile(
                          avatar: Icon(
                            MdiIcons.whatsapp,
                            color: context.customColors.onSecondary,
                          ),
                          color: context.customColors.primaryColor,
                          title: Text(S.of(context).whatsapp),
                          subTitle: Text(state.contactData!.whatsappNumber ?? ""),
                          onTap: () =>  IntentUtils.openBrowserURL(url: "https://wa.me/${state.contactData!.whatsappNumber}"),
                        ),
                      ],
                    );
                  },
                  orElse: () => const SizedBox.shrink(),
                );
              },
            ),
            CustomAppBar(
              title: S.of(context).contactUs,
              onTap: () => context.pop(null),
            ),
          ],
        ) ,
      ),);
  }
}
