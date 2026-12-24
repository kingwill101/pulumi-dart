import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the Instance should be automatically restarted whenever it is terminated by Compute Engine (not terminated by user). This configuration is identical to `automaticRestart` field in Compute Engine create instance under scheduling. It was changed to an enum (instead of a boolean) to match the default value in Compute Engine which is automatic restart.
enum ComputeSchedulingRestartTypeVmmigrationV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  restartTypeUnspecified("RESTART_TYPE_UNSPECIFIED"),
  automaticRestart("AUTOMATIC_RESTART"),
  noAutomaticRestart("NO_AUTOMATIC_RESTART");

  static ComputeSchedulingRestartTypeVmmigrationV1alpha1 fromValue(
    String value,
  ) => switch (value) {
    "RESTART_TYPE_UNSPECIFIED" => .restartTypeUnspecified,
    "AUTOMATIC_RESTART" => .automaticRestart,
    "NO_AUTOMATIC_RESTART" => .noAutomaticRestart,
    _ => throw ArgumentError(
      'Unknown ComputeSchedulingRestartTypeVmmigrationV1alpha1 value: $value',
    ),
  };
}
