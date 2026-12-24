import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The index's ancestor mode. Must not be ANCESTOR_MODE_UNSPECIFIED.
enum IndexAncestor(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ancestorModeUnspecified("ANCESTOR_MODE_UNSPECIFIED"),
  none("NONE"),
  allAncestors("ALL_ANCESTORS");

  static IndexAncestor fromValue(String value) => switch (value) {
    "ANCESTOR_MODE_UNSPECIFIED" => .ancestorModeUnspecified,
    "NONE" => .none,
    "ALL_ANCESTORS" => .allAncestors,
    _ => throw ArgumentError('Unknown IndexAncestor value: $value'),
  };
}
