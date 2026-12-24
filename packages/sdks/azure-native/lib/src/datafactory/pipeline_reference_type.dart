import 'package:pulumi/pulumi.dart' as pulumi;

/// Pipeline reference type.
enum PipelineReferenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pipelineReference("PipelineReference");

  static PipelineReferenceType fromValue(String value) => switch (value) {
    "PipelineReference" => .pipelineReference,
    _ => throw ArgumentError('Unknown PipelineReferenceType value: $value'),
  };
}
