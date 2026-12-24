import 'package:pulumi/pulumi.dart' as pulumi;

/// The Azure scope to which the license will apply.
enum ScopeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTenant("Tenant"),
  valueSubscription("Subscription"),
  valueResourceGroup("ResourceGroup");

  static ScopeType fromValue(String value) => switch (value) {
    "Tenant" => .valueTenant,
    "Subscription" => .valueSubscription,
    "ResourceGroup" => .valueResourceGroup,
    _ => throw ArgumentError('Unknown ScopeType value: $value'),
  };
}
