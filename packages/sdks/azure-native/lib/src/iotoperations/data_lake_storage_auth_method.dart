import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode of Authentication.
enum DataLakeStorageAuthMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  systemAssignedManagedIdentity("SystemAssignedManagedIdentity"),
  userAssignedManagedIdentity("UserAssignedManagedIdentity"),
  accessToken("AccessToken");

  static DataLakeStorageAuthMethod fromValue(String value) => switch (value) {
    "SystemAssignedManagedIdentity" => .systemAssignedManagedIdentity,
    "UserAssignedManagedIdentity" => .userAssignedManagedIdentity,
    "AccessToken" => .accessToken,
    _ => throw ArgumentError('Unknown DataLakeStorageAuthMethod value: $value'),
  };
}
