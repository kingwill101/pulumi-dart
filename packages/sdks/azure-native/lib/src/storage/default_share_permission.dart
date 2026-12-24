import 'package:pulumi/pulumi.dart' as pulumi;

/// Default share permission for users using Kerberos authentication if RBAC role is not assigned.
enum DefaultSharePermission(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueStorageFileDataSmbShareReader("StorageFileDataSmbShareReader"),
  valueStorageFileDataSmbShareContributor("StorageFileDataSmbShareContributor"),
  valueStorageFileDataSmbShareElevatedContributor(
    "StorageFileDataSmbShareElevatedContributor",
  );

  static DefaultSharePermission fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "StorageFileDataSmbShareReader" => .valueStorageFileDataSmbShareReader,
    "StorageFileDataSmbShareContributor" =>
      .valueStorageFileDataSmbShareContributor,
    "StorageFileDataSmbShareElevatedContributor" =>
      .valueStorageFileDataSmbShareElevatedContributor,
    _ => throw ArgumentError('Unknown DefaultSharePermission value: $value'),
  };
}
