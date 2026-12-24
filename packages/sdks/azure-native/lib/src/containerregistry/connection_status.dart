import 'package:pulumi/pulumi.dart' as pulumi;

/// The private link service connection status.
enum ConnectionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueApproved("Approved"),
  valuePending("Pending"),
  valueRejected("Rejected"),
  valueDisconnected("Disconnected");

  static ConnectionStatus fromValue(String value) => switch (value) {
    "Approved" => .valueApproved,
    "Pending" => .valuePending,
    "Rejected" => .valueRejected,
    "Disconnected" => .valueDisconnected,
    _ => throw ArgumentError('Unknown ConnectionStatus value: $value'),
  };
}
