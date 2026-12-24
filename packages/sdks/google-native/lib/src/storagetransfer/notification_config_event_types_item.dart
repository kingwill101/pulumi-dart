import 'package:pulumi/pulumi.dart' as pulumi;

enum NotificationConfigEventTypesItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eventTypeUnspecified("EVENT_TYPE_UNSPECIFIED"),
  transferOperationSuccess("TRANSFER_OPERATION_SUCCESS"),
  transferOperationFailed("TRANSFER_OPERATION_FAILED"),
  transferOperationAborted("TRANSFER_OPERATION_ABORTED");

  static NotificationConfigEventTypesItem fromValue(String value) =>
      switch (value) {
        "EVENT_TYPE_UNSPECIFIED" => .eventTypeUnspecified,
        "TRANSFER_OPERATION_SUCCESS" => .transferOperationSuccess,
        "TRANSFER_OPERATION_FAILED" => .transferOperationFailed,
        "TRANSFER_OPERATION_ABORTED" => .transferOperationAborted,
        _ => throw ArgumentError(
          'Unknown NotificationConfigEventTypesItem value: $value',
        ),
      };
}
