import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the shared private link resource. Can be Pending, Approved, Rejected, Disconnected, or Timeout.
enum SharedPrivateLinkResourceStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePending("Pending"),
  valueApproved("Approved"),
  valueRejected("Rejected"),
  valueDisconnected("Disconnected"),
  valueTimeout("Timeout");

  static SharedPrivateLinkResourceStatus fromValue(String value) =>
      switch (value) {
        "Pending" => .valuePending,
        "Approved" => .valueApproved,
        "Rejected" => .valueRejected,
        "Disconnected" => .valueDisconnected,
        "Timeout" => .valueTimeout,
        _ => throw ArgumentError(
          'Unknown SharedPrivateLinkResourceStatus value: $value',
        ),
      };
}
