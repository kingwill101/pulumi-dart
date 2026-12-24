import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether the connection has been approved, rejected or removed by the key vault owner.
enum PrivateEndpointServiceConnectionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pending("Pending"),
  approved("Approved"),
  rejected("Rejected"),
  disconnected("Disconnected");

  static PrivateEndpointServiceConnectionStatus fromValue(String value) =>
      switch (value) {
        "Pending" => .pending,
        "Approved" => .approved,
        "Rejected" => .rejected,
        "Disconnected" => .disconnected,
        _ => throw ArgumentError(
          'Unknown PrivateEndpointServiceConnectionStatus value: $value',
        ),
      };
}
