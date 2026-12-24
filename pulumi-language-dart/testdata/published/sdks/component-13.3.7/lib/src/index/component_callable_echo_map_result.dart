// ignore_for_file: unused_element, unnecessary_cast


/// Result data returned by ComponentCallable.echoMap.
class ComponentCallableEchoMapResult {
  final Map<String, String> stringMap;

  /// Creates a new [ComponentCallableEchoMapResult].
  /// [stringMap] Required.
  const ComponentCallableEchoMapResult({
    required this.stringMap,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stringMap': stringMap,
    };
  }

  factory ComponentCallableEchoMapResult.fromMap(Map<String, dynamic> map) {
    return ComponentCallableEchoMapResult(
      stringMap: (map['stringMap'] as Map).cast<String, String>(),
    );
  }
}
