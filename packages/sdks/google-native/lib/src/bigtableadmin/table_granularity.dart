import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The granularity (i.e. `MILLIS`) at which timestamps are stored in this table. Timestamps not matching the granularity will be rejected. If unspecified at creation time, the value will be set to `MILLIS`. Views: `SCHEMA_VIEW`, `FULL`.
enum TableGranularity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  timestampGranularityUnspecified("TIMESTAMP_GRANULARITY_UNSPECIFIED"),
  millis("MILLIS");

  static TableGranularity fromValue(String value) => switch (value) {
    "TIMESTAMP_GRANULARITY_UNSPECIFIED" => .timestampGranularityUnspecified,
    "MILLIS" => .millis,
    _ => throw ArgumentError('Unknown TableGranularity value: $value'),
  };
}
