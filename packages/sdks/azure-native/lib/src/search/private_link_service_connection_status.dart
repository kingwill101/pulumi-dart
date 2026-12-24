import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the the private link service connection. Valid values are Pending, Approved, Rejected, or Disconnected.
enum PrivateLinkServiceConnectionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pending("Pending"),
  approved("Approved"),
  rejected("Rejected"),
  disconnected("Disconnected");

  static PrivateLinkServiceConnectionStatus fromValue(String value) =>
      switch (value) {
        "Pending" => .pending,
        "Approved" => .approved,
        "Rejected" => .rejected,
        "Disconnected" => .disconnected,
        _ => throw ArgumentError(
          'Unknown PrivateLinkServiceConnectionStatus value: $value',
        ),
      };
}
