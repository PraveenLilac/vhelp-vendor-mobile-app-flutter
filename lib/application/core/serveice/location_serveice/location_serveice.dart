import 'dart:developer';
import '../../../../application/core/serveice/location_serveice/place_mark.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';
import '../../../../domain/core/exception/custom_exception.dart';
import '../../../../domain/core/failures/failures.dart';
import '../../utils/logger.dart';
import '../../utils/typedefs.dart';
import 'location_model.dart';

@lazySingleton
class GetUserCurrentUserPosition {
  factory GetUserCurrentUserPosition() => GetUserCurrentUserPosition._();
  GetUserCurrentUserPosition._();

  static const String apikey = 'AIzaSyCDwZy3520lx6qssskXpmhenbS8rLJ1cY0';
  static Dio dio = Dio();
  ResultFuture<LocationModel> _getLocation({
    required String lattitude,
    required String longitude,
  }) async {
    final url =
        'https://maps.googleapis.com/maps/api/geocode/json?latlng=$lattitude,$longitude&key=$apikey';

    log(url);

    try {
      final response = await dio.get<dynamic>(url);
      log(response.data.toString());
      final adress =
          LocationModel.fromMap(response.data as Map<String, dynamic>);

      return right(adress);
    } catch (err) {
      log('ERROR IN CONVERT TO ADRESS FUNCTION : $err');
      return left(MainFailure.serverFailure(errorMsg: err.toString()));
    }
  }

  //SEARCH LOCATION
  static Future<List<PlaceResult>?> searchPlaces(String input) async {
    List<PlaceResult>? result;
    try {
      final uri =
          Uri.https('maps.googleapis.com', '/maps/api/place/textsearch/json', {
        'query': input,
        'key': apikey,
      });
      // ignore: inference_failure_on_function_invocation
      final res = await dio.getUri(uri);

      if (res.statusCode == 200) {
        // ignore: avoid_dynamic_calls
        final predictions = res.data['results'] as List<dynamic>;

        result = predictions
            .map((e) => PlaceResult.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        log('SEARCH PLACES: ${res.statusCode}');
      }
    } catch (err) {
      Logger.logInfo('ERROR IN SEARCH PLACES: $err');
    }
    return result;
  }

  static ResultFuture<LocationModel> userSearchPlaces(String input) async {
    try {
      final uri =
          Uri.https('maps.googleapis.com', '/maps/api/place/textsearch/json', {
        'query': input,
        'key': apikey,
      });
      final response = await dio.getUri<dynamic>(uri);

      log(response.data.toString());

      if (response.statusCode == 200) {
        return right(
          LocationModel.fromMap(response.data as Map<String, dynamic>),
        );
      } else {
        return left(
          MainFailure.serverFailure(
            errorMsg: response.statusMessage ?? 'Server Error',
          ),
        );
      }
    } catch (err) {
      return left(MainFailure.serverFailure(errorMsg: err.toString()));
    }
  }

  Future<Either<MainFailure, Position>> getCurrentLocation() async {
    Position position;
    try {
      await serveiceEnabled();

      await checkLocationPermission();

      position = await Geolocator.getCurrentPosition();

      return right(position);
    } catch (e) {
      log('location error $e');
      return left(MainFailure.customError(errorMsg: e.toString()));
    }
  }

  Future<bool> serveiceEnabled() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Geolocator.openLocationSettings();
    } else {
      return true;
    }
  }

  Future<LocationPermission> checkLocationPermission() async {
    try {
      final permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        final newPermission = await Geolocator.requestPermission();
        return newPermission;
      } else {
        return permission;
      }
    } catch (e) {
      throw CustomException(errMsg: e.toString());
    }
  }

  ResultFuture<PlaceMark> getLocationFromCordinates({
    required String latitude,
    required String longitude,
  }) async {
    final result = await _getLocation(
      lattitude: latitude,
      longitude: longitude,
    );

    return result.fold(
      left,
      (r) {
        final placeMark = <String, dynamic>{};

        r.results?[0].addressComponents?.forEach((e) {
          final typeActions = {
            'postal_code': () => placeMark['pincode'] = e.longName ?? '',
            'administrative_area_level_1': () =>
                placeMark['state'] = e.longName ?? '',
            'administrative_area_level_3': () =>
                placeMark['district'] = e.longName ?? '',
            'locality': () => placeMark['localArea'] = e.longName ?? '',
            'country': () => placeMark['country'] = e.longName ?? '',
          };

          e.types?.forEach((type) {
            if (typeActions.containsKey(type)) {
              typeActions[type]!();
            }
          });
        });

        placeMark['geoPoint'] = LandMark(
          latitude: double.parse(latitude),
          longitude: double.parse(longitude),
        ).toMap();

        return right(PlaceMark.fromMap(placeMark));
      },
    );
  }
}
