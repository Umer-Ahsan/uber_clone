import 'package:flutter/material.dart';
import 'package:uber_clone/constants/colors.dart';
import 'package:uber_clone/constants/themes.dart';
import 'package:uber_clone/features/pickup/view/pickup_screen.dart';
import 'package:uber_clone/features/searchride/widgets/favorite_place_list_widget.dart';
import 'package:uber_clone/features/searchride/widgets/recommended_place_list_widget.dart';
import 'package:uber_clone/features/searchride/widgets/textformfield.dart';

class SearchRideScreen extends StatefulWidget {
  const SearchRideScreen({super.key});

  @override
  State<SearchRideScreen> createState() => _SearchRideScreenState();
}

class _SearchRideScreenState extends State<SearchRideScreen> {
  late PageController _pageController;
  bool isRecommended = true;
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Destination", style: AppThemes.f24w600),
        leading: Icon(Icons.arrow_back_ios),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: CustomTextFormField(
              labelText: "Enter your destination",
              controller: searchController,
              prefixIcon: Icon(Icons.add_box),
            ),
          ),
          toggleButton(),
          Expanded(
            child: PageView(
              physics: const BouncingScrollPhysics(),
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  isRecommended = index == 0;
                });
              },
              children: [RecommendedPlacesList(), FavoritePlacesList()],
            ),
          ),
        ],
      ),
    );
  }

  Widget toggleButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      child: SizedBox(
        width: double.maxFinite,
        height: 50,
        child: Row(
          children: [
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (!isRecommended) {
                    _pageController.animateToPage(
                      0,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    color: isRecommended
                        ? AppColors.primaryColor
                        : Colors.black.withOpacity(0.03),
                  ),
                  child: Center(
                    child: Text(
                      'Recommended',
                      style: isRecommended
                          ? AppThemes.f14w600.copyWith(color: Colors.white)
                          : AppThemes.f14w400,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (isRecommended) {
                    _pageController.animateToPage(
                      1,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    color: !isRecommended
                        ? AppColors.primaryColor
                        : Colors.black.withOpacity(0.03),
                  ),
                  child: Center(
                    child: Text(
                      'Favorites',
                      style: !isRecommended
                          ? AppThemes.f14w600.copyWith(color: Colors.white)
                          : AppThemes.f14w400,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
