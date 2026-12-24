import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the status.
enum PrivateEndpointConnectionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  approved("Approved"),
  disconnected("Disconnected"),
  pending("Pending"),
  rejected("Rejected");

  static PrivateEndpointConnectionStatus fromValue(String value) =>
      switch (value) {
        "Approved" => .approved,
        "Disconnected" => .disconnected,
        "Pending" => .pending,
        "Rejected" => .rejected,
        _ => throw ArgumentError(
          'Unknown PrivateEndpointConnectionStatus value: $value',
        ),
      };
}
