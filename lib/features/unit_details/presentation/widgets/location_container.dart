import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../core/core.dart';
import '../../../main/home/presentation/manager/unit/unit_cubit.dart';

class LocationContainer extends StatefulWidget {
  final LocationEntity location;

  const LocationContainer({
    required this.location,
    super.key,
  });

  @override
  State<LocationContainer> createState() => _LocationContainerState();
}

class _LocationContainerState extends State<LocationContainer> {
  Future<String>? addressFuture;

  @override
  void initState() {
    super.initState();
    fetchAddress();
  }

  void fetchAddress() {
    final lat = double.tryParse(widget.location.lat ?? "");
    final long = double.tryParse(widget.location.long ?? "");
    if (lat != null && long != null) {
      setState(() {
        addressFuture = UnitCubit.get(context).getAddressFromLatLng(lat, long);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final lat = double.tryParse(widget.location.lat ?? "");
    final long = double.tryParse(widget.location.long ?? "");

    return Column(
      children: [
        GestureDetector(
          onTap: () {
            final lat = widget.location.lat ?? "0";
            final long = widget.location.long ?? "0";
            IntentUtils.openBrowserURL(
                url:
                    "https://www.google.com/maps/search/?api=1&query=$lat,$long");
          },
          child: Row(
            children: [
              Container(
                height: 50.r,
                width: 50.r,
                decoration: BoxDecoration(
                  color: context.customColors.primaryColor.shade100,
                  shape: BoxShape.circle,
                ),
                child: Icon(MdiIcons.mapMarker, size: 20.r),
              ),
              wGap10,
              FutureBuilder(
                future: addressFuture,
                builder: (context, snapshot) => ConstrainedBox(
                  constraints:
                      BoxConstraints(maxWidth: context.queryWidth * 0.7),
                  child: Text(
                    snapshot.data ?? "",
                    style: CustomTextStyle.kTextStyleF15.copyWith(
                      color: context.customColors.onPrimarySubtitle,
                    ),
                    overflow: TextOverflow.visible,
                    softWrap: true,
                  ),
                ),
              ),
            ],
          ),
        ),
        hGap10,
        if (lat != null && long != null)
          SizedBox(
            height: context.queryHeight * 0.3,
            width: double.infinity,
            child: ClipRRect(
              borderRadius: BorderRadius.all(
                Radius.circular(
                  Dimensions.r25,
                ),
              ),
              child: GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: LatLng(lat, long),
                  zoom: 14.0,
                ),
                markers: {
                  Marker(
                    markerId: const MarkerId('locationPin'),
                    position: LatLng(lat, long),
                  ),
                },
                zoomControlsEnabled: false,
                zoomGesturesEnabled: false,
                compassEnabled: false,
              ),
            ),
          ),
        /*hGap10,
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ...List.generate(
                10,
                (index) => mapFacilities(context),
              ),
            ],
          ),
        ),*/
      ],
    );
  }
}

Widget mapFacilities(BuildContext context) {
  return Container(
    margin: const EdgeInsetsDirectional.symmetric(horizontal: Dimensions.m10),
    padding: const EdgeInsetsDirectional.all(Dimensions.p16),
    decoration: BoxDecoration(
      color: AppColors.primaryWhite.shade100,
      borderRadius: BorderRadius.all(
        Radius.circular(
          Dimensions.r100,
        ),
      ),
    ),
    child: Text(
      "2 Schools",
      style: CustomTextStyle.kTextStyleF12.copyWith(
        color: context.customColors.onPrimarySubtitle,
        fontWeight: Dimensions.w700Bold,
      ),
    ),
  );
}
