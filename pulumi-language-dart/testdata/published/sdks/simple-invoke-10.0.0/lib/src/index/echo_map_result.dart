// ignore_for_file: unused_element, unnecessary_cast


/// Result data returned by echoMap.
class EchoMapResult {
  final Map<String, String>? stringMap;

  /// Creates a new [EchoMapResult].
  /// [stringMap] Optional.
  const EchoMapResult({
    this.stringMap,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stringMap': ?stringMap,
    };
  }

  factory EchoMapResult.fromMap(Map<String, dynamic> map) {
    return EchoMapResult(
      stringMap: (() { final guardedValue = map['stringMap']; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); })(),
    );
  }
}
