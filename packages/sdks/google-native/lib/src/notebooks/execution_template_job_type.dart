import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of Job to be used on this execution.
enum ExecutionTemplateJobType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  jobTypeUnspecified("JOB_TYPE_UNSPECIFIED"),
  vertexAi("VERTEX_AI"),
  dataproc("DATAPROC");

  static ExecutionTemplateJobType fromValue(String value) => switch (value) {
    "JOB_TYPE_UNSPECIFIED" => .jobTypeUnspecified,
    "VERTEX_AI" => .vertexAi,
    "DATAPROC" => .dataproc,
    _ => throw ArgumentError('Unknown ExecutionTemplateJobType value: $value'),
  };
}
