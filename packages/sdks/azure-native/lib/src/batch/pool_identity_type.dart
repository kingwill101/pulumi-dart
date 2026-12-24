import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of identity used for the Batch Pool.
enum PoolIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  userAssigned("UserAssigned"),
  none("None");

  static PoolIdentityType fromValue(String value) => switch (value) {
    "UserAssigned" => .userAssigned,
    "None" => .none,
    _ => throw ArgumentError('Unknown PoolIdentityType value: $value'),
  };
}
