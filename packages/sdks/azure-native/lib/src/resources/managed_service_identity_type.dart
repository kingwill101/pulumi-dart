import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the managed identity.
enum ManagedServiceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  userAssigned("UserAssigned");

  static ManagedServiceIdentityType fromValue(String value) => switch (value) {
    "UserAssigned" => .userAssigned,
    _ => throw ArgumentError(
      'Unknown ManagedServiceIdentityType value: $value',
    ),
  };
}
