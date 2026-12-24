import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of managed identity used. Can be either 'SystemAssigned' or 'UserAssigned'.
enum CustomDomainIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned");

  static CustomDomainIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    _ => throw ArgumentError('Unknown CustomDomainIdentityType value: $value'),
  };
}
