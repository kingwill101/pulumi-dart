import 'package:pulumi/pulumi.dart' as pulumi;

/// The type used for authentication. Type: string.
enum AzureSqlDWAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sQL("SQL"),
  servicePrincipal("ServicePrincipal"),
  systemAssignedManagedIdentity("SystemAssignedManagedIdentity"),
  userAssignedManagedIdentity("UserAssignedManagedIdentity");

  static AzureSqlDWAuthenticationType fromValue(String value) =>
      switch (value) {
        "SQL" => .sQL,
        "ServicePrincipal" => .servicePrincipal,
        "SystemAssignedManagedIdentity" => .systemAssignedManagedIdentity,
        "UserAssignedManagedIdentity" => .userAssignedManagedIdentity,
        _ => throw ArgumentError(
          'Unknown AzureSqlDWAuthenticationType value: $value',
        ),
      };
}
