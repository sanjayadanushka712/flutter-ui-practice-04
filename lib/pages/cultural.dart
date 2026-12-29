import 'package:awsome_places/constants/app_colors.dart';
import 'package:awsome_places/constants/app_constants.dart';
import 'package:awsome_places/constants/app_text_style.dart';
import 'package:awsome_places/widgets/app_back_app_bar.dart';
import 'package:awsome_places/widgets/app_button.dart';
import 'package:awsome_places/widgets/app_text_field.dart';
import 'package:awsome_places/widgets/rating_stars.dart';
import 'package:material_ui/material_ui.dart';

class Cultural extends StatefulWidget {
  const Cultural({super.key});

  @override
  State<Cultural> createState() => _CulturalState();
}

class _CulturalState extends State<Cultural> {
  int _rating = 4;
  final TextEditingController _feedbackController = TextEditingController();

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _submitFeedback() {
    FocusScope.of(context).unfocus();
    final feedback = _feedbackController.text.trim();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          feedback.isEmpty
              ? 'Rated $_rating out of 5 stars.'
              : 'Thanks! Rated $_rating/5 and sent your feedback.',
        ),
      ),
    );
    _feedbackController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final sectionStyle = AppTextStyles.bold20.copyWith(
      color: AppColors.amberOrange,
    );
    final bodyStyle = AppTextStyles.regular15.copyWith(
      color: AppColors.charcoal75,
    );

    return Scaffold(
      appBar: const AppBackAppBar(
        title: 'Cultural',
        titleColor: AppColors.crimsonRed,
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
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  AppConstants.placeDescription,
                  style: AppTextStyles.regular15.copyWith(
                    color: AppColors.slateGray,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  'assets/places/Cul1.png',
                  width: double.infinity,
                  height: 260,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                AppConstants.placeDescription,
                textAlign: TextAlign.center,
                style: bodyStyle,
              ),
              const SizedBox(height: 20),
              Text('Rate This Place', style: sectionStyle),
              const SizedBox(height: 12),
              StarRating(
                rating: _rating,
                onRatingChanged: (value) => setState(() => _rating = value),
              ),
              const SizedBox(height: 20),
              Text(
                AppConstants.placeDescription,
                textAlign: TextAlign.center,
                style: bodyStyle,
              ),
              const SizedBox(height: 20),
              Text('Send Feedback', style: sectionStyle),
              const SizedBox(height: 12),
              AppTextField(controller: _feedbackController),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: AppButton(
                  text: 'Submit',
                  onPressed: _submitFeedback,
                  backgroundColor: AppColors.brightYellow,
                  textStyle: AppTextStyles.semiBold16.copyWith(
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
