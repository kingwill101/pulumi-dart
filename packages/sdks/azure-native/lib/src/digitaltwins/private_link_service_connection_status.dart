import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of a private endpoint connection.
enum PrivateLinkServiceConnectionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePending("Pending"),
  valueApproved("Approved"),
  valueRejected("Rejected"),
  valueDisconnected("Disconnected");

  static PrivateLinkServiceConnectionStatus fromValue(String value) =>
      switch (value) {
        "Pending" => .valuePending,
        "Approved" => .valueApproved,
        "Rejected" => .valueRejected,
        "Disconnected" => .valueDisconnected,
        _ => throw ArgumentError(
          'Unknown PrivateLinkServiceConnectionStatus value: $value',
        ),
      };
}
