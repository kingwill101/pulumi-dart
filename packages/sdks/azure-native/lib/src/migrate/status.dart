import 'package:pulumi/pulumi.dart' as pulumi;

/// Private link connection state.
enum Status(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueApproved("Approved"),
  valuePending("Pending"),
  valueRejected("Rejected"),
  valueDisconnected("Disconnected");

  static Status fromValue(String value) => switch (value) {
    "Approved" => .valueApproved,
    "Pending" => .valuePending,
    "Rejected" => .valueRejected,
    "Disconnected" => .valueDisconnected,
    _ => throw ArgumentError('Unknown Status value: $value'),
  };
}
