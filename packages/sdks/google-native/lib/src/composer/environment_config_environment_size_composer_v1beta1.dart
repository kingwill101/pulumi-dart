import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The size of the Cloud Composer environment. This field is supported for Cloud Composer environments in versions composer-2.*.*-airflow-*.*.* and newer.
enum EnvironmentConfigEnvironmentSizeComposerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  environmentSizeUnspecified("ENVIRONMENT_SIZE_UNSPECIFIED"),
  environmentSizeSmall("ENVIRONMENT_SIZE_SMALL"),
  environmentSizeMedium("ENVIRONMENT_SIZE_MEDIUM"),
  environmentSizeLarge("ENVIRONMENT_SIZE_LARGE");

  static EnvironmentConfigEnvironmentSizeComposerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "ENVIRONMENT_SIZE_UNSPECIFIED" => .environmentSizeUnspecified,
    "ENVIRONMENT_SIZE_SMALL" => .environmentSizeSmall,
    "ENVIRONMENT_SIZE_MEDIUM" => .environmentSizeMedium,
    "ENVIRONMENT_SIZE_LARGE" => .environmentSizeLarge,
    _ => throw ArgumentError(
      'Unknown EnvironmentConfigEnvironmentSizeComposerV1beta1 value: $value',
    ),
  };
}
