import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uber_clone/constants/colors.dart';
import 'package:uber_clone/features/pickup/viewmodel/map_provider.dart';
import 'package:uber_clone/features/searchride/view/search_ride_screen.dart';
import 'package:uber_clone/features/searchride/viewmodel/search_ride_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => MapProvider()),
        ChangeNotifierProvider(create: (context) => SearchRideProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Uber Clone',
        theme: ThemeData(
          fontFamily: "Open Sans",
          colorScheme: .fromSeed(seedColor: AppColors.primaryColor),
        ),
        home: const SearchRideScreen(),
      ),
    );
  }
}
