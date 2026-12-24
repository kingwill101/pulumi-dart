import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of managed service identity.
enum ManagedServiceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUserAssigned("UserAssigned");

  static ManagedServiceIdentityType fromValue(String value) => switch (value) {
    "UserAssigned" => .valueUserAssigned,
    _ => throw ArgumentError(
      'Unknown ManagedServiceIdentityType value: $value',
    ),
  };
}
