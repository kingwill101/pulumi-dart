import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage Class Access Mode
enum AccessMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  readWriteOnce("ReadWriteOnce"),
  readWriteMany("ReadWriteMany");

  static AccessMode fromValue(String value) => switch (value) {
    "ReadWriteOnce" => .readWriteOnce,
    "ReadWriteMany" => .readWriteMany,
    _ => throw ArgumentError('Unknown AccessMode value: $value'),
  };
}
