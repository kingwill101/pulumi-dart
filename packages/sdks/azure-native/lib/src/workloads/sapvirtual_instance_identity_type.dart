import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of managed identity assigned to this resource.
enum SAPVirtualInstanceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  userAssigned("UserAssigned");

  static SAPVirtualInstanceIdentityType fromValue(String value) =>
      switch (value) {
        "None" => .none,
        "UserAssigned" => .userAssigned,
        _ => throw ArgumentError(
          'Unknown SAPVirtualInstanceIdentityType value: $value',
        ),
      };
}
