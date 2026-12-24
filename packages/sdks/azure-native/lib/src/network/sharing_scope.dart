import 'package:pulumi/pulumi.dart' as pulumi;

/// Set this property to Tenant to allow sharing subnet with other subscriptions in your AAD tenant. This property can only be set if defaultOutboundAccess is set to false, both properties can only be set if subnet is empty.
enum SharingScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTenant("Tenant"),
  valueDelegatedServices("DelegatedServices");

  static SharingScope fromValue(String value) => switch (value) {
    "Tenant" => .valueTenant,
    "DelegatedServices" => .valueDelegatedServices,
    _ => throw ArgumentError('Unknown SharingScope value: $value'),
  };
}
