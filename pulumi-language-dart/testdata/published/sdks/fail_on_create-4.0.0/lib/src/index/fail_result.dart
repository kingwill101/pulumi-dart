// ignore_for_file: unused_element, unnecessary_cast


/// Result data returned by fail.
class FailResult {
  final String? message;
  final bool? value;

  /// Creates a new [FailResult].
  /// [message] Optional.
  /// [value] Optional.
  const FailResult({
    this.message,
    this.value,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': ?message,
      'value': ?value,
    };
  }

  factory FailResult.fromMap(Map<String, dynamic> map) {
    return FailResult(
      message: (() { final guardedValue = map['message']; if (guardedValue == null) return null; return guardedValue as String; })(),
      value: (() { final guardedValue = map['value']; if (guardedValue == null) return null; return guardedValue as bool; })(),
    );
  }
}
