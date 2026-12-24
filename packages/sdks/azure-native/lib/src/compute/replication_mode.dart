import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional parameter which specifies the mode to be used for replication. This property is not updatable.
enum ReplicationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  full("Full"),
  shallow("Shallow");

  static ReplicationMode fromValue(String value) => switch (value) {
    "Full" => .full,
    "Shallow" => .shallow,
    _ => throw ArgumentError('Unknown ReplicationMode value: $value'),
  };
}
