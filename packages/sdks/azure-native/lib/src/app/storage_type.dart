import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage type for the volume. If not provided, use EmptyDir.
enum StorageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureFile("AzureFile"),
  valueEmptyDir("EmptyDir"),
  valueSecret("Secret"),
  valueNfsAzureFile("NfsAzureFile"),
  valueSmb("Smb");

  static StorageType fromValue(String value) => switch (value) {
    "AzureFile" => .valueAzureFile,
    "EmptyDir" => .valueEmptyDir,
    "Secret" => .valueSecret,
    "NfsAzureFile" => .valueNfsAzureFile,
    "Smb" => .valueSmb,
    _ => throw ArgumentError('Unknown StorageType value: $value'),
  };
}
