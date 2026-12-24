import 'package:pulumi/pulumi.dart' as pulumi;

/// Ascending is the default sort order
enum SortOptionsSortOrder(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ascending("ASCENDING"),
  descending("DESCENDING");

  static SortOptionsSortOrder fromValue(String value) => switch (value) {
    "ASCENDING" => .ascending,
    "DESCENDING" => .descending,
    _ => throw ArgumentError('Unknown SortOptionsSortOrder value: $value'),
  };
}
