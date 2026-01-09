// Reusable widget for Recommended places list (matches screenshot style)
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uber_clone/constants/themes.dart';
import 'package:uber_clone/features/pickup/view/pickup_screen.dart';
import 'package:uber_clone/features/searchride/model/place_model.dart';
import 'package:uber_clone/features/searchride/viewmodel/search_ride_provider.dart';

class RecommendedPlacesList extends StatelessWidget {
  RecommendedPlacesList({super.key});

  final List<PlaceModel> recommendedPlaces = [
    PlaceModel(
      placeName: 'Bengaluru City Center',
      placeSubname: 'Central Business District',
    ),
    PlaceModel(
      placeName: 'MG Road Metro',
      placeSubname: 'Metro & Shopping Area',
    ),
    PlaceModel(
      placeName: 'Indiranagar Pub Street',
      placeSubname: 'Nightlife & Cafes',
    ),
    PlaceModel(
      placeName: 'Whitefield IT Park',
      placeSubname: 'Tech & Corporate Hub',
    ),
    PlaceModel(
      placeName: 'Jayanagar Shopping Mall',
      placeSubname: 'Retail & Entertainment',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: recommendedPlaces.length,
      separatorBuilder: (context, index) {
        return Divider(color: Color(0xFF888888).withOpacity(0.3), thickness: 2);
      },
      itemBuilder: (context, index) {
        final place = recommendedPlaces[index];
        return GestureDetector(
          onTap: () {
            context.read<SearchRideProvider>().addSelectedPlace(place);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MapScreen()),
            );
          },
          child: Container(
            // margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white),
            child: Row(
              children: [
                Icon(Icons.location_on),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(place.placeName, style: AppThemes.f14w500),
                      const SizedBox(height: 4),
                      Text(
                        place.placeSubname,
                        style: AppThemes.f14w300.copyWith(
                          color: Color(0xFF888888),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.favorite_border,
                  size: 20,
                  color: Color(0xFF888888),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
