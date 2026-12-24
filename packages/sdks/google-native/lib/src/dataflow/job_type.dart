import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of Cloud Dataflow job.
enum JobType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  jobTypeUnknown("JOB_TYPE_UNKNOWN"),
  jobTypeBatch("JOB_TYPE_BATCH"),
  jobTypeStreaming("JOB_TYPE_STREAMING");

  static JobType fromValue(String value) => switch (value) {
    "JOB_TYPE_UNKNOWN" => .jobTypeUnknown,
    "JOB_TYPE_BATCH" => .jobTypeBatch,
    "JOB_TYPE_STREAMING" => .jobTypeStreaming,
    _ => throw ArgumentError('Unknown JobType value: $value'),
  };
}
