import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../manager/notifications_cubit.dart';
import '../widget/notification_Item.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(
                start: Dimensions.p16,
                top: Dimensions.p16,
                end: Dimensions.p16,
              ),
              child: Column(
                children: [
                  hGap80,
                  BlocBuilder<NotificationsCubit, NotificationsStates>(
                    builder: (context, state) {
                      return state.maybeWhen(
                        loading: () =>
                            const Expanded(child: StateLoadingWidget()),
                        success: (state) {
                          final notifications = state.notifications ?? [];
                          return notifications.isNotEmpty
                              ? Expanded(
                                  child: ListView.separated(
                                    itemBuilder: (context, index) {
                                      final notification = notifications[index];
                                      return NotificationItem(
                                        notification: notification,
                                      );
                                    },
                                    separatorBuilder: (context, index) {
                                      return hGap10;
                                    },
                                    itemCount: notifications.length,
                                  ),
                                )
                              : Expanded(
                                  child: Center(
                                    child: Text(
                                      S.of(context).youHaveNoNotificationsYet,
                                      style: CustomTextStyle.kTextStyleF20,
                                    ),
                                  ),
                                );
                        },
                        error: (failure) =>
                            Expanded(child: StateErrorWidget(failure: failure)),
                        orElse: () => const SizedBox.shrink(),
                      );
                    },
                  ),
                ],
              ),
            ),
            CustomAppBar(
              title: S.of(context).notifications,
              onTap: () => context.pop(null),
            ),
          ],
        ),
      ),
    );
  }
}
