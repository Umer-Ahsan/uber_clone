import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uber_clone/constants/themes.dart';
import 'package:uber_clone/features/pickup/view/pickup_screen.dart';
import 'package:uber_clone/features/searchride/model/place_model.dart';
import 'package:uber_clone/features/searchride/viewmodel/search_ride_provider.dart';

class FavoritePlacesList extends StatelessWidget {
  FavoritePlacesList({super.key});

  final List<PlaceModel> favoritePlaces = [
    PlaceModel(
      placeName: 'Lalbagh Botanical Garden',
      placeSubname: 'Nature & Heritage',
    ),
    PlaceModel(
      placeName: 'Cubbon Park',
      placeSubname: 'Green Space & Walking Trails',
    ),
    PlaceModel(
      placeName: 'UB City Mall',
      placeSubname: 'Luxury Shopping & Dining',
    ),
    PlaceModel(placeName: 'Nandi Hills', placeSubname: 'Sunrise & Hill View'),
    PlaceModel(
      placeName: 'Brigade Road',
      placeSubname: 'Street Shopping & Cafes',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      separatorBuilder: (_, __) => Divider(
        color: const Color(0xFF888888).withOpacity(0.3),
        thickness: 2,
      ),
      itemCount: favoritePlaces.length,
      itemBuilder: (context, index) {
        final place = favoritePlaces[index];

        return GestureDetector(
          onTap: () {
            context.read<SearchRideProvider>().addSelectedPlace(place);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MapScreen()),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.location_on),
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
                          color: const Color(0xFF888888),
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
