import 'package:pulumi/pulumi.dart' as pulumi;

enum GlobalForwardingRulePscConnectionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  accepted("ACCEPTED"),
  closed("CLOSED"),
  needsAttention("NEEDS_ATTENTION"),
  pending("PENDING"),
  rejected("REJECTED"),
  statusUnspecified("STATUS_UNSPECIFIED");

  static GlobalForwardingRulePscConnectionStatus fromValue(String value) =>
      switch (value) {
        "ACCEPTED" => .accepted,
        "CLOSED" => .closed,
        "NEEDS_ATTENTION" => .needsAttention,
        "PENDING" => .pending,
        "REJECTED" => .rejected,
        "STATUS_UNSPECIFIED" => .statusUnspecified,
        _ => throw ArgumentError(
          'Unknown GlobalForwardingRulePscConnectionStatus value: $value',
        ),
      };
}
