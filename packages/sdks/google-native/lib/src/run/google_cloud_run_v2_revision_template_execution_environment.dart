import 'package:pulumi/pulumi.dart' as pulumi;

/// The sandbox environment to host this Revision.
enum GoogleCloudRunV2RevisionTemplateExecutionEnvironment(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  executionEnvironmentUnspecified("EXECUTION_ENVIRONMENT_UNSPECIFIED"),
  executionEnvironmentGen1("EXECUTION_ENVIRONMENT_GEN1"),
  executionEnvironmentGen2("EXECUTION_ENVIRONMENT_GEN2");

  static GoogleCloudRunV2RevisionTemplateExecutionEnvironment fromValue(
    String value,
  ) => switch (value) {
    "EXECUTION_ENVIRONMENT_UNSPECIFIED" => .executionEnvironmentUnspecified,
    "EXECUTION_ENVIRONMENT_GEN1" => .executionEnvironmentGen1,
    "EXECUTION_ENVIRONMENT_GEN2" => .executionEnvironmentGen2,
    _ => throw ArgumentError(
      'Unknown GoogleCloudRunV2RevisionTemplateExecutionEnvironment value: $value',
    ),
  };
}
