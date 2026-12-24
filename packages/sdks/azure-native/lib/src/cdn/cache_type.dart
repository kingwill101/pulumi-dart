import 'package:pulumi/pulumi.dart' as pulumi;

/// The level at which the content needs to be cached.
enum CacheType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  all("All");

  static CacheType fromValue(String value) => switch (value) {
    "All" => .all,
    _ => throw ArgumentError('Unknown CacheType value: $value'),
  };
}
