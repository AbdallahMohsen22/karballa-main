import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:location/location.dart' as loc;
import 'package:rxdart/rxdart.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

import '../../../../core/core.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/create_ad_model.dart';
import '../../domain/entities/create_ad_entity.dart';
import '../../domain/use_cases/create_ad_use_case.dart';

part 'create_ad_cubit.freezed.dart';
part 'create_ad_states.dart';

class CreateAdCubit extends Cubit<CreateAdStates> {
  CreateAdCubit({required CreateAdUseCase createAdUseCase})
      : _createAdUseCase = createAdUseCase,
        super(const CreateAdStates.initial());

  static CreateAdCubit get(BuildContext context) =>
      BlocProvider.of<CreateAdCubit>(context);

  final CreateAdUseCase _createAdUseCase;

  Future<void> createAd(CreateAdModel createAdModel) async {
    emit(const CreateAdStates.loading());

    final response = await _createAdUseCase(createAdModel);

    response.fold(
      (l) => emit(CreateAdStates.error(l)),
      (r) => emit(CreateAdStates.success(r)),
    );
  }

  final propertyDescriptionCtrl = BehaviorSubject<String>();

  Stream<String> get propertyDescriptionStream =>
      propertyDescriptionCtrl.stream;

  ValueNotifier<num> charsCountNotifier = ValueNotifier(350);
  String _previousDescription = '1'; // Track the previous description

  void changePropertyDescription(String description) {
    if (description.isEmpty) {
      propertyDescriptionCtrl.sink
          .addError(S.current.propertyDescriptionMustBeAdded);
    } else {
      propertyDescriptionCtrl.sink.add(description);

      // Calculate character count
      final int lengthDifference =
          description.length - _previousDescription.length;
      charsCountNotifier.value =
          (charsCountNotifier.value - lengthDifference).clamp(0, 350);
      _previousDescription = description;
    }
  }

  num propertyCategoryId = 1;

  final loc.Location _location = loc.Location();
  LatLng currentLocation = UiConstants.karbalaLocation;
  LatLng? currentAddress;
  LatLng? searchedAddress;
  final Set<Marker> markers = {};
  LatLng selectedAddress = UiConstants.karbalaLocation;

  Future<void> getCurrentLocation() async {
    emit(const CreateAdStates.locationLoading());

    bool serviceEnabled = await _location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _location.requestService();
      if (!serviceEnabled) {
        emit(CreateAdStates.error(
            Failure(0, S.current.locationServiceIsDisabled)));
        return;
      }
    }

    loc.PermissionStatus permissionStatus = await _location.hasPermission();
    if (permissionStatus == loc.PermissionStatus.denied) {
      permissionStatus = await _location.requestPermission();
      if (permissionStatus != loc.PermissionStatus.granted) {
        emit(CreateAdStates.error(
            Failure(0, S.current.locationPermissionIsDenied)));
        return;
      }
    }

    final location = await _location.getLocation();
    currentLocation = LatLng(location.latitude!, location.longitude!);
    emit(CreateAdStates.locationLoaded(
      currentLocation: currentLocation,
    ));
  }

  // Add this to the LocationCubit class
  late GoogleMapController mapController;

  Placemark? address;
  ValueNotifier<String> addressNotifier = ValueNotifier("");
  Future<Placemark> getAddressFromLatLng(
      double latitude, double longitude) async {
    try {
      // Retrieve placemarks from latitude and longitude
      final List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude);

      // Get the first placemark (usually the most relevant one)
      final Placemark place = placemarks[0];

      // Format the address
      address = place;
      addressNotifier.value =
          "${address!.street}, ${address!.subLocality}, ${address!.locality}, ${address!.subAdministrativeArea}, ${address!.administrativeArea}, ${address!.postalCode}, ${address!.country}";
      // '${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.country}';

      logI("Address: $address");
      return address!;
    } catch (e) {
      logE('Error: $e');
      return address!;
    }
  }

  void addMarker(LatLng latLng) {
    markers
      ..clear()
      ..add(
        Marker(
          markerId: const MarkerId("selectedLocation"),
          position: LatLng(latLng.latitude, latLng.longitude),
          infoWindow: InfoWindow(title: S.current.selectedLocation),
        ),
      );

    selectedAddress = LatLng(latLng.latitude, latLng.longitude);
  }

  final priceCtrl = BehaviorSubject<String>();
  final phoneCtrl = BehaviorSubject<String>();

  Stream<String> get priceStream => priceCtrl.stream;
  Stream<String> get phoneStream => phoneCtrl.stream;
  UnitTypes selectedType = UnitTypes.sale;

  String countryCode = "+964";

  void changePrice(String price) {
    if (price.isEmpty) {
      priceCtrl.sink.addError(S.current.priceMustBeAdded);
      return;
    }

    try {
      final double parsedPrice =
          double.parse(price.split(RegExp(r'[.,]')).join());
      if (parsedPrice <= 0) {
        priceCtrl.sink.addError(S.current.priceMustBeGreaterThanZero);
      } else {
        priceCtrl.sink.add(price);
      }
    } catch (e) {
      priceCtrl.sink.addError(S.current.pleaseEnterValidPrice);
    }
  }

  void changePhone(String phone) {
    if (phone.isEmpty) {
      phoneCtrl.sink.addError(S.current.pleaseEnterYourPhoneNumber);
    } else if (phone.trim().length < 7) {
      phoneCtrl.sink.addError(S.current.pleaseEnterValidPhoneNumber);
    } else {
      phoneCtrl.sink.add(phone);
    }
  }

  final selectedOwnershipType = ValueNotifier<num?>(null);
  final selectedRentType = ValueNotifier<num>(1);
  final selectedRegionId = ValueNotifier<num>(1);
  final selectedRegion = ValueNotifier<String>(S.current.region);

  List<String> selectedFacilities = [];

  final adType = ValueNotifier("normal");
  String whatsappNumber = "+1234567890";

  Future<void> close() {
    propertyDescriptionCtrl.close();
    priceCtrl.close();
    phoneCtrl.close();
    youtubeUrlCtrl.close();
    return super.close();
  }

  Stream<bool> get isFormValidStream => Rx.combineLatest2(
        propertyDescriptionStream,
        phoneStream,
        (a, b) => true,
      );

  final youtubeUrlCtrl = BehaviorSubject<String>();
  Stream<String> get youtubeUrlStream => youtubeUrlCtrl.stream;

  ImagePicker picker = ImagePicker();
  final imagesNotifier = ValueNotifier<List<XFile>>([]);

  final isVideoFromDeviceNotifier = ValueNotifier<bool>(true);

  XFile? video;
  final videosNotifier = ValueNotifier<XFile?>(null);
  Uint8List? videoThumbnails;
  final thumbnailsNotifier = ValueNotifier<Uint8List?>(null);

  Future<void> pickImages() async {
    final List<XFile> pickedImages = await picker.pickMultiImage();
    final List<XFile> compressed = [];

    for (var image in pickedImages) {
      final compressedImage = await compressImage(File(image.path));
      if (compressedImage != null) {
        compressed.add(XFile(compressedImage.path));
      }
    }

    imagesNotifier.value = [
      ...imagesNotifier.value,
      ...compressed
    ]; // trigger notifier
  }

  Future<File?> compressImage(File file) async {
    final filePath = file.absolute.path;

    // Compress the image and convert it to WebP format
    final result = await FlutterImageCompress.compressAndGetFile(
      filePath,
      filePath.replaceAll(RegExp(r'\.(jpg|jpeg|png)'), '.webp'), // Save as WebP
      format: CompressFormat.webp, // Convert to WebP format
      quality: 85,
    );

    if (result != null) {
      return File(result.path);
    } else {
      return null;
    }
  }

  Future<void> pickVideo() async {
    final pickedVideo = await picker.pickVideo(source: ImageSource.gallery);

    if (pickedVideo != null) {
      logI(
          "video path: ${pickedVideo.path}, video type: ${pickedVideo.mimeType}");

      video = pickedVideo;

      final Uint8List? thumbnail = await VideoThumbnail.thumbnailData(
        video: video!.path,
        maxWidth: 128,
        quality: 75,
      );

      videoThumbnails = thumbnail;
      videosNotifier.value = video;
      thumbnailsNotifier.value = videoThumbnails;
    }
  }
}
