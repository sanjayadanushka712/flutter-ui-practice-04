import 'package:material_ui/material_ui.dart';

class ReusableCard2 extends StatelessWidget {
  final String title;
  final String imagePath;
  final String description;

  final TextStyle? titleStyle;
  final TextStyle? descriptionStyle;

  final Color backgroundColor;
  final double borderRadius;
  final double imageBorderRadius;

  final double? imageWidth;
  final double? imageHeight;
  final BoxFit imageFit;
  final FilterQuality filterQuality;
  final EdgeInsetsGeometry contentPadding;
  final VoidCallback? onTap;

  const ReusableCard2({
    super.key,
    required this.title,
    required this.imagePath,
    required this.description,
    this.titleStyle,
    this.descriptionStyle,
    this.backgroundColor = Colors.white,
    this.borderRadius = 12.0,
    this.imageBorderRadius = 0.0,
    this.imageWidth = double.infinity,
    this.imageHeight,
    this.imageFit = BoxFit.cover,
    this.filterQuality = FilterQuality.high,
    this.contentPadding = const EdgeInsets.all(16.0),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cardShape = BorderRadius.circular(borderRadius);

    return Material(
      color: backgroundColor,
      borderRadius: cardShape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: cardShape,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: contentPadding,
              child: Text(
                title,
                style:
                    titleStyle ??
                    Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(imageBorderRadius),
                child: Image.asset(
                  imagePath,
                  width: imageWidth,
                  height: imageHeight,
                  fit: imageFit,
                  filterQuality: filterQuality,
                ),
              ),
            ),
            Padding(
              padding: contentPadding,
              child: Text(
                description,
                style:
                    descriptionStyle ??
                    Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: Colors.black87),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
