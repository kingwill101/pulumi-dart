import 'package:pulumi/pulumi.dart' as pulumi;

/// The concrete private link service connection.
enum PrivateLinkServiceConnectionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueApproved("Approved"),
  valueRejected("Rejected"),
  valuePending("Pending"),
  valueRemoved("Removed");

  static PrivateLinkServiceConnectionStatus fromValue(String value) =>
      switch (value) {
        "Approved" => .valueApproved,
        "Rejected" => .valueRejected,
        "Pending" => .valuePending,
        "Removed" => .valueRemoved,
        _ => throw ArgumentError(
          'Unknown PrivateLinkServiceConnectionStatus value: $value',
        ),
      };
}
