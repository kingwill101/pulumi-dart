import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of source for the import pipeline.
enum PipelineSourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureStorageBlobContainer("AzureStorageBlobContainer");

  static PipelineSourceType fromValue(String value) => switch (value) {
    "AzureStorageBlobContainer" => .valueAzureStorageBlobContainer,
    _ => throw ArgumentError('Unknown PipelineSourceType value: $value'),
  };
}
