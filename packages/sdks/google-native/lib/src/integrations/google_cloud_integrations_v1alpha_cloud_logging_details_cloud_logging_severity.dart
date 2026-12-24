import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Severity selected by the customer for the logs to be sent to Cloud Logging, for the integration version getting executed.
enum GoogleCloudIntegrationsV1alphaCloudLoggingDetailsCloudLoggingSeverity(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  cloudLoggingSeverityUnspecified("CLOUD_LOGGING_SEVERITY_UNSPECIFIED"),
  default_("DEFAULT"),
  info("INFO"),
  error("ERROR"),
  warning("WARNING");

  static GoogleCloudIntegrationsV1alphaCloudLoggingDetailsCloudLoggingSeverity
  fromValue(String value) => switch (value) {
    "CLOUD_LOGGING_SEVERITY_UNSPECIFIED" => .cloudLoggingSeverityUnspecified,
    "DEFAULT" => .default_,
    "INFO" => .info,
    "ERROR" => .error,
    "WARNING" => .warning,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaCloudLoggingDetailsCloudLoggingSeverity value: $value',
    ),
  };
}
