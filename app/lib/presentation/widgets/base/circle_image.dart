import 'package:okidoki/presentation/presentation.dart';

class CircleImage extends StatelessWidget {
  const CircleImage({
    super.key,
    required this.diameter,
    required this.fallback,
    this.image,
    this.backgroundColor,
    this.border,
    this.foreground,
  });

  final double diameter;
  final ImageProvider? image;
  final Widget fallback;
  final Color? backgroundColor;
  final BoxBorder? border;
  final Widget? foreground;

  @override
  Widget build(BuildContext context) {
    return Align(
      child: LayoutBuilder(
        builder: (context, constraints) {
          var available = diameter;
          if (constraints.maxWidth.isFinite &&
              constraints.maxWidth < available) {
            available = constraints.maxWidth;
          }
          if (constraints.maxHeight.isFinite &&
              constraints.maxHeight < available) {
            available = constraints.maxHeight;
          }

          return ClipOval(
            child: SizedBox.square(
              dimension: available,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: backgroundColor,
                  border: border,
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (image case final image?)
                      Image(
                        image: image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => fallback,
                      )
                    else
                      fallback,
                    ?foreground,
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
