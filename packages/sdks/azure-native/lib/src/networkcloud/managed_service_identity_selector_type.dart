import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of managed identity that is being selected.
enum ManagedServiceIdentitySelectorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssignedIdentity("SystemAssignedIdentity"),
  valueUserAssignedIdentity("UserAssignedIdentity");

  static ManagedServiceIdentitySelectorType fromValue(String value) =>
      switch (value) {
        "SystemAssignedIdentity" => .valueSystemAssignedIdentity,
        "UserAssignedIdentity" => .valueUserAssignedIdentity,
        _ => throw ArgumentError(
          'Unknown ManagedServiceIdentitySelectorType value: $value',
        ),
      };
}
