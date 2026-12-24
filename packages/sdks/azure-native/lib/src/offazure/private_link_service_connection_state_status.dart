import 'package:pulumi/pulumi.dart' as pulumi;

/// state status
enum PrivateLinkServiceConnectionStateStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  approved("Approved"),
  pending("Pending"),
  rejected("Rejected"),
  disconnected("Disconnected");

  static PrivateLinkServiceConnectionStateStatus fromValue(String value) =>
      switch (value) {
        "Approved" => .approved,
        "Pending" => .pending,
        "Rejected" => .rejected,
        "Disconnected" => .disconnected,
        _ => throw ArgumentError(
          'Unknown PrivateLinkServiceConnectionStateStatus value: $value',
        ),
      };
}
