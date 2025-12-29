import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../manager/create_ad_cubit.dart';

class MapView extends StatefulWidget {
  const MapView({super.key});

  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<CreateAdCubit, CreateAdStates>(
          /*listener: (context, state) {
            final createAdCubit = CreateAdCubit.get(context);
            state.maybeWhen(
              locationLoaded: (currLocation) {
                createAdCubit.currentAddress = currLocation;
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
          },*/
          builder: (context, state) {
            final createAdCubit = CreateAdCubit.get(context);
            return Padding(
              padding: const EdgeInsetsDirectional.only(bottom: Dimensions.p10),
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(
                        Radius.circular(
                          Dimensions.r20,
                        ),
                      ),
                      child: GoogleMap(
                        onMapCreated: (controller) {
                          createAdCubit.mapController = controller;
                        },

                        onTap: (latLng) {
                          setState(() {
                            createAdCubit
                              ..addMarker(latLng)
                              ..getAddressFromLatLng(
                                  latLng.latitude, latLng.longitude);
                          });
                        },
                        initialCameraPosition: CameraPosition(
                          target: createAdCubit.currentAddress ??
                              UiConstants.karbalaLocation,
                          // Default location if no location is available
                          zoom: 15.0,
                        ),
                        markers: createAdCubit.markers,
                        myLocationEnabled:
                        true, // Show a blue dot for the user's location
                      ),
                    ),
                  ),
                  hGap10,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Dimensions.p16),
                    child: CustomBtn(
                      stream: Stream.value(true),
                      condition: true,
                      label: S.of(context).next,
                      onPressed: () => context.pop(
                        null,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
