import 'package:build/build.dart';

class const JsonDecoderOptions({
  required final String output,
  required final String className,
  required final String includeDirectory,
  required final String fragment,
  final List<({String uri, String name})> additionalTypes = const [],
}) {
  factory JsonDecoderOptions.from(BuilderOptions options) {
    final output = options.config['output'];
    final className = options.config['class_name'];
    final includeDirectory = options.config['include_directory'];
    final fragment = options.config['fragment'];
    final additionalTypes = options.config['additional_types'];
    if (additionalTypes != null && additionalTypes is! List) {
      throw ArgumentError('additional_types must be a list of package URIs.');
    }

    final types = <({String uri, String name})>[];
    for (final value in additionalTypes as List? ?? const []) {
      if (value is! String) {
        throw ArgumentError('Each additional_types entry must be a string.');
      }
      final match = RegExp(
        r'^package:/?([a-z][a-z0-9_]*(?:/[a-zA-Z0-9_.-]+)+\.dart):([A-Za-z$][A-Za-z0-9_$]*)$',
      ).firstMatch(value);
      if (match == null ||
          match[1]!
              .split('/')
              .any((segment) => segment == '.' || segment == '..')) {
        throw ArgumentError.value(
          value,
          'additional_types',
          'Expected package:package_name/file.dart:ClassName.',
        );
      }
      types.add((uri: 'package:${match[1]}', name: match[2]!));
    }

    var effectiveOptions = JsonDecoderOptions(
      output: output is String && output.isNotEmpty ? output : 'lib/json.dart',
      className: className is String && className.isNotEmpty
          ? className
          : 'JsonConverter',
      includeDirectory: includeDirectory is String && className.isNotEmpty
          ? output
          : '**/*',
      fragment: fragment is String && fragment.isNotEmpty
          ? fragment
          : '.json_frag.dart',
      additionalTypes: types,
    );
    print([
      effectiveOptions.className,
      effectiveOptions.output,
      effectiveOptions.includeDirectory,
      effectiveOptions.fragment,
    ]);
    return effectiveOptions;
  }
}
