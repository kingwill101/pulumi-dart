import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the filter file.
enum FilterFileType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureBlob("AzureBlob"),
  valueAzureFile("AzureFile");

  static FilterFileType fromValue(String value) => switch (value) {
    "AzureBlob" => .valueAzureBlob,
    "AzureFile" => .valueAzureFile,
    _ => throw ArgumentError('Unknown FilterFileType value: $value'),
  };
}
