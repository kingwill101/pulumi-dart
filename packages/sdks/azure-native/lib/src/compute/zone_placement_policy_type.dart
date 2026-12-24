import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the policy for resource's placement in availability zone. Possible values are: **Any** (used for Virtual Machines), **Auto** (used for Virtual Machine Scale Sets) - An availability zone will be automatically picked by system as part of resource creation.
enum ZonePlacementPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  any("Any");

  static ZonePlacementPolicyType fromValue(String value) => switch (value) {
    "Any" => .any,
    _ => throw ArgumentError('Unknown ZonePlacementPolicyType value: $value'),
  };
}
