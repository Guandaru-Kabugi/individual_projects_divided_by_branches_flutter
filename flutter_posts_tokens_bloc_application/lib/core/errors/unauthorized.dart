class Unauthorized implements Exception {
  final String message;

  Unauthorized({required this.message});

  @override
  String toString() => message;
}
