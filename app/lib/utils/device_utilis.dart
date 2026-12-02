import 'package:flutter/foundation.dart';

class DeviceUtils {
  /// Whether touch is expected to be the primary input method.
  ///
  /// Flutter resolves [defaultTargetPlatform] from the browser user agent on
  /// web, so mobile browsers are handled without relying on [Platform].
  static bool get usesTouchInput => switch (defaultTargetPlatform) {
    TargetPlatform.android || TargetPlatform.iOS => true,
    _ => false,
  };
}
