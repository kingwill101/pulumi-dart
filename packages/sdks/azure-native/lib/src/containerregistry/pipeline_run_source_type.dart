import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the source.
enum PipelineRunSourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureStorageBlob("AzureStorageBlob");

  static PipelineRunSourceType fromValue(String value) => switch (value) {
    "AzureStorageBlob" => .valueAzureStorageBlob,
    _ => throw ArgumentError('Unknown PipelineRunSourceType value: $value'),
  };
}
