import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage type of import source.
enum ImportSourceStorageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureBlob("AzureBlob");

  static ImportSourceStorageType fromValue(String value) => switch (value) {
    "AzureBlob" => .valueAzureBlob,
    _ => throw ArgumentError('Unknown ImportSourceStorageType value: $value'),
  };
}
