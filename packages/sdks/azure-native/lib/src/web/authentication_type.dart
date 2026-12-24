import 'package:pulumi/pulumi.dart' as pulumi;

/// Property to select authentication type to access the selected storage account. Available options: SystemAssignedIdentity, UserAssignedIdentity, StorageAccountConnectionString.
enum AuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  systemAssignedIdentity("SystemAssignedIdentity"),
  userAssignedIdentity("UserAssignedIdentity"),
  storageAccountConnectionString("StorageAccountConnectionString");

  static AuthenticationType fromValue(String value) => switch (value) {
    "SystemAssignedIdentity" => .systemAssignedIdentity,
    "UserAssignedIdentity" => .userAssignedIdentity,
    "StorageAccountConnectionString" => .storageAccountConnectionString,
    _ => throw ArgumentError('Unknown AuthenticationType value: $value'),
  };
}
