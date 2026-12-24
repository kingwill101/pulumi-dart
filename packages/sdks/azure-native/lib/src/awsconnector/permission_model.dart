import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes how the IAM roles required for stack set operations are created. By default, SELF-MANAGED is specified.
enum PermissionModel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sELFMANAGED("SELF_MANAGED"),
  sERVICEMANAGED("SERVICE_MANAGED");

  static PermissionModel fromValue(String value) => switch (value) {
    "SELF_MANAGED" => .sELFMANAGED,
    "SERVICE_MANAGED" => .sERVICEMANAGED,
    _ => throw ArgumentError('Unknown PermissionModel value: $value'),
  };
}
