import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of managed identity used. Can be either 'SystemAssigned' or 'UserAssigned'.
enum EventSubscriptionIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned");

  static EventSubscriptionIdentityType fromValue(String value) =>
      switch (value) {
        "SystemAssigned" => .valueSystemAssigned,
        "UserAssigned" => .valueUserAssigned,
        _ => throw ArgumentError(
          'Unknown EventSubscriptionIdentityType value: $value',
        ),
      };
}
