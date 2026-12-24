import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether public IP addresses can be assigned to virtual machines on this subnet (i.e. Allow, Deny).
enum UsagePermissionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  deny("Deny"),
  allow("Allow");

  static UsagePermissionType fromValue(String value) => switch (value) {
    "Default" => .default_,
    "Deny" => .deny,
    "Allow" => .allow,
    _ => throw ArgumentError('Unknown UsagePermissionType value: $value'),
  };
}
