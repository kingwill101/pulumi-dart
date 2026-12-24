import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the status
enum PrivateEndpointConnectionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePending("Pending"),
  valueApproved("Approved"),
  valueRejected("Rejected"),
  valueDisconnected("Disconnected");

  static PrivateEndpointConnectionStatus fromValue(String value) =>
      switch (value) {
        "Pending" => .valuePending,
        "Approved" => .valueApproved,
        "Rejected" => .valueRejected,
        "Disconnected" => .valueDisconnected,
        _ => throw ArgumentError(
          'Unknown PrivateEndpointConnectionStatus value: $value',
        ),
      };
}
