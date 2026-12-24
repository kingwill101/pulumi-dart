import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of caching to enable for the disk.
enum CachingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  readOnly("ReadOnly"),
  readWrite("ReadWrite");

  static CachingType fromValue(String value) => switch (value) {
    "None" => .none,
    "ReadOnly" => .readOnly,
    "ReadWrite" => .readWrite,
    _ => throw ArgumentError('Unknown CachingType value: $value'),
  };
}
