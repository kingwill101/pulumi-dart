import 'package:pulumi/pulumi.dart' as pulumi;

/// Format of message.
enum GoogleCloudDialogflowV2beta1NotificationConfigMessageFormat(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  messageFormatUnspecified("MESSAGE_FORMAT_UNSPECIFIED"),
  proto("PROTO"),
  json("JSON");

  static GoogleCloudDialogflowV2beta1NotificationConfigMessageFormat fromValue(
    String value,
  ) => switch (value) {
    "MESSAGE_FORMAT_UNSPECIFIED" => .messageFormatUnspecified,
    "PROTO" => .proto,
    "JSON" => .json,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2beta1NotificationConfigMessageFormat value: $value',
    ),
  };
}
