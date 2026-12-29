import 'package:awsome_places/constants/app_colors.dart';
import 'package:awsome_places/constants/app_constants.dart';
import 'package:awsome_places/constants/app_text_style.dart';
import 'package:awsome_places/widgets/app_back_app_bar.dart';
import 'package:awsome_places/widgets/reusable_container2.dart';
import 'package:material_ui/material_ui.dart';

typedef PlaceItem = ({String title, String imagePath, String description});

class PlaceCategoryPage extends StatelessWidget {
  const PlaceCategoryPage({
    super.key,
    required this.title,
    required this.titleColor,
    required this.cardTitleColor,
    required this.places,
    this.introText = AppConstants.placeDescription,
    this.cardBackgroundColor = Colors.white,
    this.imageBorderRadius = 0.0,
  });

  final String title;
  final Color titleColor;
  final Color cardTitleColor;
  final List<PlaceItem> places;
  final String introText;
  final Color cardBackgroundColor;
  final double imageBorderRadius;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBackAppBar(title: title, titleColor: titleColor),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.horizontalPadding,
            12,
            AppConstants.horizontalPadding,
            24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                introText,
                style: AppTextStyles.regular15.copyWith(
                  color: AppColors.slateGray,
                ),
              ),
              for (final place in places) ...[
                const SizedBox(height: 16),
                ReusableCard2(
                  title: place.title,
                  titleStyle: AppTextStyles.bold20.copyWith(
                    color: cardTitleColor,
                  ),
                  description: place.description,
                  imagePath: place.imagePath,
                  imageBorderRadius: imageBorderRadius,
                  backgroundColor: cardBackgroundColor,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
