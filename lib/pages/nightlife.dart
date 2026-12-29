import 'package:awsome_places/constants/app_colors.dart';
import 'package:awsome_places/constants/app_constants.dart';
import 'package:awsome_places/pages/place_category_page.dart';
import 'package:material_ui/material_ui.dart';

class Nightlife extends StatelessWidget {
  const Nightlife({super.key});

  static const List<PlaceItem> _places = [
    (
      title: 'Nightlife Place-1',
      imagePath: 'assets/places/night1.png',
      description: AppConstants.placeDescription,
    ),
    (
      title: 'Nightlife Place-2',
      imagePath: 'assets/places/night2.png',
      description: AppConstants.placeDescription,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return const PlaceCategoryPage(
      title: 'Nightlife',
      titleColor: AppColors.vividOrange,
      cardTitleColor: AppColors.vividOrange52,
      imageBorderRadius: 20,
      places: _places,
    );
  }
}
