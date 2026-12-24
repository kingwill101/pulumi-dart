import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The desired format of the notification message payloads.
enum NotificationConfigPayloadFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  payloadFormatUnspecified("PAYLOAD_FORMAT_UNSPECIFIED"),
  none("NONE"),
  json("JSON");

  static NotificationConfigPayloadFormat fromValue(String value) =>
      switch (value) {
        "PAYLOAD_FORMAT_UNSPECIFIED" => .payloadFormatUnspecified,
        "NONE" => .none,
        "JSON" => .json,
        _ => throw ArgumentError(
          'Unknown NotificationConfigPayloadFormat value: $value',
        ),
      };
}
