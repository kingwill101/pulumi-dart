import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage format used for the file represented by the share.
enum AzureContainerDataFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBlockBlob("BlockBlob"),
  valuePageBlob("PageBlob"),
  valueAzureFile("AzureFile");

  static AzureContainerDataFormat fromValue(String value) => switch (value) {
    "BlockBlob" => .valueBlockBlob,
    "PageBlob" => .valuePageBlob,
    "AzureFile" => .valueAzureFile,
    _ => throw ArgumentError('Unknown AzureContainerDataFormat value: $value'),
  };
}
