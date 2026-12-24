import 'package:pulumi/pulumi.dart' as pulumi;

/// type of target scope
enum ScopeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueResourceGroup("ResourceGroup"),
  valueResource("Resource"),
  valueSubscription("Subscription");

  static ScopeType fromValue(String value) => switch (value) {
    "ResourceGroup" => .valueResourceGroup,
    "Resource" => .valueResource,
    "Subscription" => .valueSubscription,
    _ => throw ArgumentError('Unknown ScopeType value: $value'),
  };
}
