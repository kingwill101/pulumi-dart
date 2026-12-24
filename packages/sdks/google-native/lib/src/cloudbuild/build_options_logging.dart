import 'package:pulumi/pulumi.dart' as pulumi;

/// Option to specify the logging mode, which determines if and where build logs are stored.
enum BuildOptionsLogging(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  loggingUnspecified("LOGGING_UNSPECIFIED"),
  legacy("LEGACY"),
  gcsOnly("GCS_ONLY"),
  stackdriverOnly("STACKDRIVER_ONLY"),
  cloudLoggingOnly("CLOUD_LOGGING_ONLY"),
  none("NONE");

  static BuildOptionsLogging fromValue(String value) => switch (value) {
    "LOGGING_UNSPECIFIED" => .loggingUnspecified,
    "LEGACY" => .legacy,
    "GCS_ONLY" => .gcsOnly,
    "STACKDRIVER_ONLY" => .stackdriverOnly,
    "CLOUD_LOGGING_ONLY" => .cloudLoggingOnly,
    "NONE" => .none,
    _ => throw ArgumentError('Unknown BuildOptionsLogging value: $value'),
  };
}
