import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the job. This value MUST be specified for `CreateTransferJobRequests`. **Note:** The effect of the new job status takes place during a subsequent job run. For example, if you change the job status from ENABLED to DISABLED, and an operation spawned by the transfer is running, the status change would not affect the current operation.
enum TransferJobStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  statusUnspecified("STATUS_UNSPECIFIED"),
  enabled("ENABLED"),
  disabled("DISABLED"),
  deleted("DELETED");

  static TransferJobStatus fromValue(String value) => switch (value) {
    "STATUS_UNSPECIFIED" => .statusUnspecified,
    "ENABLED" => .enabled,
    "DISABLED" => .disabled,
    "DELETED" => .deleted,
    _ => throw ArgumentError('Unknown TransferJobStatus value: $value'),
  };
}
