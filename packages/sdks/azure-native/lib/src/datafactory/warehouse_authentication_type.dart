import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication type to use.
enum WarehouseAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  servicePrincipal("ServicePrincipal"),
  systemAssignedManagedIdentity("SystemAssignedManagedIdentity"),
  userAssignedManagedIdentity("UserAssignedManagedIdentity");

  static WarehouseAuthenticationType fromValue(String value) => switch (value) {
    "ServicePrincipal" => .servicePrincipal,
    "SystemAssignedManagedIdentity" => .systemAssignedManagedIdentity,
    "UserAssignedManagedIdentity" => .userAssignedManagedIdentity,
    _ => throw ArgumentError(
      'Unknown WarehouseAuthenticationType value: $value',
    ),
  };
}
