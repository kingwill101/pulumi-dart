import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The size of the Cloud Composer environment. This field is supported for Cloud Composer environments in versions composer-2.*.*-airflow-*.*.* and newer.
enum EnvironmentConfigEnvironmentSize(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  environmentSizeUnspecified("ENVIRONMENT_SIZE_UNSPECIFIED"),
  environmentSizeSmall("ENVIRONMENT_SIZE_SMALL"),
  environmentSizeMedium("ENVIRONMENT_SIZE_MEDIUM"),
  environmentSizeLarge("ENVIRONMENT_SIZE_LARGE");

  static EnvironmentConfigEnvironmentSize fromValue(String value) =>
      switch (value) {
        "ENVIRONMENT_SIZE_UNSPECIFIED" => .environmentSizeUnspecified,
        "ENVIRONMENT_SIZE_SMALL" => .environmentSizeSmall,
        "ENVIRONMENT_SIZE_MEDIUM" => .environmentSizeMedium,
        "ENVIRONMENT_SIZE_LARGE" => .environmentSizeLarge,
        _ => throw ArgumentError(
          'Unknown EnvironmentConfigEnvironmentSize value: $value',
        ),
      };
}
