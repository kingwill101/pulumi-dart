import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the type of the job. Valid modes are `Cloud` and 'Edge'.
enum JobType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCloud("Cloud"),
  valueEdge("Edge");

  static JobType fromValue(String value) => switch (value) {
    "Cloud" => .valueCloud,
    "Edge" => .valueEdge,
    _ => throw ArgumentError('Unknown JobType value: $value'),
  };
}
