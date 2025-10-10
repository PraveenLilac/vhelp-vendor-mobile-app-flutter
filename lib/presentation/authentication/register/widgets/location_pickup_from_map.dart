import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:uuid/uuid.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/dimensions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/images.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/spinkit_indicator.dart';

class SelectLocationFromMap extends StatefulWidget {
  const SelectLocationFromMap({
    Key? key,
  }) : super(key: key);

  @override
  State<SelectLocationFromMap> createState() => SelectLocationFromMapState();
}

class LocationResult {
  final String? address;
  final double latitude;
  final double longitude;
  const LocationResult(
      {required this.address, required this.latitude, required this.longitude});
}

class LocationPickerState {
  final bool isLoading;
  final Position? position;
  final String? address;
  final bool permissionDeniedForever;
  const LocationPickerState(
      {this.isLoading = false,
      this.position,
      this.address,
      this.permissionDeniedForever = false});

  LocationPickerState copyWith(
      {bool? isLoading,
      Position? position,
      String? address,
      bool? permissionDeniedForever}) {
    return LocationPickerState(
      isLoading: isLoading ?? this.isLoading,
      position: position ?? this.position,
      address: address ?? this.address,
      permissionDeniedForever:
          permissionDeniedForever ?? this.permissionDeniedForever,
    );
  }
}

class LocationPickerCubit extends Cubit<LocationPickerState> {
  LocationPickerCubit() : super(const LocationPickerState());

  Future<void> requestPermissionAndLocate(
      GoogleMapController? controller) async {
    emit(state.copyWith(isLoading: true));
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      emit(state.copyWith(isLoading: false, permissionDeniedForever: true));
      return;
    }
    if (permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always) {
      final Position pos = await Geolocator.getCurrentPosition();
      controller?.animateCamera(CameraUpdate.newCameraPosition(CameraPosition(
          target: LatLng(pos.latitude, pos.longitude), zoom: 15)));
      emit(state.copyWith(isLoading: false, position: pos));
    } else {
      emit(state.copyWith(isLoading: false));
    }
  }

  void setByLatLng(LatLng latLng) {
    emit(state.copyWith(
        position: Position(
      longitude: latLng.longitude,
      latitude: latLng.latitude,
      timestamp: DateTime.now(),
      accuracy: 0.0,
      altitude: 0.0,
      heading: 0.0,
      speed: 0.0,
      speedAccuracy: 0.0,
      altitudeAccuracy: 0.0,
      headingAccuracy: 0.0,
    )));
  }

  void setSearchSelection(
      LatLng latLng, String description, GoogleMapController? controller) {
    controller?.animateCamera(CameraUpdate.newCameraPosition(
        CameraPosition(target: latLng, zoom: 15)));
    setByLatLng(latLng);
    emit(state.copyWith(address: description));
  }
}

class SelectLocationFromMapState extends State<SelectLocationFromMap> {
  late GoogleMapController googleMapController;
  final PlaceApiProvider placeApiProvider = PlaceApiProvider();
  final LatLng defaultLondonCoordinates = const LatLng(51.5072, 0.1276);
  final TextEditingController _locationController = TextEditingController();
  late final LocationPickerCubit _cubit;

  Future<void> _showPermissionDialog() async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Location Permission Required'),
        content: Text(
          'Location permissions are permanently denied. Please enable them in settings to use the full functionality.',
          style: poppinsRegular.copyWith(
              fontSize: Dimensions.fontSizeDefault,
              color: Theme.of(context).shadowColor),
        ),
        actions: [
          Expanded(
            flex: 2,
            child: TextButton(
              style: TextButton.styleFrom(
                  backgroundColor: Theme.of(context).hintColor),
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: poppinsRegular.copyWith(
                    fontSize: Dimensions.fontSizeDefault,
                    color: Theme.of(context).shadowColor),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: TextButton(
              onPressed: () async {
                Navigator.pop(context);
                await Geolocator.openAppSettings();
              },
              child: Text(
                'Open Settings',
                style: poppinsRegular.copyWith(
                    fontSize: Dimensions.fontSizeDefault,
                    color: Theme.of(context).cardColor),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    _cubit = LocationPickerCubit();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _cubit.requestPermissionAndLocate(null);
      if (mounted && _cubit.state.permissionDeniedForever) {
        _showPermissionDialog();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(65),
            child: Stack(
              children: [
                AppBar(
                  leadingWidth: 0,
                  toolbarHeight: 100,
                  leading: const SizedBox(
                    height: 0,
                    width: 0,
                  ),
                  elevation: 0,
                  backgroundColor: Theme.of(context).primaryColor,
                  title: SizedBox(
                    height: 65,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 7,
                        ),
                        SizedBox(
                          height: 57,
                          child: Stack(
                            children: [
                              Center(
                                child: Container(
                                  alignment: Alignment.center,
                                  height: 45,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                              ),
                              Center(
                                child: TextField(
                                  controller: _locationController,
                                  readOnly: true,
                                  onTap: () async {
                                    PlaceApiProvider.sessionToken =
                                        const Uuid().v4();
                                    final Suggestion? result = await showSearch(
                                      context: context,
                                      delegate: AddressSearch(),
                                    );
                                    if (result != null) {
                                      LatLng? latLng = await placeApiProvider
                                          .getPlaceDetailFromId(context,
                                              placeId: result.placeId);
                                      if (latLng != null) {
                                        context
                                            .read<LocationPickerCubit>()
                                            .setSearchSelection(
                                                latLng,
                                                result.description,
                                                googleMapController);
                                        _locationController.text =
                                            result.description;
                                      }
                                    }
                                  },
                                  decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide: const BorderSide(
                                            color: Colors.transparent),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide: const BorderSide(
                                            color: Colors.transparent),
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide: const BorderSide(
                                            color: Colors.transparent),
                                      ),
                                      hintText:
                                          'Search for area, building name...',
                                      hintStyle: poppinsRegular.copyWith(
                                          fontSize:
                                              Dimensions.fontSizeLarge - 2),
                                      suffixIcon: const SizedBox(),
                                      prefixIcon: Padding(
                                          padding: const EdgeInsets.all(13),
                                          child:
                                              SvgPicture.asset(Images.search))),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          body: Stack(
            fit: StackFit.expand,
            children: [
              Column(
                children: [
                  InkWell(
                    onTap: () async {
                      _locationController.text = '';
                      PermissionStatus locationPermissionStatus =
                          await Permission.location.request();
                      if (locationPermissionStatus.isGranted) {
                        await context
                            .read<LocationPickerCubit>()
                            .requestPermissionAndLocate(googleMapController);
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: SizedBox(
                        height: 44,
                        width: MediaQuery.of(context).size.width,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(Images.location),
                              const SizedBox(
                                width: 4,
                              ),
                              Text(
                                'Use my current location',
                                maxLines: 2,
                                style: poppinsRegular.copyWith(
                                    fontSize: Dimensions.fontSizeDefault),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                top: 44,
                bottom: 0,
                left: 0,
                right: 0,
                child: BlocBuilder<LocationPickerCubit, LocationPickerState>(
                  builder: (context, state) {
                    return GoogleMap(
                      zoomControlsEnabled: false,
                      onTap: (latLng) {
                        _locationController.text = '';
                        context.read<LocationPickerCubit>().setByLatLng(latLng);
                      },
                      mapType: MapType.normal,
                      initialCameraPosition: CameraPosition(
                        target: defaultLondonCoordinates,
                        zoom: 15,
                      ),
                      onCameraMove: (CameraPosition position) {
                        context
                            .read<LocationPickerCubit>()
                            .setByLatLng(position.target);
                      },
                      onMapCreated: (GoogleMapController controller) {
                        googleMapController = controller;
                        context
                            .read<LocationPickerCubit>()
                            .requestPermissionAndLocate(googleMapController);
                      },
                    );
                  },
                ),
              ),
              const Center(
                child: Icon(
                  Icons.location_on,
                  color: Colors.red,
                  size: 40,
                ),
              ),
              Positioned(
                bottom: 10,
                left: 0,
                right: 0,
                child: BlocBuilder<LocationPickerCubit, LocationPickerState>(
                  builder: (context, state) {
                    return Stack(
                      children: [
                        if (state.isLoading)
                          const Center(child: CircularProgressIndicator()),
                        Visibility(
                          visible:
                              MediaQuery.of(context).viewInsets.bottom == 0.0,
                          child: GestureDetector(
                            onTap: () async {
                              final pos = state.position;
                              if (pos != null) {
                                googleMapController.animateCamera(
                                  CameraUpdate.newCameraPosition(
                                    CameraPosition(
                                      target:
                                          LatLng(pos.latitude, pos.longitude),
                                      zoom: 15,
                                    ),
                                  ),
                                );
                                Navigator.pop(
                                    context,
                                    LocationResult(
                                        address:
                                            _locationController.text.isNotEmpty
                                                ? _locationController.text
                                                : state.address,
                                        latitude: pos.latitude,
                                        longitude: pos.longitude));
                              }
                            },
                            child: Container(
                              alignment: Alignment.center,
                              margin: EdgeInsets.symmetric(
                                horizontal:
                                    MediaQuery.of(context).size.width * 0.10,
                              ),
                              height: 50,
                              decoration: const BoxDecoration(
                                color: AppColors.lightGreen,
                              ),
                              child: const Text(
                                'Confirm',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Suggestion {
  final String placeId;
  final String description;
  Suggestion(this.placeId, this.description);
}

class PlaceApiProvider {
  static String? sessionToken;
  Future<List<Suggestion>> fetchSuggestions(BuildContext context,
      {required String query}) async {
    return <Suggestion>[];
  }

  Future<List<Suggestion>> fetchTextSearchResults(BuildContext context,
      {required String query}) async {
    return <Suggestion>[];
  }

  Future<LatLng?> getPlaceDetailFromId(BuildContext context,
      {required String placeId}) async {
    return null;
  }
}

class AddressSearch extends SearchDelegate<Suggestion> {
  PlaceApiProvider placeApiProvider = PlaceApiProvider();
  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        tooltip: 'Clear',
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      )
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      tooltip: 'Back',
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, Suggestion('', ''));
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return const SizedBox();
  }

  @override
  String get searchFieldLabel => 'Search for an address';
  TextStyle get searchFieldStyle => poppinsRegular.copyWith(
        fontSize: Dimensions.fontSizeLarge,
      );
  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.length < 3) {
      return FutureBuilder<List<Suggestion>>(
        future: placeApiProvider.fetchSuggestions(context, query: query),
        builder: (context, snapshot) => snapshot.hasData
            ? ListView.builder(
                itemBuilder: (context, index) => ListTile(
                  minLeadingWidth: 0,
                  leading: Icon(Icons.location_on_outlined,
                      color: Theme.of(context).primaryColor),
                  title: Text(
                    snapshot.data![index].description,
                    style: poppinsRegular.copyWith(
                        fontSize: Dimensions.fontSizeDefault),
                  ),
                  onTap: () {
                    close(context, snapshot.data![index]);
                  },
                ),
                itemCount: snapshot.data!.length,
              )
            : const SizedBox(
                height: 100,
                child: Center(
                  child: SpinKitIndicator(type: SpinKitType.circle),
                )),
      );
    } else {
      return FutureBuilder<List<Suggestion>>(
        future: placeApiProvider.fetchTextSearchResults(context, query: query),
        builder: (context, snapshot) => snapshot.hasData
            ? ListView.builder(
                itemBuilder: (context, index) => ListTile(
                  minLeadingWidth: 0,
                  leading: Icon(Icons.location_on_outlined,
                      color: Theme.of(context).primaryColor),
                  title: Text(
                    snapshot.data![index].description,
                    style: poppinsRegular.copyWith(
                        fontSize: Dimensions.fontSizeDefault),
                  ),
                  onTap: () {
                    close(context, snapshot.data![index]);
                  },
                ),
                itemCount: snapshot.data!.length,
              )
            : const SizedBox(
                height: 100,
                child: Center(
                  child: SpinKitIndicator(type: SpinKitType.circle),
                )),
      );
    }
  }
}
