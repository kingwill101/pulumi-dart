import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the type of index.
enum IndexKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHash("Hash"),
  valueRange("Range"),
  valueSpatial("Spatial");

  static IndexKind fromValue(String value) => switch (value) {
    "Hash" => .valueHash,
    "Range" => .valueRange,
    "Spatial" => .valueSpatial,
    _ => throw ArgumentError('Unknown IndexKind value: $value'),
  };
}
