import 'package:awsome_places/constants/app_colors.dart';
import 'package:awsome_places/constants/app_constants.dart';
import 'package:awsome_places/pages/place_category_page.dart';
import 'package:material_ui/material_ui.dart';

class NaturalWonders extends StatelessWidget {
  const NaturalWonders({super.key});

  static const List<PlaceItem> _places = [
    (
      title: 'Nature Wonders Place -1',
      imagePath: 'assets/places/img2.png',
      description: AppConstants.placeDescription,
    ),
    (
      title: 'Nature Wonders Place -2',
      imagePath: 'assets/places/img3.png',
      description: AppConstants.placeDescription,
    ),
    (
      title: 'Nature Wonders Place -3',
      imagePath: 'assets/places/img4.png',
      description: AppConstants.placeDescription,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return const PlaceCategoryPage(
      title: 'Natural Wonders',
      titleColor: AppColors.forestGreen,
      cardTitleColor: AppColors.forestGreen,
      places: _places,
    );
  }
}
