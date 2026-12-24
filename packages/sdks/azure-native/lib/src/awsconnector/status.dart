import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the account in the organization.
enum Status(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aCTIVE("ACTIVE"),
  pENDINGCLOSURE("PENDING_CLOSURE"),
  sUSPENDED("SUSPENDED");

  static Status fromValue(String value) => switch (value) {
    "ACTIVE" => .aCTIVE,
    "PENDING_CLOSURE" => .pENDINGCLOSURE,
    "SUSPENDED" => .sUSPENDED,
    _ => throw ArgumentError('Unknown Status value: $value'),
  };
}
