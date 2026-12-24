import 'package:pulumi/pulumi.dart' as pulumi;

/// The Endpoint resource type.
enum EndpointType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureStorageBlobContainer("AzureStorageBlobContainer"),
  nfsMount("NfsMount"),
  azureStorageSmbFileShare("AzureStorageSmbFileShare"),
  smbMount("SmbMount");

  static EndpointType fromValue(String value) => switch (value) {
    "AzureStorageBlobContainer" => .azureStorageBlobContainer,
    "NfsMount" => .nfsMount,
    "AzureStorageSmbFileShare" => .azureStorageSmbFileShare,
    "SmbMount" => .smbMount,
    _ => throw ArgumentError('Unknown EndpointType value: $value'),
  };
}
