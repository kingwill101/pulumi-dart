import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the target.
enum PipelineRunTargetType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureStorageBlob("AzureStorageBlob");

  static PipelineRunTargetType fromValue(String value) => switch (value) {
    "AzureStorageBlob" => .valueAzureStorageBlob,
    _ => throw ArgumentError('Unknown PipelineRunTargetType value: $value'),
  };
}
