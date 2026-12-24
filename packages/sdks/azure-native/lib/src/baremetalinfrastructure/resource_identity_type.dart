import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of identity used for the Azure Bare Metal Storage Instance. The type 'SystemAssigned' refers to an implicitly created identity. The type 'None' will remove any identities from the Azure Bare Metal Storage Instance.
enum ResourceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned"),
  valueNone("None");

  static ResourceIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown ResourceIdentityType value: $value'),
  };
}
