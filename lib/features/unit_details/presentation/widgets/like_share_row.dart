import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:toastification/toastification.dart';

import '../../../../core/core.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../generated/l10n.dart';
import '../../../main/bookmarks/data/models/bookmarks_model.dart';
import '../../../main/bookmarks/presentation/manager/bookmarks_cubit.dart';
import '../manager/product_details_cubit.dart';

class LikeShareRow extends StatelessWidget {
  final num productId;
  final bool isFavorite;

  const LikeShareRow({
    required this.productId,
    required this.isFavorite,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final bookmarksCubit = BookmarksCubit.get(context);
    final favIcon = ValueNotifier(isFavorite);
    final productDetailsCubit = ProductDetailsCubit.get(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () {
            Share.share(S.of(context).shareLink(productId), subject: S.of(context).checkOutThisAd);
            productDetailsCubit.increaseShareNumber(productId);
          },
          child: Container(
            padding: const EdgeInsetsDirectional.all(Dimensions.p14),
            height: 50.r,
            width: 50.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.customColors.primaryColor,
            ),
            child: SvgPicture.asset(
              AppImages.svgs.share.path,
              height: 20.r,
              width: 20.r,
              fit: BoxFit.cover,
            ),
          ),
        ),
        wGap10,
        BlocListener<BookmarksCubit, BookmarksStates>(
          listener: (context, state) {
            state.maybeWhen(
              addBookmarkSuccess: (state) {
                if (state.success == true) {
                  context.defaultSnackBar(
                    title: S.of(context).success,
                    description: state.message ?? "",
                    type: ToastificationType.success,
                  );
                  favIcon.value = true;
                } else {
                  context.defaultSnackBar(
                    title: S.of(context).error,
                    description: state.message ?? "",
                    type: ToastificationType.error,
                  );
                }
                favIcon.value = true;
              },
              removeBookmarkSuccess: (state) {
                if (state.success == true) {
                  context.defaultSnackBar(
                    title: S.of(context).success,
                    description: state.message ?? "",
                    type: ToastificationType.success,
                  );
                  favIcon.value = false;
                } else {
                  context.defaultSnackBar(
                    title: S.of(context).error,
                    description: state.message ?? "",
                    type: ToastificationType.error,
                  );
                  favIcon.value = false;
                }
              },
              error: (failure) {
                context.defaultSnackBar(
                  title: S.of(context).error,
                  description: failure.message,
                  type: ToastificationType.error,
                );
                favIcon.value = false;
              },
              orElse: () {},
            );
          },
          child: GestureDetector(
            onTap: () {
              favIcon.value
                  ? bookmarksCubit.removeBookmark(productId)
                  : bookmarksCubit.addBookmark(
                      BookmarksModel(
                        productId: productId,
                      ),
                    );
            },
            child: Container(
              height: 50.r,
              width: 50.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.customColors.accentColor,
              ),
              child: ValueListenableBuilder(
                valueListenable: favIcon,
                builder: (context, value, _) {
                  return Icon(
                    value ? MdiIcons.heart : MdiIcons.heartOutline,
                    size: 22.r,
                    color: context.customColors.primaryColor,
                  );
                }
              ),
            ),
          ),
        ),
      ],
    );
  }
}
