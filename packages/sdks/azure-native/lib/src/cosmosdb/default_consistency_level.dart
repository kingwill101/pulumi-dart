import 'package:pulumi/pulumi.dart' as pulumi;

/// The default consistency level and configuration settings of the Cosmos DB account.
enum DefaultConsistencyLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEventual("Eventual"),
  valueSession("Session"),
  valueBoundedStaleness("BoundedStaleness"),
  valueStrong("Strong"),
  valueConsistentPrefix("ConsistentPrefix");

  static DefaultConsistencyLevel fromValue(String value) => switch (value) {
    "Eventual" => .valueEventual,
    "Session" => .valueSession,
    "BoundedStaleness" => .valueBoundedStaleness,
    "Strong" => .valueStrong,
    "ConsistentPrefix" => .valueConsistentPrefix,
    _ => throw ArgumentError('Unknown DefaultConsistencyLevel value: $value'),
  };
}
