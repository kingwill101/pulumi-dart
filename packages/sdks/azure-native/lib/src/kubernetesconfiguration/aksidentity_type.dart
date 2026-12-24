import 'package:pulumi/pulumi.dart' as pulumi;

/// The identity type.
enum AKSIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned");

  static AKSIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    _ => throw ArgumentError('Unknown AKSIdentityType value: $value'),
  };
}
