// ignore_for_file: unused_element, unnecessary_cast


/// Result data returned by invokeWithDefault.
class InvokeWithDefaultResult {
  final String? result;

  /// Creates a new [InvokeWithDefaultResult].
  /// [result] Optional.
  const InvokeWithDefaultResult({
    this.result,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'result': ?result,
    };
  }

  factory InvokeWithDefaultResult.fromMap(Map<String, dynamic> map) {
    return InvokeWithDefaultResult(
      result: (() { final guardedValue = map['result']; if (guardedValue == null) return null; return guardedValue as String; })(),
    );
  }
}
