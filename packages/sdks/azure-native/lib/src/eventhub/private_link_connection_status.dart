import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the connection.
enum PrivateLinkConnectionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePending("Pending"),
  valueApproved("Approved"),
  valueRejected("Rejected"),
  valueDisconnected("Disconnected");

  static PrivateLinkConnectionStatus fromValue(String value) => switch (value) {
    "Pending" => .valuePending,
    "Approved" => .valueApproved,
    "Rejected" => .valueRejected,
    "Disconnected" => .valueDisconnected,
    _ => throw ArgumentError(
      'Unknown PrivateLinkConnectionStatus value: $value',
    ),
  };
}
