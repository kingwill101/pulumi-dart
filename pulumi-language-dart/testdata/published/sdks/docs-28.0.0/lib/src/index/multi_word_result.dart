// ignore_for_file: unused_element, unnecessary_cast


/// Result data returned by multiWord.
class MultiWordResult {
  /// Will be the opposite of in_.
  final bool? out;

  /// Creates a new [MultiWordResult].
  /// [out] Will be the opposite of in_.
  const MultiWordResult({
    this.out,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'out': ?out,
    };
  }

  factory MultiWordResult.fromMap(Map<String, dynamic> map) {
    return MultiWordResult(
      out: (() { final guardedValue = map['out']; if (guardedValue == null) return null; return guardedValue as bool; })(),
    );
  }
}
