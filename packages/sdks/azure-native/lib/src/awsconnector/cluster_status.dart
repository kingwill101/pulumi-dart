import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ClusterStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aCTIVE("ACTIVE"),
  cREATING("CREATING"),
  dELETING("DELETING"),
  fAILED("FAILED"),
  pENDING("PENDING"),
  uPDATING("UPDATING");

  static ClusterStatus fromValue(String value) => switch (value) {
    "ACTIVE" => .aCTIVE,
    "CREATING" => .cREATING,
    "DELETING" => .dELETING,
    "FAILED" => .fAILED,
    "PENDING" => .pENDING,
    "UPDATING" => .uPDATING,
    _ => throw ArgumentError('Unknown ClusterStatus value: $value'),
  };
}
