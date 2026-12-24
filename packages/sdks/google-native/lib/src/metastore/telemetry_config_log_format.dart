import 'package:pulumi/pulumi.dart' as pulumi;

/// The output format of the Dataproc Metastore service's logs.
enum TelemetryConfigLogFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  logFormatUnspecified("LOG_FORMAT_UNSPECIFIED"),
  legacy("LEGACY"),
  json("JSON");

  static TelemetryConfigLogFormat fromValue(String value) => switch (value) {
    "LOG_FORMAT_UNSPECIFIED" => .logFormatUnspecified,
    "LEGACY" => .legacy,
    "JSON" => .json,
    _ => throw ArgumentError('Unknown TelemetryConfigLogFormat value: $value'),
  };
}
