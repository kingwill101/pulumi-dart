import 'package:pulumi/pulumi.dart' as pulumi;

/// The status.
enum PrivateEndpointConnectionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  pending("Pending"),
  approved("Approved"),
  rejected("Rejected"),
  disconnected("Disconnected");

  static PrivateEndpointConnectionStatus fromValue(String value) =>
      switch (value) {
        "Unknown" => .unknown,
        "Pending" => .pending,
        "Approved" => .approved,
        "Rejected" => .rejected,
        "Disconnected" => .disconnected,
        _ => throw ArgumentError(
          'Unknown PrivateEndpointConnectionStatus value: $value',
        ),
      };
}
