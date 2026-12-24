import 'package:pulumi/pulumi.dart' as pulumi;

/// Sql always encrypted AKV authentication type. Type: string.
enum SqlAlwaysEncryptedAkvAuthType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  servicePrincipal("ServicePrincipal"),
  managedIdentity("ManagedIdentity"),
  userAssignedManagedIdentity("UserAssignedManagedIdentity");

  static SqlAlwaysEncryptedAkvAuthType fromValue(String value) =>
      switch (value) {
        "ServicePrincipal" => .servicePrincipal,
        "ManagedIdentity" => .managedIdentity,
        "UserAssignedManagedIdentity" => .userAssignedManagedIdentity,
        _ => throw ArgumentError(
          'Unknown SqlAlwaysEncryptedAkvAuthType value: $value',
        ),
      };
}
