class SnowflakeId implements Comparable<SnowflakeId> {
  static final _min = BigInt.parse('-9223372036854775808');
  static final _max = BigInt.parse('9223372036854775807');

  static final zero = SnowflakeId._(BigInt.zero);

  // Zakres, w którym liczby całkowite są bezpieczne także w JavaScript.
  static const _maxSafeInteger = 9007199254740991;

  final BigInt value;

  const SnowflakeId._(this.value);

  factory SnowflakeId(int value) => SnowflakeId._(BigInt.from(value));

  factory SnowflakeId.fromString(String value) => SnowflakeId.fromJson(value);

  factory SnowflakeId.fromJson(Object? json) {
    final BigInt value;

    if (json is String) {
      if (!RegExp(r'^-?(0|[1-9][0-9]*)$').hasMatch(json)) {
        throw FormatException('Nieprawidłowy SnowflakeId: $json');
      }
      value = BigInt.parse(json);
    } else if (json is int) {
      if (json < -_maxSafeInteger || json > _maxSafeInteger) {
        throw FormatException(
          'Liczba SnowflakeId może utracić precyzję. '
          'Serwer powinien wysłać ją jako string.',
        );
      }
      value = BigInt.from(json);
    } else {
      throw FormatException(
        'SnowflakeId musi być stringiem lub liczbą całkowitą.',
      );
    }

    if (value < _min || value > _max) {
      throw FormatException('SnowflakeId poza zakresem C# long.');
    }

    return SnowflakeId._(value);
  }

  // Serwer akceptuje string, więc zawsze wysyłamy bezpieczną reprezentację.
  String toJson() => value.toString();

  @override
  String toString() => value.toString();

  @override
  int compareTo(SnowflakeId other) => value.compareTo(other.value);

  bool operator <(SnowflakeId other) => compareTo(other) < 0;
  bool operator <=(SnowflakeId other) => compareTo(other) <= 0;
  bool operator >(SnowflakeId other) => compareTo(other) > 0;
  bool operator >=(SnowflakeId other) => compareTo(other) >= 0;

  int operator %(int other) => (value % BigInt.from(other)).toInt();

  @override
  bool operator ==(Object other) =>
      other is SnowflakeId && value == other.value;

  @override
  int get hashCode => value.hashCode;
}

extension SnowflakeIdX on SnowflakeId? {
  bool get isNullOrZero => this == null || this == SnowflakeId.zero;
  bool get isNotNullOrZero => !isNullOrZero;
}

extension NullStrToSnowflakeIdX on String? {
  SnowflakeId? toNullableSnowflake() =>
      this == null ? null : SnowflakeId.fromString(this!);
}

extension StrToSnowflakeIdX on String {
  SnowflakeId toSnowflake() => SnowflakeId.fromString(this);
}
