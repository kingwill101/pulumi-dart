import 'package:pulumi/pulumi.dart' as pulumi;

/// The current launch stage of the role. If the `ALPHA` launch stage has been selected for a role, the `stage` field will not be included in the returned definition for the role.
enum OrganizationRoleStage(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  alpha("ALPHA"),
  beta("BETA"),
  ga("GA"),
  deprecated("DEPRECATED"),
  disabled("DISABLED"),
  eap("EAP");

  static OrganizationRoleStage fromValue(String value) => switch (value) {
    "ALPHA" => .alpha,
    "BETA" => .beta,
    "GA" => .ga,
    "DEPRECATED" => .deprecated,
    "DISABLED" => .disabled,
    "EAP" => .eap,
    _ => throw ArgumentError('Unknown OrganizationRoleStage value: $value'),
  };
}
