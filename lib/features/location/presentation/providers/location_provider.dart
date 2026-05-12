import 'package:flutter/foundation.dart';
import '../../../../core/services/location_service.dart';

class LocationProvider with ChangeNotifier {
  final LocationService _locationService;

  LocationProvider({required LocationService locationService})
      : _locationService = locationService;

  double? _lat;
  double? get lat => _lat;

  double? _lng;
  double? get lng => _lng;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  bool get hasLocation => _lat != null && _lng != null;

  Future<void> loadLocation() async {
    _isLoading = true;
    notifyListeners();

    try {
      final location = await _locationService.getCurrentLocation();
      if (location != null) {
        _lat = location['lat'];
        _lng = location['lng'];
        _error = null;
      } else {
        _error = 'Location permission denied or unavailable.';
      }
    } catch (e) {
      _error = 'Failed to get location: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  String? distanceString(double? targetLat, double? targetLng) {
    if (_lat == null || _lng == null || targetLat == null || targetLng == null) {
      return null;
    }
    final km = _locationService.distanceInKm(_lat!, _lng!, targetLat, targetLng);
    if (km < 1) return '${(km * 1000).round()}m away';
    if (km < 10) return '${km.toStringAsFixed(1)}km away';
    return '${km.round()}km away';
  }
}
