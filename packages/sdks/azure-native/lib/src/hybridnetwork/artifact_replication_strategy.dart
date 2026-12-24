import 'package:pulumi/pulumi.dart' as pulumi;

/// The replication strategy.
enum ArtifactReplicationStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueSingleReplication("SingleReplication");

  static ArtifactReplicationStrategy fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "SingleReplication" => .valueSingleReplication,
    _ => throw ArgumentError(
      'Unknown ArtifactReplicationStrategy value: $value',
    ),
  };
}
