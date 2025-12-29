part of '../pages/create_ad_view.dart';

class CreateAdViewmodel {
  static List<String> allUtilitiesAndFacilities = [
    // Utilities
    S.current.electricity,
    S.current.waterSupply,
    S.current.gasSupply,
    S.current.sewageSystem,
    S.current.internetWiFi,
    S.current.cableTV,
    S.current.solarPower,
    S.current.trashCollection,
    S.current.recyclingServices,
    S.current.heating,
    S.current.airConditioning,
    S.current.smartHomeFeatures,

    // Indoor Facilities
    S.current.fullyFurnished,
    S.current.modernKitchen,
    S.current.walkInCloset,
    S.current.laundryRoom,
    S.current.homeOffice,
    S.current.fireplace,
    S.current.elevator,
    S.current.gymFitnessCenter,
    S.current.saunaSteamRoom,
    S.current.indoorPool,
    S.current.homeTheater,
    S.current.securitySystem,
    S.current.petFriendlyFeatures,

    // Outdoor Facilities
    S.current.balconyTerrace,
    S.current.gardenYard,
    S.current.swimmingPool,
    S.current.parking,
    S.current.playground,
    S.current.bbqArea,
    S.current.outdoorSeating,
    S.current.privateBeachAccess,
    S.current.rooftopDeck,
    S.current.fencedYard,

    // Community Facilities
    S.current.security24_7,
    S.current.gatedCommunity,
    S.current.clubhouse,
    S.current.sharedGym,
    S.current.sharedPool,
    S.current.tennisBasketballCourt,
    S.current.walkingJoggingTrails,
    S.current.dogPark,
    S.current.conciergeService,
    S.current.communityGarden,
    S.current.eventSpaces,
    S.current.bikeStorage,
    S.current.carChargingStations,

    // Commercial Facilities
    S.current.highSpeedInternet,
    S.current.conferenceRooms,
    S.current.receptionArea,
    S.current.cafeteria,
    S.current.parkingLot,
    S.current.securityServices,
    S.current.elevator,
    S.current.airConditioning,
    S.current.restrooms,
    S.current.storageSpace,

    // Additional Features
    S.current.wheelchairAccessibility,
    S.current.energyEfficientAppliances,
    S.current.waterEfficientFixtures,
    S.current.greenBuildingCertification,
    S.current.proximityToPublicTransport,
    S.current.proximityToSchools,
    S.current.proximityToShoppingCenters,
    S.current.proximityToHospitals,
    S.current.proximityToParks,
    S.current.noiseReductionFeatures,
  ];

  static List<String> homeParts = [
    S.current.bedroom,
    S.current.bathroom,
    S.current.kitchen,
    S.current.livingRoom,
    S.current.balcony,
  ];

  void handleCreateAdStates(BuildContext context, CreateAdStates state) {
    final createAdCubit = CreateAdCubit.get(context);
    state.maybeWhen(
      locationLoaded: (currLocation) {
        createAdCubit.currentAddress = currLocation;
      },
      success: (state) {
        if (state.success == true) {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return finishBottomSheet(context);
            },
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
  }

  /// Validates only the truly required fields and shows appropriate error messages
  bool _validateRequiredFields(
      BuildContext context, CreateAdCubit createAdCubit) {
    final List<String> missingFields = [];

    // Check property description - REQUIRED
    if (createAdCubit.propertyDescriptionCtrl.valueOrNull == null ||
        createAdCubit.propertyDescriptionCtrl.valueOrNull!.trim().isEmpty) {
      missingFields.add(S.of(context).propertyDescription);
    }

    // Check price - REQUIRED
    if (createAdCubit.priceCtrl.valueOrNull == null ||
        createAdCubit.priceCtrl.valueOrNull!.trim().isEmpty ||
        createAdCubit.priceCtrl.valueOrNull == "0") {
      missingFields.add(S.of(context).price);
    }

    // Check phone number - REQUIRED
    if (createAdCubit.phoneCtrl.valueOrNull == null ||
        createAdCubit.phoneCtrl.valueOrNull!.trim().isEmpty) {
      missingFields.add(S.of(context).phoneNumber);
    }

    if (createAdCubit.imagesNotifier.value.isEmpty) {
      context.defaultSnackBar(
        title: S.of(context).propertyImages,
        type: ToastificationType.warning,
        description: S.of(context).propertyImagesMustBeAdded,
      );
      return false;
    }
    if (createAdCubit.selectedOwnershipType.value == null) {
      missingFields.add(S.of(context).ownershipType);
    }

    // Region and ownership type are optional - they have default values
    // Note: Region defaults to 1, ownership type can be null

    // Show error message if there are missing fields
    if (missingFields.isNotEmpty) {
      final String errorMessage;
      if (missingFields.length == 1) {
        errorMessage = "${S.of(context).pleaseEnter} ${missingFields.first}";
      } else {
        final String fieldsText = missingFields.join("، ");
        errorMessage =
            "${S.of(context).pleaseFillAllRequiredFields}: $fieldsText";
      }

      context.defaultSnackBar(
        title: S.of(context).requiredFieldsMissing,
        description: errorMessage,
        type: ToastificationType.warning,
      );
      return false;
    }

    // Additional validation for price format
    final String? priceValue = createAdCubit.priceCtrl.valueOrNull;
    if (priceValue != null && priceValue.trim().isNotEmpty) {
      try {
        final double parsedPrice =
            double.parse(priceValue.split(RegExp(r'[.,]')).join());
        if (parsedPrice <= 0) {
          context.defaultSnackBar(
            title: S.of(context).invalidPrice,
            description: S.of(context).priceMustBeGreaterThanZero,
            type: ToastificationType.warning,
          );
          return false;
        }
      } catch (e) {
        context.defaultSnackBar(
          title: S.of(context).invalidPrice,
          description: S.of(context).pleaseEnterValidPrice,
          type: ToastificationType.warning,
        );
        return false;
      }
    }

    // Additional validation for phone number format
    final String? phoneValue = createAdCubit.phoneCtrl.valueOrNull;
    if (phoneValue != null &&
        phoneValue.trim().isNotEmpty &&
        phoneValue.trim().length < 7) {
      context.defaultSnackBar(
        title: S.of(context).invalidPhoneNumber,
        description: S.of(context).pleaseEnterValidPhoneNumber,
        type: ToastificationType.warning,
      );
      return false;
    }

    return true;
  }

  VoidCallback completeAd(BuildContext context) {
    final createAdCubit = CreateAdCubit.get(context);
    return () async {
      // Validate all required fields first
      if (!_validateRequiredFields(context, createAdCubit)) {
        return; // Stop execution if validation fails
      }

      // Optional: Check for images (uncomment if images are required)
      /*
      if (createAdCubit.imagesNotifier.value.isEmpty) {
        context.defaultSnackBar(
          title: S.of(context).propertyImages,
          type: ToastificationType.warning,
          description: S.of(context).propertyImagesMustBeAdded,
        );
        return;
      }
      */

      // If all validations pass, proceed with creating the ad
      createAdCubit.createAd(
        createAdModel(context),
      );
    };
  }

  CreateAdModel createAdModel(BuildContext context) {
    final createAdCubit = CreateAdCubit.get(context);
    return CreateAdModel(
      name: createAdCubit.propertyDescriptionCtrl.valueOrNull,
      productTypeId: createAdCubit.selectedRentType.value,
      // Ownership type is optional - can be null
      ownershipTypeId: createAdCubit.selectedOwnershipType.value,
      price: num.parse(
          createAdCubit.priceCtrl.valueOrNull?.split(RegExp(r'[.,]')).join() ??
              "0"),
      area: "200", // Default area
      // Region has default value of 1 if not selected
      regionId: createAdCubit.selectedRegionId.value,
      location: {
        "lat": UiConstants.karbalaLocation.latitude,
        "long": UiConstants.karbalaLocation.longitude,
      },
      phone: createAdCubit.phoneCtrl.valueOrNull != null
          ? "${createAdCubit.countryCode}${createAdCubit.phoneCtrl.valueOrNull}"
          : UserDataUtils.instance!.phone ?? "",
      ownerId: UserDataUtils.instance!.id ?? 1,
      categoryId: createAdCubit.propertyCategoryId,
      description: createAdCubit.propertyDescriptionCtrl.valueOrNull,
      // Images and video are optional
      images: createAdCubit.imagesNotifier.value.map((e) => e.path).toList(),
      videoUrl: createAdCubit.isVideoFromDeviceNotifier.value
          ? createAdCubit.video?.path
          : createAdCubit.youtubeUrlCtrl.valueOrNull, // Optional video
    );
  }
}
