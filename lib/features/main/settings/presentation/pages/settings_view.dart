import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:getwidget/getwidget.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:toastification/toastification.dart';

import '../../../../../core/core.dart';
import '../../../../../generated/l10n.dart';
import '../../data/models/delete_account_model.dart';
import '../manager/delete_account/delete_account_cubit.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.all(Dimensions.p16),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    hGap120,
                    GestureDetector(
                      onTap: () => context.pushNamed(userProfilePageRoute),
                      child: Container(
                        padding: const EdgeInsetsDirectional.all(Dimensions.p8),
                        color: Colors.transparent,
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.all(
                                  Radius.circular(Dimensions.p12)),
                              child: CachedNetworkImageWrapper(
                                imageUrl:
                                    "${ApiConstants.imageUrl}${UserDataUtils.instance!.avatar ?? ""}",
                                height: 75.h,
                                width: 65.w,
                                fit: BoxFit.cover,
                              ),
                            ),
                            wGap5,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  S.of(context).karballa,
                                  style: TextStyle(
                                    color: context.customColors.onSecondary,
                                  ),
                                ),
                                Text(
                                  "${UserDataUtils.instance!.firstName} ${UserDataUtils.instance!.lastName}",
                                  style: TextStyle(
                                    color:
                                        context.customColors.onPrimarySubtitle,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    GFListTile(
                      avatar: Icon(
                        MdiIcons.translateVariant,
                        color: context.customColors.onSecondary,
                      ),
                      color: context.customColors.primaryColor,
                      title: Text(S.of(context).language),
                      onTap: () => context.pushNamed(languagePageRoute),
                    ),
                    GFListTile(
                      avatar: Icon(
                        MdiIcons.advertisements,
                        color: context.customColors.onSecondary,
                      ),
                      color: context.customColors.primaryColor,
                      title: Text(S.of(context).myAds),
                      onTap: () => context.pushNamed(myAdsPageRoute),
                    ),
                    GFListTile(
                      avatar: Icon(
                        MdiIcons.linkVariant,
                        color: context.customColors.onSecondary,
                      ),
                      color: context.customColors.primaryColor,
                      title: Text(S.of(context).socialMediaLinks),
                      onTap: () => context.pushNamed(socialMediaLinksPageRoute),
                    ),
                    BlocProvider(
                      create: (context) => di<DeleteAccountCubit>(),
                      child:
                          BlocConsumer<DeleteAccountCubit, DeleteAccountStates>(
                        listener: (context, state) {
                          state.maybeWhen(
                              orElse: () {},
                              error: (failure) => context
                                ..defaultSnackBar(
                                  title: S
                                      .of(context)
                                      .GeneralMessages_stateError(failure.code),
                                  description: failure.message,
                                  type: ToastificationType.error,
                                ),
                              success: (state) {
                                context
                                  ..defaultSnackBar(
                                    title: S.of(context).success,
                                    description: state.message ?? "",
                                    type: ToastificationType.success,
                                  )
                                  ..pop(null);
                              });
                        },
                        builder: (context, state) {
                          final deleteAccountCubit =
                              DeleteAccountCubit.get(context);
                          return GFListTile(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) => DefaultAlertDialog(
                                  title: S
                                      .of(context)
                                      .areYouSureYouWantToDeleteYourAccount,
                                  btn1: S.of(context).yes,
                                  btn2: S.of(context).no,
                                  onPressed1: () {
                                    deleteAccountCubit.deleteAccount(
                                      const DeleteAccountModel(
                                        // token: UserDataUtils.instance!.accessToken,
                                        method: "delete",
                                      ),
                                    );
                                  },
                                  onPressed2: () {
                                    context.pop(null);
                                  },
                                ),
                              );
                            },
                            avatar: Icon(MdiIcons.deleteAlert,
                                color: AppColors.errorColor),
                            color: context.customColors.primaryColor,
                            title: Text(S.of(context).deleteAccount),
                          );
                        },
                      ),
                    ),
                    GFListTile(
                      avatar: Icon(
                        MdiIcons.logout,
                        color: context.customColors.secondaryColor,
                      ),
                      color: context.customColors.primaryColor,
                      title: Text(S.of(context).logout),
                      onTap: () {
                        AppVars.isLoggedIn = false;
                        CacheHelper.clearAllSecuredData();
                        CacheHelper.clearData();
                        context.pushNamed(loginPageRoute);
                      },
                    ),
                    hGap100,
                  ],
                ),
              ),
            ),
            CustomAppBar(
              title: S.of(context).settings,
              onTap: () => context.pop(null),
            ),
          ],
        ),
      ),
    );
  }
}
