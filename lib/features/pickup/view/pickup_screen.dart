import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:uber_clone/constants/colors.dart';
import 'package:uber_clone/constants/themes.dart';
import 'package:uber_clone/constants/strings.dart';
import 'package:uber_clone/features/pickup/viewmodel/map_provider.dart';
import 'package:uber_clone/features/pickup/widgets/ride_option_widget.dart';
import 'package:uber_clone/features/searchride/viewmodel/search_ride_provider.dart';
import 'package:uber_clone/features/searchride/widgets/custom_button_widgets.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MapProvider(),
      child: Consumer<MapProvider>(
        builder: (context, provider, _) {
          return Scaffold(
            body: Stack(
              children: [
                /// ---------------- MAP ----------------
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: provider.pickup,
                    zoom: 14,
                  ),
                  onMapCreated: provider.onMapCreated,
                  onCameraMove: provider.onCameraMove,
                  onCameraIdle: provider.onCameraIdle,
                  markers: provider.markers,
                  polylines: provider.flowState == MapFlowState.confirmPickup
                      ? {}
                      : provider.polylines,
                  zoomControlsEnabled: false,
                  myLocationButtonEnabled: false,
                ),

                /// CENTER PIN (pickup only)
                if (provider.flowState == MapFlowState.confirmPickup)
                  Center(
                    child: Image.asset(AssetPath.locationPinIc, height: 48),
                  ),

                /// BACK BUTTON
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Container(
                      color: Colors.white,
                      width: 50,
                      height: 50,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                ),

                /// ---------------- DRAGGABLE BOTTOM SHEET ----------------
                DraggableScrollableSheet(
                  initialChildSize: 0.28,
                  minChildSize: 0.22,
                  maxChildSize: provider.flowState == MapFlowState.previewRoute
                      ? 0.65
                      : 0.45,
                  builder: (context, scrollController) {
                    return Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                      ),
                      child: SingleChildScrollView(
                        controller: scrollController,
                        padding: const EdgeInsets.all(20),
                        child: _buildBottomSheet(context, provider),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// ---------------- BOTTOM CONTENT ----------------

  Widget _buildBottomSheet(BuildContext context, MapProvider provider) {
    switch (provider.flowState) {
      case MapFlowState.confirmPickup:
        return _confirmPickup(context, provider);
      case MapFlowState.previewRoute:
        return _previewRoute(provider);
      case MapFlowState.confirmRide:
        return _confirmRide();
    }
  }

  Widget _confirmPickup(BuildContext context, MapProvider provider) {
    final place = context.watch<SearchRideProvider>().selectedPlace;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _dragHandle(),
        const SizedBox(height: 12),
        const Text("Set your pickup location", style: AppThemes.f22w600),
        const SizedBox(height: 12),
        const Text("Drag map to move pin"),
        const SizedBox(height: 18),
        Row(
          children: [
            const Radio<bool>(
              value: true,
              groupValue: true,
              activeColor: AppColors.primaryColor,
              onChanged: null,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(place?.placeName ?? "Current location"),
                Text(
                  place?.placeSubname ?? "Fetching address…",
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 24),
        CustomButton(
          text: "Confirm",
          onPressed: provider.confirmPickupLocation,
        ),
      ],
    );
  }

  Widget _previewRoute(MapProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _dragHandle(),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: provider.toggleRideList,
          child: Text(
            provider.showAllRides ? "Hide options" : "See more",
            style: AppThemes.f22w600.copyWith(color: AppColors.primaryColor),
          ),
        ),
        const SizedBox(height: 12),
        RideOptionCard(
          imagePath: "assets/icons/car_ic.png",
          title: "Car",
          subtitle: "4 Seater",
          price: "₹120",
          eta: "In 1 min",
        ),
        RideOptionCard(
          imagePath: "assets/icons/auto_ic.png",
          title: "Auto",
          subtitle: "3 Seater",
          price: "₹90",
          eta: "In 5 min",
        ),
        RideOptionCard(
          imagePath: "assets/icons/bike_ic.png",
          title: "Bike",
          subtitle: "2 Seater",
          price: "₹80",
          eta: "In 5 min",
        ),
        RideOptionCard(
          imagePath: "assets/icons/family_car_ic.png",
          title: "Family",
          subtitle: "8 Seater",
          price: "₹180",
          eta: "In 5 min",
        ),
        const SizedBox(height: 20),
        CustomButton(text: "Confirm ride", onPressed: provider.confirmRide),
      ],
    );
  }

  Widget _confirmRide() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        SizedBox(height: 8),
        Center(
          child: SizedBox(
            width: 40,
            height: 4,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.all(Radius.circular(4)),
              ),
            ),
          ),
        ),
        SizedBox(height: 16),
        Text(
          "Finding a driver...",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 12),
        Text("Sit back and relax"),
      ],
    );
  }

  Widget _dragHandle() {
    return Center(
      child: Container(
        width: 40,
        height: 4,
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.grey.shade400,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}
