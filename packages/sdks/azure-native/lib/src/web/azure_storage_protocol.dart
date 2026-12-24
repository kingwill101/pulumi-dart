import 'package:pulumi/pulumi.dart' as pulumi;

/// Mounting protocol to use for the storage account.
enum AzureStorageProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  smb("Smb"),
  http("Http"),
  nfs("Nfs");

  static AzureStorageProtocol fromValue(String value) => switch (value) {
    "Smb" => .smb,
    "Http" => .http,
    "Nfs" => .nfs,
    _ => throw ArgumentError('Unknown AzureStorageProtocol value: $value'),
  };
}
