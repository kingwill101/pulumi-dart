import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of identity to use. Values can be systemAssignedIdentity, userAssignedIdentity, or delegatedResourceIdentity.
enum KeyEncryptionKeyIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  systemAssignedIdentity("SystemAssignedIdentity"),
  userAssignedIdentity("UserAssignedIdentity");

  static KeyEncryptionKeyIdentityType fromValue(String value) =>
      switch (value) {
        "SystemAssignedIdentity" => .systemAssignedIdentity,
        "UserAssignedIdentity" => .userAssignedIdentity,
        _ => throw ArgumentError(
          'Unknown KeyEncryptionKeyIdentityType value: $value',
        ),
      };
}
