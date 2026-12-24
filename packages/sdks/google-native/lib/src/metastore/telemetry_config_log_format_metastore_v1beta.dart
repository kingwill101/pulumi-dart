import 'package:pulumi/pulumi.dart' as pulumi;

/// The output format of the Dataproc Metastore service's logs.
enum TelemetryConfigLogFormatMetastoreV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  logFormatUnspecified("LOG_FORMAT_UNSPECIFIED"),
  legacy("LEGACY"),
  json("JSON");

  static TelemetryConfigLogFormatMetastoreV1beta fromValue(String value) =>
      switch (value) {
        "LOG_FORMAT_UNSPECIFIED" => .logFormatUnspecified,
        "LEGACY" => .legacy,
        "JSON" => .json,
        _ => throw ArgumentError(
          'Unknown TelemetryConfigLogFormatMetastoreV1beta value: $value',
        ),
      };
}
