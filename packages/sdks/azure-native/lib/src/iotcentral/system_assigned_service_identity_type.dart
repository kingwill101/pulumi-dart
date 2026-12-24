import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of managed service identity (either system assigned, or none).
enum SystemAssignedServiceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSystemAssigned("SystemAssigned");

  static SystemAssignedServiceIdentityType fromValue(String value) =>
      switch (value) {
        "None" => .valueNone,
        "SystemAssigned" => .valueSystemAssigned,
        _ => throw ArgumentError(
          'Unknown SystemAssignedServiceIdentityType value: $value',
        ),
      };
}
