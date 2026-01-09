import 'package:flutter/material.dart';
import 'package:uber_clone/features/searchride/model/place_model.dart';

class SearchRideProvider extends ChangeNotifier {
  PlaceModel? selectedPlace;
  void addSelectedPlace(PlaceModel place) {
    selectedPlace = place;
    notifyListeners();
  }
}
