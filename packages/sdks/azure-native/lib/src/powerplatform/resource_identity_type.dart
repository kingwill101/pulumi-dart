import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of identity used for the EnterprisePolicy. Currently, the only supported type is 'SystemAssigned', which implicitly creates an identity.
enum ResourceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  systemAssigned("SystemAssigned"),
  none("None");

  static ResourceIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .systemAssigned,
    "None" => .none,
    _ => throw ArgumentError('Unknown ResourceIdentityType value: $value'),
  };
}
