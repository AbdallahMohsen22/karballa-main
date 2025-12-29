import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:karballa/gen/assets.gen.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:toastification/toastification.dart';

import '../../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/profile_model.dart';
import '../manager/profile_cubit.dart';
import '../widgets/ad_container.dart';
import '../widgets/profile_item.dart';

class UserProfileView extends StatefulWidget {
  const UserProfileView({super.key});

  @override
  State<UserProfileView> createState() => _UserProfileViewState();
}

class _UserProfileViewState extends State<UserProfileView> {
  ImagePicker picker = ImagePicker();

  Future<void> pickImage() async {
    ProfileCubit.get(context).image =
        await picker.pickImage(source: ImageSource.gallery);
    logI(ProfileCubit.get(context).image);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileStates>(
      listener: (context, state) {
        state.maybeWhen(
          success: (state) {
            if (state.success == true) {
              context.defaultSnackBar(
                title: S.of(context).success,
                description: state.message ?? "",
                type: ToastificationType.success,
              );
            } else {
              context.defaultSnackBar(
                title: S.of(context).error,
                description: state.message ?? "",
                type: ToastificationType.error,
              );
            }
          },
          error: (failure) {
            context.defaultSnackBar(
              title: S.of(context).GeneralMessages_stateError(failure.code),
              description: failure.message,
              type: ToastificationType.error,
            );
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final profileCubit = ProfileCubit.get(context);
        return Scaffold(
          body: SafeArea(
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.all(Dimensions.p16),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        hGap120,
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            profileCubit.image != null
                                ? ClipOval(
                                    child: Image.file(
                                      File(profileCubit.image!.path),
                                      height: 150.r,
                                      width: 150.r,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : ClipOval(
                                    child: CachedNetworkImageWrapper(
                                      imageUrl:
                                          "${ApiConstants.imageUrl}${UserDataUtils.instance!.avatar ?? ""}",
                                      height: 150.r,
                                      width: 150.r,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: () {
                                  pickImage();
                                },
                                child: Container(
                                  padding: const EdgeInsetsDirectional.all(
                                      Dimensions.p8),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: context.customColors.secondaryColor,
                                  ),
                                  child: Icon(
                                    MdiIcons.pencil,
                                    color: context.customColors.onPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        hGap10,
                        Text(
                          "${UserDataUtils.instance!.firstName} ${UserDataUtils.instance!.lastName}",
                          style: CustomTextStyle.kTextStyleF14.copyWith(
                            color: context.customColors.onSecondary,
                            fontWeight: Dimensions.w700Bold,
                          ),
                        ),
                        hGap50,
                        const AdContainer(),
                        hGap50,
                        ProfileItem(
                          icon: AppImages.svgs.profile.path,
                          label:
                              "${UserDataUtils.instance!.firstName} ${UserDataUtils.instance!.lastName}",
                        ),
                        hGap10,
                        ProfileItem(
                          icon: AppImages.svgs.phone.path,
                          label: UserDataUtils.instance!.phone ?? "",
                        ),
                        /*hGap10,
                    ProfileItem(
                      icon: AppImages.svgs.email.path,
                      label: "john.doe@karballa.com",
                    ),*/
                        hGap30,
                        CustomBtn(
                          stream: Stream.value(true),
                          condition: state is! Loading,
                          label: "Update Profile",
                          onPressed: () {
                            profileCubit.image != null
                                ? profileCubit.updateProfile(
                                    ProfileModel(
                                      firstName:
                                          UserDataUtils.instance!.firstName,
                                      lastName:
                                          UserDataUtils.instance!.lastName,
                                      phone: UserDataUtils.instance!.phone,
                                      profileImage: profileCubit.image!.path,
                                      method: "put",
                                    ),
                                  )
                                : context.defaultSnackBar(
                                    title: "Warning",
                                    description:
                                        "Please select an image to update",
                                    type: ToastificationType.warning,
                                  );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                CustomAppBar(
                  title: S.of(context).personalAccount,
                  onTap: () => context.pop(null),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
