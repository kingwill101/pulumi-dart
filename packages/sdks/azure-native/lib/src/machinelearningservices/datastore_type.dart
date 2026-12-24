import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum to determine the datastore contents type.
enum DatastoreType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureBlob("AzureBlob"),
  azureDataLakeGen1("AzureDataLakeGen1"),
  azureDataLakeGen2("AzureDataLakeGen2"),
  azureFile("AzureFile"),
  oneLake("OneLake");

  static DatastoreType fromValue(String value) => switch (value) {
    "AzureBlob" => .azureBlob,
    "AzureDataLakeGen1" => .azureDataLakeGen1,
    "AzureDataLakeGen2" => .azureDataLakeGen2,
    "AzureFile" => .azureFile,
    "OneLake" => .oneLake,
    _ => throw ArgumentError('Unknown DatastoreType value: $value'),
  };
}
