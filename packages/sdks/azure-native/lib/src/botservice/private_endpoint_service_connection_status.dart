import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether the connection has been Approved/Rejected/Removed by the owner of the service.
enum PrivateEndpointServiceConnectionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pending("Pending"),
  approved("Approved"),
  rejected("Rejected");

  static PrivateEndpointServiceConnectionStatus fromValue(String value) =>
      switch (value) {
        "Pending" => .pending,
        "Approved" => .approved,
        "Rejected" => .rejected,
        _ => throw ArgumentError(
          'Unknown PrivateEndpointServiceConnectionStatus value: $value',
        ),
      };
}
