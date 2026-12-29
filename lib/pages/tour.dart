import 'package:awsome_places/constants/app_colors.dart';
import 'package:awsome_places/constants/app_constants.dart';
import 'package:awsome_places/constants/app_text_style.dart';
import 'package:awsome_places/widgets/app_back_app_bar.dart';
import 'package:awsome_places/widgets/app_button.dart';
import 'package:awsome_places/widgets/app_text_field.dart';
import 'package:awsome_places/widgets/rating_stars.dart';
import 'package:material_ui/material_ui.dart';

class BookTour extends StatefulWidget {
  const BookTour({super.key});

  @override
  State<BookTour> createState() => _BookTourState();
}

class _BookTourState extends State<BookTour> {
  static const List<({String label, String imagePath})> _vehicles = [
    (label: 'Car', imagePath: 'assets/places/car.png'),
    (label: 'Bike', imagePath: 'assets/places/bike.png'),
    (label: 'Bus', imagePath: 'assets/places/bus.png'),
  ];

  String _selectedVehicle = 'Car';
  int _rating = 4;
  int _teamSize = 3;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _countryController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  void _submitBooking() {
    FocusScope.of(context).unfocus();
    final name = _nameController.text.trim();
    final country = _countryController.text.trim();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          name.isEmpty || country.isEmpty
              ? 'Please enter your name and country.'
              : 'Booked $_selectedVehicle for $_teamSize ($name, $country).',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sectionHeadingStyle = AppTextStyles.bold20.copyWith(
      color: AppColors.electricViolet,
    );
    final bodyStyle = AppTextStyles.regular15.copyWith(
      color: AppColors.slateGray,
    );

    return Scaffold(
      appBar: const AppBackAppBar(
        title: 'Lets Book A Tour!',
        titleColor: AppColors.electricViolet,
        iconColor: AppColors.slateGray,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.horizontalPadding,
            8,
            AppConstants.horizontalPadding,
            24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppConstants.placeDescription, style: bodyStyle),
              const SizedBox(height: 18),
              Text('Select A Vehicle', style: sectionHeadingStyle),
              const SizedBox(height: 12),
              Row(
                children: List.generate(_vehicles.length, (index) {
                  final vehicle = _vehicles[index];
                  final isSelected = _selectedVehicle == vehicle.label;

                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: index < _vehicles.length - 1 ? 12 : 0,
                      ),
                      child: GestureDetector(
                        onTap: () =>
                            setState(() => _selectedVehicle = vehicle.label),
                        child: Column(
                          children: [
                            AspectRatio(
                              aspectRatio: 1,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(18),
                                  border: Border.all(
                                    color: isSelected
                                        ? AppColors.electricViolet
                                        : Colors.transparent,
                                    width: 2.5,
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.asset(
                                    vehicle.imagePath,
                                    fit: BoxFit.cover,
                                    filterQuality: FilterQuality.high,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              vehicle.label,
                              style: AppTextStyles.regular15.copyWith(
                                color: isSelected
                                    ? AppColors.electricViolet
                                    : AppColors.royalBlue66,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),
              Text('Selected Place', style: sectionHeadingStyle),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        'assets/places/Cul1.png',
                        fit: BoxFit.cover,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                    Positioned.fill(
                      child: Container(
                        color: Colors.black.withValues(alpha: 0.45),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Selected Place',
                            style: AppTextStyles.bold20.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            AppConstants.placeDescription,
                            style: AppTextStyles.regular15.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 18),
                          StarRating(
                            rating: _rating,
                            onRatingChanged: (value) =>
                                setState(() => _rating = value),
                            starSize: 34,
                            backgroundColor: Colors.white.withValues(
                              alpha: 0.22,
                            ),
                            borderRadius: 14,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Text('Fill The Details', style: sectionHeadingStyle),
              const SizedBox(height: 10),
              AppTextField(
                controller: _nameController,
                label: 'User Name',
                hintText: 'John...',
              ),
              const SizedBox(height: 14),
              AppTextField(
                controller: _countryController,
                label: 'Country',
                hintText: 'Canada...',
              ),
              const SizedBox(height: 16),
              Text('Team Size', style: bodyStyle),
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    width: 68,
                    height: 68,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: AppColors.electricViolet,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$_teamSize',
                      style: AppTextStyles.semiBold32.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Add Or Remove Team Members', style: bodyStyle),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: AppButton(
                                text: 'Add  +',
                                onPressed: () => setState(() => _teamSize++),
                                backgroundColor: AppColors.springMint,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: AppButton(
                                text: 'Remove  -',
                                onPressed: () {
                                  if (_teamSize > 1) {
                                    setState(() => _teamSize--);
                                  }
                                },
                                backgroundColor: AppColors.coralRed,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Divider(height: 1),
              const SizedBox(height: 14),
              Text(AppConstants.placeDescription, style: bodyStyle),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: AppButton(
                  text: 'Submit',
                  onPressed: _submitBooking,
                  backgroundColor: AppColors.brightYellow,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 38,
                    vertical: 12,
                  ),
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
