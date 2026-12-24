import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of Managed Identity used by the DigitalTwinsInstance.
enum DigitalTwinsIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned"),
  valueSystemAssignedUserAssigned("SystemAssigned,UserAssigned");

  static DigitalTwinsIdentityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    "SystemAssigned,UserAssigned" => .valueSystemAssignedUserAssigned,
    _ => throw ArgumentError('Unknown DigitalTwinsIdentityType value: $value'),
  };
}
