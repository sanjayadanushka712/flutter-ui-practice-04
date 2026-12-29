import 'package:awsome_places/constants/app_colors.dart';
import 'package:awsome_places/constants/app_constants.dart';
import 'package:awsome_places/pages/place_category_page.dart';
import 'package:material_ui/material_ui.dart';

class Landmarks extends StatelessWidget {
  const Landmarks({super.key});

  static const List<PlaceItem> _places = [
    (
      title: 'Landmarks Place-1',
      imagePath: 'assets/places/land1.png',
      description: AppConstants.placeDescription,
    ),
    (
      title: 'Landmarks Place-2',
      imagePath: 'assets/places/land2.png',
      description: AppConstants.placeDescription,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return const PlaceCategoryPage(
      title: 'Landmarks',
      titleColor: AppColors.royalBlue,
      cardTitleColor: AppColors.royalBlue66,
      cardBackgroundColor: AppColors.lightGray31,
      imageBorderRadius: 20,
      places: _places,
    );
  }
}
