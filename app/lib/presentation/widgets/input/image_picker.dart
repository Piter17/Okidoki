import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:okidoki/core/core.dart';
import 'package:okidoki/presentation/presentation.dart';

class ImagePicker extends StatefulWidget {
  const ImagePicker({
    super.key,
    this.initialImage,
    this.diameter = 150,
    this.onChanged,
    this.value,
  });

  final FileContent? value;
  final String? initialImage;
  final double diameter;
  final void Function(FileContent? img)? onChanged;

  @override
  State<ImagePicker> createState() => _ImagePickerState();
}

class _ImagePickerState extends State<ImagePicker> {
  Future<void> _pickImage() async {
    final result = await FilePicker.pickFiles(type: FileType.image);
    if (result.length != 1) {
      return;
    }

    final selectedItem = result.first;
    final Uint8List content;
    if (kIsWeb) {
      content = await selectedItem.readAsBytes();
    } else {
      final path = selectedItem.path;
      if (path == null) {
        throw StateError('Selected local image has no file path.');
      }
      content = await File(path).readAsBytes();
    }

    if (!mounted) {
      return;
    }
    widget.onChanged?.call(
      FileContent(
        content: content,
        contentType: 'application/octet-stream',
        fileName: selectedItem.name,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final outlineColor = context.palette.border;
    final diameter = widget.diameter;
    final ImageProvider? image = widget.value != null
        ? MemoryImage(widget.value!.content)
        : widget.initialImage != null
        ? NetworkImage(widget.initialImage!)
        : null;

    return Align(
      child: SizedBox.square(
        dimension: diameter,
        child: CustomPaint(
          size: Size.square(diameter),
          foregroundPainter: DashedRectanglePainter(
            color: outlineColor,
            strokeWidth: 2,
            dashLength: 10,
            dashSpace: 10,
            radius: Radius.circular(diameter / 2),
          ),
          child: InteractiveSurface(
            onTap: _pickImage,
            borderRadius: BorderRadius.circular(diameter / 2),
            builder: (context, isHighlighted, child) => ClipOval(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  child,
                  AnimatedContainer(
                    duration: context.values.fadeInDuration,
                    color: isHighlighted
                        ? context.appColors.black.withValues(alpha: 0.24)
                        : context.appColors.black.withValues(alpha: 0.12),
                  ),
                  Center(
                    child: Icon(
                      Icons.add,
                      size: 24,
                      color: outlineColor,
                    ),
                  ),
                ],
              ),
            ),
            child: CircleImage(
              diameter: diameter,
              image: image,
              fallback: const SizedBox.expand(),
            ),
          ),
        ),
      ),
    );
  }
}

class ImageFormPicker extends FormField<FileContent> {
  ImageFormPicker({
    super.key,
    String? initialImage,
    double? radius,
    ValueChanged<FileContent?>? onChanged,
    super.onSaved,
    super.enabled = true,
  }) : super(
         initialValue: null,
         builder: (FormFieldState<FileContent> field) {
           void onChangedHandler(FileContent? value) {
             field.didChange(value);
             onChanged?.call(value);
           }

           return UnmanagedRestorationScope(
             bucket: field.bucket,
             child: ImagePicker(
               initialImage: initialImage,
               onChanged: onChangedHandler,
               diameter: radius ?? 150,
               value: field.value,
             ),
           );
         },
       );
}

class DashedRectanglePainter extends CustomPainter {
  DashedRectanglePainter({
    required this.color,
    required this.strokeWidth,
    required this.dashLength,
    required this.dashSpace,
    required this.radius,
  });

  final Color color;
  final double strokeWidth;
  final double dashLength;
  final double dashSpace;
  final Radius radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          radius,
        ),
      );

    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final nextDistance = distance + dashLength;
        canvas.drawPath(
          metric.extractPath(
            distance,
            nextDistance < metric.length ? nextDistance : metric.length,
          ),
          paint,
        );
        distance = nextDistance + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(DashedRectanglePainter oldDelegate) {
    return color != oldDelegate.color ||
        strokeWidth != oldDelegate.strokeWidth ||
        dashLength != oldDelegate.dashLength ||
        dashSpace != oldDelegate.dashSpace ||
        radius != oldDelegate.radius;
  }
}
