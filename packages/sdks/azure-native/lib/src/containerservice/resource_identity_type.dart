import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of identity used for the managed cluster. For more information see [use managed identities in AKS](https://docs.microsoft.com/azure/aks/use-managed-identity).
enum ResourceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned"),
  valueNone("None");

  static ResourceIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown ResourceIdentityType value: $value'),
  };
}
