import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lontoc_mobprog/constants.dart';
import 'package:material_ui/material_ui.dart';

/// Reusable widget for the post image area.
///
/// Accepts either a network URL (starts with "http") or an asset path
/// (e.g. 'assets/images/minji.jpg') and shows a loading indicator
/// and an error placeholder. An empty path shows the same placeholder.
class PostImage extends StatelessWidget {
  final String imagePath;
  final double? height;
  final double? borderRadius;
  final BoxFit fit;
  final Alignment alignment;

  const PostImage({
    super.key,
    required this.imagePath,
    this.height,
    this.borderRadius,
    this.fit = BoxFit.cover,
    this.alignment = const Alignment(0, -0.7),
  });

  bool get _isNetwork => imagePath.startsWith('http');

  @override
  Widget build(BuildContext context) {
    final imageHeight = height ?? ScreenUtil().setHeight(220);
    final radius = borderRadius ?? ScreenUtil().setSp(8);

    Widget fallback() => Container(
      height: imageHeight,
      width: double.infinity,
      color: Colors.grey[300],
      alignment: Alignment.center,
      child: Icon(
        Icons.broken_image,
        color: Colors.grey,
        size: ScreenUtil().setSp(40),
      ),
    );

    // Nothing to load: show the placeholder instead of a failed request.
    if (imagePath.trim().isEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: fallback(),
      );
    }

    final ImageProvider provider = _isNetwork
        ? NetworkImage(imagePath)
        : AssetImage(imagePath) as ImageProvider;

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image(
        image: provider,
        width: double.infinity,
        height: imageHeight,
        fit: fit,
        alignment: alignment,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          final total = loadingProgress.expectedTotalBytes;
          return Container(
            height: imageHeight,
            color: Colors.grey[200],
            alignment: Alignment.center,
            child: CircularProgressIndicator(
              value: total != null
                  ? loadingProgress.cumulativeBytesLoaded / total
                  : null,
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => fallback(),
      ),
    );
  }
}

/// Stand-in for a post whose photo is not available yet.
class PostPlaceholder extends StatelessWidget {
  const PostPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: ScreenUtil().setHeight(150),
      decoration: BoxDecoration(
        color: appTextLight,
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
      ),
      child: Icon(
        Icons.image_outlined,
        color: appLight,
        size: ScreenUtil().setSp(48),
      ),
    );
  }
}
