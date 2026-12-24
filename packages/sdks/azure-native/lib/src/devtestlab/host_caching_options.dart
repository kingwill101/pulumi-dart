import 'package:pulumi/pulumi.dart' as pulumi;

/// Caching option for a data disk (i.e. None, ReadOnly, ReadWrite).
enum HostCachingOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  readOnly("ReadOnly"),
  readWrite("ReadWrite");

  static HostCachingOptions fromValue(String value) => switch (value) {
    "None" => .none,
    "ReadOnly" => .readOnly,
    "ReadWrite" => .readWrite,
    _ => throw ArgumentError('Unknown HostCachingOptions value: $value'),
  };
}
