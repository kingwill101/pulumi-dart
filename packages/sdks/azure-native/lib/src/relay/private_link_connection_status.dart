import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the connection.
enum PrivateLinkConnectionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pending("Pending"),
  approved("Approved"),
  rejected("Rejected"),
  disconnected("Disconnected");

  static PrivateLinkConnectionStatus fromValue(String value) => switch (value) {
    "Pending" => .pending,
    "Approved" => .approved,
    "Rejected" => .rejected,
    "Disconnected" => .disconnected,
    _ => throw ArgumentError(
      'Unknown PrivateLinkConnectionStatus value: $value',
    ),
  };
}
