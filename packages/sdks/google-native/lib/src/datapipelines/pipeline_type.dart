import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of the pipeline. This field affects the scheduling of the pipeline and the type of metrics to show for the pipeline.
enum PipelineType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pipelineTypeUnspecified("PIPELINE_TYPE_UNSPECIFIED"),
  pipelineTypeBatch("PIPELINE_TYPE_BATCH"),
  pipelineTypeStreaming("PIPELINE_TYPE_STREAMING");

  static PipelineType fromValue(String value) => switch (value) {
    "PIPELINE_TYPE_UNSPECIFIED" => .pipelineTypeUnspecified,
    "PIPELINE_TYPE_BATCH" => .pipelineTypeBatch,
    "PIPELINE_TYPE_STREAMING" => .pipelineTypeStreaming,
    _ => throw ArgumentError('Unknown PipelineType value: $value'),
  };
}
