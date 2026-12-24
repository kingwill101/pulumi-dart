import 'package:pulumi/pulumi.dart' as pulumi;

/// State of Private Link Connection.
enum PrivateLinkConnectionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disconnected("Disconnected"),
  pending("Pending"),
  approved("Approved"),
  rejected("Rejected");

  static PrivateLinkConnectionStatus fromValue(String value) => switch (value) {
    "Disconnected" => .disconnected,
    "Pending" => .pending,
    "Approved" => .approved,
    "Rejected" => .rejected,
    _ => throw ArgumentError(
      'Unknown PrivateLinkConnectionStatus value: $value',
    ),
  };
}
