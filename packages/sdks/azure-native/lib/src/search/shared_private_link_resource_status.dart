import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the shared private link resource. Valid values are Pending, Approved, Rejected or Disconnected.
enum SharedPrivateLinkResourceStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pending("Pending"),
  approved("Approved"),
  rejected("Rejected"),
  disconnected("Disconnected");

  static SharedPrivateLinkResourceStatus fromValue(String value) =>
      switch (value) {
        "Pending" => .pending,
        "Approved" => .approved,
        "Rejected" => .rejected,
        "Disconnected" => .disconnected,
        _ => throw ArgumentError(
          'Unknown SharedPrivateLinkResourceStatus value: $value',
        ),
      };
}
