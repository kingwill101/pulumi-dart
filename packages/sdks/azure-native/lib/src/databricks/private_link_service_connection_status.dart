import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of a private endpoint connection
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
