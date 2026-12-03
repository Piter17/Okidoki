final class ApiException implements Exception {
  const ApiException(
    this.title,
    this.message, {
    this.cause,
    this.stackTrace = StackTrace.empty,
  });

  final String title;
  final String message;
  final Object? cause;
  final StackTrace stackTrace;

  @override
  String toString() => '$title: $message';
}
