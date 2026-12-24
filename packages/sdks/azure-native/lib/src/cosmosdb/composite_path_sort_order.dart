import 'package:pulumi/pulumi.dart' as pulumi;

/// Sort order for composite paths.
enum CompositePathSortOrder(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAscending("ascending"),
  valueDescending("descending");

  static CompositePathSortOrder fromValue(String value) => switch (value) {
    "ascending" => .valueAscending,
    "descending" => .valueDescending,
    _ => throw ArgumentError('Unknown CompositePathSortOrder value: $value'),
  };
}
