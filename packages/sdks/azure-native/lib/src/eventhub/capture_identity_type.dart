import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of Azure Active Directory Managed Identity.
enum CaptureIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned");

  static CaptureIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    _ => throw ArgumentError('Unknown CaptureIdentityType value: $value'),
  };
}
