import 'package:pulumi/pulumi.dart' as pulumi;

/// The concurrency control mode to use for this database.
enum DatabaseConcurrencyMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  concurrencyModeUnspecified("CONCURRENCY_MODE_UNSPECIFIED"),
  optimistic("OPTIMISTIC"),
  pessimistic("PESSIMISTIC"),
  optimisticWithEntityGroups("OPTIMISTIC_WITH_ENTITY_GROUPS");

  static DatabaseConcurrencyMode fromValue(String value) => switch (value) {
    "CONCURRENCY_MODE_UNSPECIFIED" => .concurrencyModeUnspecified,
    "OPTIMISTIC" => .optimistic,
    "PESSIMISTIC" => .pessimistic,
    "OPTIMISTIC_WITH_ENTITY_GROUPS" => .optimisticWithEntityGroups,
    _ => throw ArgumentError('Unknown DatabaseConcurrencyMode value: $value'),
  };
}
