import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum DeploymentStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cOMPLETED("COMPLETED"),
  eLIGIBLE("ELIGIBLE"),
  iNPROGRESS("IN_PROGRESS"),
  nOTELIGIBLE("NOT_ELIGIBLE"),
  pENDINGUPDATE("PENDING_UPDATE");

  static DeploymentStatus fromValue(String value) => switch (value) {
    "COMPLETED" => .cOMPLETED,
    "ELIGIBLE" => .eLIGIBLE,
    "IN_PROGRESS" => .iNPROGRESS,
    "NOT_ELIGIBLE" => .nOTELIGIBLE,
    "PENDING_UPDATE" => .pENDINGUPDATE,
    _ => throw ArgumentError('Unknown DeploymentStatus value: $value'),
  };
}
