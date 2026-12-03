import 'package:build/build.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:glob/glob.dart';

import 'json_decoder_options.dart';

class JsonMergeBuilder implements Builder {
  JsonMergeBuilder(this.options);

  final JsonDecoderOptions options;

  @override
  Map<String, List<String>> get buildExtensions => {
    r'$package$': [options.output],
  };

  @override
  Future<void> build(BuildStep buildStep) async {
    final fragments = <AssetId>[];

    await for (final asset in buildStep.findAssets(
      Glob('**/*${options.fragment}'),
    )) {
      fragments.add(asset);
    }

    final imports = <String>{};
    final entries = <String>[];
    final configuredClasses = <String>{};

    for (var index = 0; index < options.additionalTypes.length; index++) {
      final type = options.additionalTypes[index];
      final asset = AssetId.resolve(Uri.parse(type.uri));
      if (!await buildStep.resolver.isLibrary(asset)) {
        throw ArgumentError('Not a Dart library: ${type.uri}');
      }
      final library = await buildStep.resolver.libraryFor(asset);
      final element = library.exportNamespace.get2(type.name);
      if (element is! ClassElement ||
          !element.constructors.any((constructor) {
            final parameters = constructor.formalParameters;
            return constructor.name == 'fromJson' &&
                parameters.any((parameter) => parameter.isPositional) &&
                parameters
                        .where((parameter) => parameter.isRequiredPositional)
                        .length <=
                    1 &&
                !parameters.any((parameter) => parameter.isRequiredNamed);
          })) {
        throw ArgumentError(
          '${type.uri}:${type.name} must export a class with a fromJson constructor '
          'callable with one positional argument.',
        );
      }
      final key = '${element.library.uri}:${element.name}';
      if (!configuredClasses.add(key)) continue;
      final prefix = '_jsonExtra$index';
      imports.add("import '${type.uri}' as $prefix;");
      entries.add(
        '    $prefix.${type.name}: (json) => $prefix.${type.name}.fromJson(json),',
      );
    }

    entries.insertAll(0, [
      "    String: (json) => '\$json',",
      "    DateTime: (json) => DateTime.parse('\$json'),",
    ]);

    for (final fragment in fragments) {
      final content = await buildStep.readAsString(fragment);

      String? importLine;
      String? importUri;
      for (final line in content.split('\n')) {
        if (line.startsWith('import')) {
          importLine = line;
          importUri = RegExp(r"^import '([^']+)';$").firstMatch(line)?[1];
        }
        if (line.startsWith('const \$jsonDecoder_')) {
          final factory = line.split('\"')[1].split('\"')[0];
          final name = factory.split(':').first;
          if (configuredClasses.contains('$importUri:$name')) continue;
          if (importLine != null) imports.add(importLine);
          entries.add('    $factory,');
        }
      }
    }

    const decoder = "typedef Decoder = Object Function(dynamic);";

    final buffer = StringBuffer()
      ..writeln('// GENERATED CODE - DO NOT MODIFY BY HAND')
      ..writeAll(
        imports.isEmpty ? ["$decoder\n"] : [...imports, '\n$decoder\n'],
        "\n",
      )
      ..writeln('class ${options.className} {')
      ..writeln('  static T fromJson<T>(dynamic json) {')
      ..writeln('    final factory = _factories[T];')
      ..writeln(
        "    if (factory == null) throw StateError('No JSON factory registered for type T.');",
      )
      ..writeln('    return factory(json) as T;')
      ..writeln('  }')
      ..writeln()
      ..writeln('  static T? tryFromJson<T>(dynamic json) {')
      ..writeln('    final factory = _factories[T];')
      ..writeln('    return factory == null ? null : factory(json) as T;')
      ..writeln('  }')
      ..writeln()
      ..writeln('  static final Map<Type, Decoder> _factories = {')
      ..writeAll(entries.isEmpty ? [] : [entries.join('\n'), '\n'])
      ..writeln('  };')
      ..writeln('}');

    final output = AssetId(buildStep.inputId.package, options.output);
    await buildStep.writeAsString(output, buffer.toString());
  }
}
