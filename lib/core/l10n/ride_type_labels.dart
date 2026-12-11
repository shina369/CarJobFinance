import '../constants/app_constants.dart';

/// Label shown for a stored ride type. The stored value stays in Portuguese
/// (it is persisted in the database); only the display is translated.
String localizedRideType(String rideType, String Function(String key) tr) =>
    AppConstants.rideTypes.contains(rideType)
        ? tr('rideType.$rideType')
        : rideType;
