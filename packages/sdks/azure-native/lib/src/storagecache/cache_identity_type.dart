import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of identity used for the cache
enum CacheIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned"),
  valueSystemAssignedUserAssigned("SystemAssigned, UserAssigned"),
  valueNone("None");

  static CacheIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    "SystemAssigned, UserAssigned" => .valueSystemAssignedUserAssigned,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown CacheIdentityType value: $value'),
  };
}
