import 'package:awsome_places/constants/app_colors.dart';
import 'package:awsome_places/constants/app_text_style.dart';
import 'package:awsome_places/widgets/reusable_container1.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const double _horizontalPadding = 20;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        titleSpacing: _horizontalPadding,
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
            padding: const EdgeInsets.only(right: _horizontalPadding),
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
            _horizontalPadding,
            12,
            _horizontalPadding,
            24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Welcome to our travel app, your ultimate guide to discovering captivating destinations around the globe! Whether you're seeking the tranquility of scenic landscapes, the allure of historical landmarks, or the excitement of vibrant cities, our curated collection of places to visit offers something for every traveler.",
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
                  Expanded(
                    child: ReusableContainer1(
                      color: AppColors.softPeriwinkle,
                      title: 'Natural Wonders',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ReusableContainer1(
                      color: AppColors.softPeriwinkle,
                      title: 'Nightlife',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ReusableContainer1(
                      color: AppColors.iceBlue,
                      title: 'Landmarks',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ReusableContainer1(
                      color: AppColors.iceBlue,
                      title: 'Cultural',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ReusableContainer1(
                color: AppColors.brightYellow,
                title: 'Book For A Ride Today!',
                textStyle: AppTextStyles.bold20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
