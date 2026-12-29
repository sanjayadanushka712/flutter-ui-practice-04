import 'package:awsome_places/constants/app_colors.dart';
import 'package:awsome_places/constants/app_constants.dart';
import 'package:awsome_places/constants/app_text_style.dart';
import 'package:awsome_places/pages/cultural.dart';
import 'package:awsome_places/pages/landmarks.dart';
import 'package:awsome_places/pages/natural_wonders.dart';
import 'package:awsome_places/pages/nightlife.dart';
import 'package:awsome_places/pages/tour.dart';
import 'package:awsome_places/widgets/reusable_container1.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _openPage(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  Widget _buildCategoryCard(
    BuildContext context, {
    required String title,
    required Color color,
    required Widget page,
    TextStyle? textStyle,
  }) {
    return Expanded(
      child: ReusableContainer1(
        color: color,
        title: title,
        textStyle: textStyle,
        onTap: () => _openPage(context, page),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        titleSpacing: AppConstants.horizontalPadding,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Awesome',
              style: AppTextStyles.bold20.copyWith(color: AppColors.slateGray),
            ),
            Text(
              'Places',
              style: AppTextStyles.semiBold32.copyWith(
                color: AppColors.electricViolet,
                fontSize: 34,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(
              right: AppConstants.horizontalPadding,
            ),
            child: Container(
              width: 45,
              height: 45,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.electricViolet,
              ),
            ),
          ),
        ],
      ),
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
                AppConstants.welcomeText,
                style: AppTextStyles.regular15.copyWith(
                  color: AppColors.slateGray,
                ),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets/places/img1.png',
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Select a Place from the categories',
                style: AppTextStyles.semiBold16.copyWith(
                  color: AppColors.electricViolet,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _buildCategoryCard(
                    context,
                    title: 'Natural Wonders',
                    color: AppColors.softPeriwinkle,
                    page: const NaturalWonders(),
                  ),
                  const SizedBox(width: 16),
                  _buildCategoryCard(
                    context,
                    title: 'Nightlife',
                    color: AppColors.softPeriwinkle,
                    page: const Nightlife(),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _buildCategoryCard(
                    context,
                    title: 'Landmarks',
                    color: AppColors.iceBlue,
                    page: const Landmarks(),
                  ),
                  const SizedBox(width: 16),
                  _buildCategoryCard(
                    context,
                    title: 'Cultural',
                    color: AppColors.iceBlue,
                    page: const Cultural(),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ReusableContainer1(
                color: AppColors.brightYellow,
                title: 'Book For A Ride Today!',
                textStyle: AppTextStyles.bold20,
                onTap: () => _openPage(context, const BookTour()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
